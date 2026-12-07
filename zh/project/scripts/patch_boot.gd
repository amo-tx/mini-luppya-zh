extends Node












const BUILD: = "1.5"
const NAME_FROM: = 16

static func patch_name(n: int) -> String:
	if n < NAME_FROM: return "%s.%d" % [BUILD, n]
	var parts = BUILD.split(".")
	return "%s.%d.%d" % [parts[0], int(parts[1]) + 1 + (n - NAME_FROM) / 10, (n - NAME_FROM) % 10]
const SERVER: = "https://mini-luppya-rank.febrero0713.workers.dev"
const LIST: = "/patches/list.json"
const MAIN: = "res://scenes/main.tscn"
const MSG_HEAD: = "minilupya-patch"
const ASK_WAIT: = 4.0
const GET_WAIT: = 90.0
const MAX_SIZE: = 25 * 1048576
const CONFIRM_AFTER: = 20.0

const PUBLIC_KEY: = "-----BEGIN PUBLIC KEY-----\r\nMIIBojANBgkqhkiG9w0BAQEFAAOCAY8AMIIBigKCAYEAsVH4wpuPPL7ApByWLe50\r\nrpQ/YSQcTcH0UIlHUvnT9MYxb5Eukpt4nlsgem4pJBZ8c5pizDsE7jRmvuuhKntO\r\noJXmLfAAYSMM3IvId6Fy+9kf+LA+TjnZ/Hy5J8VMRITKrr4WWZpO3daGmhBXO8pK\r\nhTo9ZTulGVhxUGYu/zlW+nKEzIBSf4NT+yWkLLHzTCMlGEjFY5kop8Ks8qEX/PPe\r\novOrK2zLSacyehEtR0wEYEjRa2sZxzUkXlYzrhWn/21v0gHkC3/1CsFSkFZtLa9q\r\nr0U0PaxoaZ3cO+Y0SfzO6y/awV5rKGFWgz3dmD/7AMvG/PEcZroSifOitpA37Ndj\r\nMfeetwa1ke2vX/elpmBdX/umY/IbBEiecBkEBal2r4JT35GQKyS7UI/Gb8YOTPpj\r\nRushtDCnN8lv5vpkPJlOHt8bI08urmrLajszcTd1FxptulMiG4AumErEAUFROQiu\r\nmRIHwziaK9kwby2oSKr9vnmgwsXNjflKIXMVkeHIms6FAgMBAAE=\r\n-----END PUBLIC KEY-----"












var dir: = "user://patch"
var plat: = ""
var build: = BUILD
var public_key: = PUBLIC_KEY
var fake: = Callable()
var go_main: = true
var main_path: = MAIN

var state: = {}
var loaded: = 0
var why: = ""
var done: = false
var ask_first: = false
var busy: = false
var settled: = false
var _label: Label
var _layer: CanvasLayer
var _req: HTTPRequest
var _size: = 0


func _ready() -> void :
	if plat == "":
		# Web 构建跳过；原生 Android 也必须跳过：
		# 1) 汉化版不能让官方补丁覆盖注入的脚本/字体
		# 2) 该更新界面在原生 GLES3 下会卡在米色空白页
		if OS.has_feature("web") or OS.has_feature("android"):
			_finish()
			return
		plat = "apk" if OS.has_feature("android") else "pc"
	if go_main:

		var ja = OS.get_locale_language() == "ja"
		_label = Label.new()
		_label.add_theme_font_override("font", load("res://assets/fonts/ZenMaruGothic-Bold.ttf" if ja else "res://assets/fonts/Pretendard-Bold.otf"))
		_label.add_theme_font_size_override("font_size", 34)
		_label.add_theme_color_override("font_color", Color(0.36, 0.25, 0.16))
		_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		_label.set_anchors_preset(Control.PRESET_FULL_RECT)
		_layer = CanvasLayer.new()
		add_child(_layer)
		var box = Control.new()
		box.set_anchors_preset(Control.PRESET_FULL_RECT)
		box.mouse_filter = Control.MOUSE_FILTER_IGNORE
		_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
		_layer.add_child(box)
		box.add_child(_label)
	run()



func _updating_text(pct: int) -> String:
	match OS.get_locale_language():
		"ko": return "업데이트 받는 중… %d%%" % pct
		"ja": return "アップデート中… %d%%" % pct
	return "Updating… %d%%" % pct


func run() -> void :
	DirAccess.make_dir_recursive_absolute(dir)
	state = _read_state()

	if state.get("pending", false) and int(state.get("applied", 0)) > 0:
		state.tries = int(state.get("tries", 0)) + 1
		if state.tries >= 2: _drop("켜다 꺼짐")


	if ask_first:
		await _sync()
		_apply()
		_finish()
	else:
		_apply()
		_finish()
		await _sync()
	settled = true



func _sync() -> void :
	busy = true
	var answer = await _ask(LIST, ASK_WAIT)
	if answer[0] == 200:
		var list = JSON.parse_string(answer[1].get_string_from_utf8())
		var entry = _pick(list)
		if not list is Dictionary or (list.has(plat + "_" + build) and entry == null):
			pass
		elif entry == null:

			if int(state.get("applied", 0)) > 0: _drop("서버에 없음")
		elif _newer(entry):
			await _fetch(entry)
	busy = false



func _pick(list) -> Variant:
	if not list is Dictionary: return null
	var e = list.get(plat + "_" + build)
	if not e is Dictionary: return null
	for k in ["n", "size", "sha256", "sig", "url"]:
		if not e.has(k): return null
	return e


func _newer(e: Dictionary) -> bool:
	var n = int(e.n)
	if n <= 0 or n in state.get("bad", []): return false
	if n < int(state.get("applied", 0)) or n < int(state.get("top", 0)):
		why = "옛 번호"
		return false
	return n != int(state.get("applied", 0)) or str(e.sha256) != str(state.get("sha256", ""))


func _fetch(e: Dictionary) -> void :
	var url = str(e.url)

	if not url.begins_with("/patches/") or ".." in url or int(e.size) <= 0 or int(e.size) > MAX_SIZE:
		why = "주소 · 크기"
		return
	if not _sig_ok(e):
		why = "서명"
		return
	_size = int(e.size)
	_show(_updating_text(0))
	var answer = await _ask(url, GET_WAIT)
	if answer[0] != 200: return
	var bytes: PackedByteArray = answer[1]
	if bytes.size() != int(e.size) or _sha(bytes) != str(e.sha256).to_lower():
		why = "해시"
		return
	var file = "p%d.pck" % int(e.n)
	var f = FileAccess.open(dir.path_join(file), FileAccess.WRITE)
	if f == null: return
	f.store_buffer(bytes)
	f.close()
	var old = str(state.get("file", ""))
	if old != "" and old != file: DirAccess.remove_absolute(dir.path_join(old))
	state.applied = int(e.n)
	state.top = maxi(int(state.get("top", 0)), int(e.n))
	state.file = file
	state.size = int(e.size)
	state.sha256 = str(e.sha256).to_lower()
	state.sig = str(e.sig)
	state.pending = false
	state.tries = 0
	_write_state()



func _apply() -> void :
	var n = int(state.get("applied", 0))
	if n <= 0: return
	var path = dir.path_join(str(state.get("file", "")))
	var bytes = FileAccess.get_file_as_bytes(path)
	var e = {"n": n, "size": state.get("size", 0), "sha256": state.get("sha256", ""), "sig": state.get("sig", "")}
	if bytes.size() != int(e.size) or _sha(bytes) != str(e.sha256) or not _sig_ok(e):
		_drop("받아 둔 파일이 바뀜")
		return
	state.pending = true
	_write_state()
	if not ProjectSettings.load_resource_pack(path, true):
		_drop("못 읽음")
		return
	loaded = n


func _sig_ok(e: Dictionary) -> bool:
	var key = CryptoKey.new()
	if public_key.length() < 100 or key.load_from_string(public_key, true) != OK: return false
	var sig = Marshalls.base64_to_raw(str(e.sig))
	if sig.is_empty(): return false
	return Crypto.new().verify(HashingContext.HASH_SHA256, _msg_hash(int(e.n), build, plat, int(e.size), str(e.sha256).to_lower()), sig, key)



static func message(n: int, b: String, p: String, size: int, sha: String) -> String:
	return "%s|%d|%s|%s|%d|%s" % [MSG_HEAD, n, b, p, size, sha]


static func _msg_hash(n: int, b: String, p: String, size: int, sha: String) -> PackedByteArray:
	var h = HashingContext.new()
	h.start(HashingContext.HASH_SHA256)
	h.update(message(n, b, p, size, sha).to_utf8_buffer())
	return h.finish()


static func _sha(bytes: PackedByteArray) -> String:
	var h = HashingContext.new()
	h.start(HashingContext.HASH_SHA256)
	h.update(bytes)
	return h.finish().hex_encode()


func _drop(reason: String) -> void :
	why = reason
	var n = int(state.get("applied", 0))
	var bad: Array = state.get("bad", [])
	if n > 0 and not n in bad: bad.append(n)
	var file = str(state.get("file", ""))
	if file != "": DirAccess.remove_absolute(dir.path_join(file))
	state = {"applied": 0, "bad": bad, "pending": false, "top": int(state.get("top", 0))}
	_write_state()


func _read_state() -> Dictionary:
	var raw = FileAccess.get_file_as_string(dir.path_join("state.json"))
	var s = JSON.parse_string(raw) if raw != "" else null
	if not s is Dictionary: return {"applied": 0, "bad": []}

	var bad: Array = []
	for n in s.get("bad", []): bad.append(int(n))
	s.bad = bad
	s.applied = int(s.get("applied", 0))
	s.top = int(s.get("top", 0))
	return s


func _write_state() -> void :
	var f = FileAccess.open(dir.path_join("state.json"), FileAccess.WRITE)
	if f: f.store_string(JSON.stringify(state))



func confirm() -> void :
	if not state.get("pending", false): return
	state.pending = false
	state.tries = 0
	_write_state()


func _notification(what: int) -> void :
	if loaded > 0 and done and what in [NOTIFICATION_WM_CLOSE_REQUEST, NOTIFICATION_APPLICATION_PAUSED]:
		confirm()


func _ask(route: String, wait: float) -> Array:
	if fake.is_valid():
		return fake.call(route)
	var request = HTTPRequest.new()
	request.timeout = wait
	request.body_size_limit = MAX_SIZE + 1
	add_child(request)
	_req = request
	if request.request(SERVER + route) != OK:
		request.queue_free()
		return [0, PackedByteArray()]
	var r = await request.request_completed
	_req = null
	request.queue_free()
	return [int(r[1]) if int(r[0]) == HTTPRequest.RESULT_SUCCESS else 0, r[3]]


func _process(_d: float) -> void :
	if _label and _req and _size > 0 and _label.text != "":
		_show(_updating_text(clampi(_req.get_downloaded_bytes() * 100 / _size, 0, 99)))


func _show(text: String) -> void :
	if _label: _label.text = text


func _finish() -> void :
	done = true
	if not go_main: return
	if _layer: _layer.queue_free()
	_label = null

	var packed = load(main_path) as PackedScene
	var game = packed.instantiate() if packed else null
	if game == null:
		if loaded > 0:
			_drop("본 게임을 못 엶")
			OS.set_restart_on_exit(true)
			get_tree().quit()
		return


	_open.call_deferred(game)
	if loaded > 0:
		get_tree().create_timer(CONFIRM_AFTER).timeout.connect(confirm)


func _open(game: Node) -> void :
	get_tree().current_scene = null
	get_tree().change_scene_to_node(game)
