


extends RefCounted

const T = preload("res://scripts/tuning.gd")
const Rank = preload("res://scripts/rank.gd")

var m
var info: Dictionary = {}
var online: = false
var taps: = 0
var flying: = 0
var fever_taps: = 0
var fever_flying: = 0
var fever_gauge: = 0.0
var fever_left: = 0.0
var fever_idle: = 0.0
var since: = 0.0
var send_left: = 0.0
var look_left: = 0.0
var looking: = false
var giving: = false
var give_wait: = 0.0
var give_fly: = 0.0
var claiming: = false


var week_board: Dictionary = {}
var week_busy: = false



const ART_SIDE: = 2048
const ART_KEEP: = 3
const ART_RETRY: = 60.0
const ART_TALL: = 1.6
const ART_TEX_SIDE: = 1024
var art_dir: = "user://boss_art/"
var art_hash: = ""
var art_tex: Texture2D = null
var art_busy: = false
var art_tried: Dictionary = {}

func _init(main) -> void :
	m = main

static func _num(x) -> float:
	return float(x) if (x is float or x is int) and is_finite(float(x)) and float(x) >= 0.0 else 0.0

static func _whole(x) -> int:
	return int(minf(_num(x), 9e+15))

static func _people(raw) -> Array:
	var out = []
	if not (raw is Array): return out
	for r in raw:
		if not (r is Dictionary): continue
		out.append({"name": str(r.get("name", "")).left(24), "rainbow": r.get("rainbow", false) == true, "amount": _num(r.get("amount", 0)), "icon": Rank.icon_of(r.get("icon", -1))})
		if out.size() >= 3: break
	return out


static func _art_name(x) -> String:
	if not (x is String): return ""
	var r = RegEx.new()
	r.compile("^[0-9a-f]{16}$")
	return x if r.search(x) != null else ""

static func clean_prize(raw) -> Dictionary:
	if not (raw is Dictionary) or not (raw.get("week") is String) or _whole(raw.get("n", 0)) < 1: return {}
	return {"week": str(raw.week), "n": _whole(raw.n), "lumps": mini(_whole(raw.get("lumps", 0)), 99), "shields": mini(_whole(raw.get("shields", 0)), 99), 
		"rebirths": mini(_whole(raw.get("rebirths", 0)), 99)}


static func clean(raw) -> Dictionary:
	if not (raw is Dictionary) or not (raw.get("week") is String) or not (str(raw.get("stage", "")) in ["call", "hit"]): return {}
	var me = raw.get("me", {})
	if not (me is Dictionary): me = {}
	var nx = raw.get("next", {})
	if not (nx is Dictionary): nx = {}
	var mw = raw.get("mine_week")
	var prizes = []
	for p in (raw.get("prizes", []) if raw.get("prizes") is Array else []):
		var one = clean_prize(p)
		if not one.is_empty(): prizes.append(one)
	return {
		"week": str(raw.week), "n": maxi(1, _whole(raw.get("n", 1))), "stage": str(raw.stage), "art": _art_name(raw.get("art")), 
		"need": _num(raw.get("need", 0)), "given": _num(raw.get("given", 0)), "hp": _num(raw.get("hp", 0)), "hit": _num(raw.get("hit", 0)), 
		"calm": clampf(_num(raw.get("calm", 0)), 0.0, 1.0), "caught": _whole(raw.get("caught", 0)), "people": _whole(raw.get("people", 0)), 
		"givers": _people(raw.get("givers")), "tappers": _people(raw.get("tappers")), 
		"me": {"give": _num(me.get("give", 0)), "give_rank": _whole(me.get("give_rank", 0)), "tap": _num(me.get("tap", 0)), "tap_rank": _whole(me.get("tap_rank", 0))}, 
		"prizes": prizes, "next": {"need": _num(nx.get("need", 0)), "hp": _num(nx.get("hp", 0))}, "ends": _num(raw.get("ends", 0)), 

		"mine_week": {"give": _num(mw.get("give", 0)), "tap": _num(mw.get("tap", 0)), "give_rank": _whole(mw.get("give_rank", 0)), "tap_rank": _whole(mw.get("tap_rank", 0))} if mw is Dictionary
			else {"give": _num(me.get("give", 0)), "tap": _num(me.get("tap", 0)), "give_rank": 0, "tap_rank": 0}, 
	}

func stage() -> String:
	return str(info.get("stage", "")) if not info.is_empty() else ""


func shown_hit() -> float:
	if info.is_empty(): return 0.0
	return minf(info.hp, info.hit + unsent_hit())


func unsent_hit() -> float:
	return (taps + flying + (T.BOSS_FEVER_MULT - 1) * (fever_taps + fever_flying)) * (1.0 + m.boss_hunt())


func week_give() -> float:
	if info.is_empty(): return 0.0
	return info.mine_week.give + give_wait + give_fly

func week_tap() -> float:
	if info.is_empty(): return 0.0
	return info.mine_week.tap + unsent_hit()

func fever_on() -> bool:
	return fever_left > 0.0


func fever_frac() -> float:
	if fever_on(): return clampf(fever_left / T.BOSS_FEVER_TIME, 0.0, 1.0)
	return clampf(fever_gauge / T.BOSS_FEVER_FILL, 0.0, 1.0)


func shown_given() -> float:
	if info.is_empty(): return 0.0
	return minf(info.need, info.given + give_wait + give_fly)


func give_room() -> float:
	if info.is_empty(): return 0.0
	return maxf(0.0, ceilf(info.need - info.given - give_wait - give_fly))



const EASE_SECS: = 1.0
var ease_key: = ""
var ease_prev: = 0.0
var ease_lag: = 0.0
var ease_rate: = 0.0
var ease_own: = 0.0

func _ease_now() -> float:
	return shown_hit() if stage() == "hit" else shown_given()

func _ease_top() -> float:
	return float(info.hp) if stage() == "hit" else float(info.need)

func view_hit() -> float:
	return clampf(shown_hit() + ease_lag, 0.0, float(info.get("hp", 0.0))) if stage() == "hit" else shown_hit()

func view_given() -> float:
	return clampf(shown_given() + ease_lag, 0.0, float(info.get("need", 0.0))) if stage() == "call" else shown_given()

func _ease_step(delta: float) -> void :
	if info.is_empty():
		ease_key = ""
		ease_lag = 0.0
		return
	var key = "%s:%s:%s" % [info.get("week", ""), info.get("n", 0), stage()]
	var cur = _ease_now()
	if key != ease_key:
		ease_key = key
		ease_lag = 0.0
	else:
		var jump = cur - ease_prev - ease_own
		if jump > 0.5:
			ease_lag -= jump
			ease_rate = absf(ease_lag) / EASE_SECS
		elif jump < -0.5:
			ease_lag = 0.0
	ease_prev = cur
	ease_own = 0.0
	if ease_lag < 0.0: ease_lag = move_toward(ease_lag, 0.0, ease_rate * delta)


func frac() -> float:
	if info.is_empty(): return 0.0
	if stage() == "hit": return clampf(view_hit() / maxf(1.0, info.hp), 0.0, 1.0)
	return clampf(view_given() / maxf(1.0, info.need), 0.0, 1.0)

func prize() -> Dictionary:
	return info.prizes[0] if not info.is_empty() and not info.prizes.is_empty() else {}


func step(delta: float, open: bool) -> void :
	_ease_step(delta)
	_fever_step(delta)
	if not m.rank.enabled(): return
	_art_sync()
	since += delta
	send_left -= delta
	if send_left <= 0.0:
		send_left = T.BOSS_SEND_EVERY
		flush()
	look_left -= delta
	if look_left <= 0.0:
		look_left = T.BOSS_LOOK_EVERY if open else (T.BOSS_HUB_LOOK_CATCH if _look_often() else T.BOSS_HUB_LOOK_EVERY)
		look()


func _look_often() -> bool:
	if stage() == "hit": return true
	return stage() == "call" and float(info.get("need", 0.0)) > 0.0 and float(info.get("given", 0.0)) >= T.BOSS_HUB_LOOK_NEAR * float(info.need)

static func clean_week(raw) -> Dictionary:
	if not (raw is Dictionary): return {}
	var out = {}
	for key in ["give", "tap"]:
		var one = raw.get(key, {})
		if not (one is Dictionary): one = {}
		var rows = []
		for r in (one.get("top", []) if one.get("top") is Array else []):
			if not (r is Dictionary): continue

			rows.append([str(r.get("name", "")).left(24), -1, _num(r.get("amount", 0)), {}, 1 if r.get("rainbow", false) == true else 0, r.get("me", false) == true, 
				Rank.icon_of(r.get("icon", -1))])
			if rows.size() >= 100: break
		out[key] = {"top": rows, "rank": _whole(one.get("rank", 0)), "amount": _num(one.get("amount", 0)), "people": _whole(one.get("people", 0))}
	return out


func fetch_week(done: Callable) -> void :
	if week_busy or not m.rank.enabled():
		done.call(false)
		return
	week_busy = true
	m.rank._send("GET", "/boss_week?device=" + m.rank.device(), {}, func(status: int, body: Dictionary):
		week_busy = false
		var got = clean_week(body) if status == 200 else {}
		if not got.is_empty(): week_board = got
		done.call( not got.is_empty()))

func look() -> void :
	if looking or not m.rank.enabled(): return
	looking = true
	m.rank._send("GET", "/boss?device=" + m.rank.device(), {}, func(status: int, body: Dictionary):
		looking = false
		_took(status, body))

func _took(status: int, body: Dictionary) -> void :
	online = status == 200 or (status >= 400 and status < 500 and status != 429)
	if status != 200: return
	var now = clean(body)
	if now.is_empty(): return
	info = now
	m._boss_seen()


func _fever_step(delta: float) -> void :
	fever_idle += delta
	if fever_left > 0.0:
		fever_left = maxf(0.0, fever_left - delta)
	elif fever_idle > T.BOSS_FEVER_IDLE and fever_gauge > 0.0:
		fever_gauge = maxf(0.0, fever_gauge - T.BOSS_FEVER_DRAIN * delta)


func tap() -> bool:
	if stage() != "hit" or shown_hit() >= info.hp: return false
	taps += 1
	ease_own += (float(T.BOSS_FEVER_MULT) if fever_on() else 1.0) * (1.0 + m.boss_hunt())
	fever_idle = 0.0
	if fever_on():
		fever_taps += 1
	else:
		fever_gauge += 1.0
		if fever_gauge >= T.BOSS_FEVER_FILL:
			fever_gauge = 0.0
			fever_left = T.BOSS_FEVER_TIME
	return true


func flush() -> void :
	if taps <= 0 or flying > 0 or not m.rank.enabled(): return
	var n = taps
	var nf = mini(fever_taps, n)
	taps = 0
	fever_taps = 0
	flying = n
	fever_flying = nf
	var body = {"device": m.rank.device(), "taps": n, "fever": nf, "since": snappedf(maxf(since, 1.0), 0.01), "calm": m.boss_calm(), "hunt": m.boss_hunt()}
	since = 0.0
	m.rank._send("POST", "/boss_tap", body, func(status: int, reply: Dictionary):
		flying = 0
		fever_flying = 0
		if status == 200:
			online = true
			var now = clean(reply.get("boss"))
			if not now.is_empty():
				info = now
				m._boss_seen()
		elif status == 409 or status == 400:
			online = true
			look()
		else:
			online = status != 0
			taps += n
			fever_taps += nf)


func give(amount: float) -> bool:
	amount = floorf(amount)
	if stage() != "call" or amount < 1.0 or give_room() < 1.0 or not m.rank.enabled(): return false
	give_wait += amount
	ease_own += amount
	send_give()
	return true

func send_give() -> void :
	if giving or give_wait < 1.0 or not m.rank.enabled(): return
	var n = floorf(give_wait)
	give_wait -= n
	give_fly = n
	giving = true
	m.rank._send("POST", "/boss_give", {"device": m.rank.device(), "amount": n, "calm": m.boss_calm(), "hunt": m.boss_hunt()}, func(status: int, reply: Dictionary):
		giving = false
		give_fly = 0.0
		if status == 200:
			online = true
			var used = clampf(_num(reply.get("used", 0)), 0.0, n)
			if used < n: m._boss_refund(n - used)
			var now = clean(reply.get("boss"))
			if not now.is_empty():
				info = now
				m._boss_seen()
			if stage() == "call" and give_room() >= 1.0: send_give()
			else: _refund_wait()
		else:
			m._boss_refund(n)
			_refund_wait()
			if status == 409 or status == 400:
				online = true
				look()
			else: online = status != 0)


func _refund_wait() -> void :
	if give_wait > 0.0: m._boss_refund(give_wait)
	give_wait = 0.0


func claim() -> bool:
	var p = prize()
	if claiming or p.is_empty() or not m.rank.enabled(): return false
	claiming = true
	m.rank._send("POST", "/boss_claim", {"device": m.rank.device(), "week": p.week, "n": p.n}, func(status: int, reply: Dictionary):
		claiming = false
		if status == 200:
			online = true
			var got = clean_prize(reply.get("prize"))
			_drop(p)
			if not got.is_empty(): m._boss_prize(got)
		elif status == 409 or status == 404 or status == 400:
			online = true
			_drop(p)
		else: online = status != 0)
	return true

func _drop(p: Dictionary) -> void :
	if info.is_empty(): return
	info.prizes = info.prizes.filter( func(q): return not (q.week == p.week and q.n == p.n))



var art_last: Texture2D = null
func art_texture() -> Texture2D:
	if m.boss_won(): return art_last
	var want = str(info.get("art", "")) if not info.is_empty() else ""
	art_last = art_tex if want != "" and want == art_hash else null
	return art_last


func _art_sync() -> void :
	if info.is_empty(): return
	var want = str(info.get("art", ""))
	if want == "" or want == art_hash or art_busy: return
	var path = art_dir + want + ".png"
	if FileAccess.file_exists(path):
		if _art_use(FileAccess.get_file_as_bytes(path), want): return
		DirAccess.remove_absolute(path)
	if art_tried.has(want) and Time.get_ticks_msec() - int(art_tried[want]) < int(ART_RETRY * 1000.0): return
	art_busy = true
	_art_fetch(want, func(status: int, bytes: PackedByteArray):
		art_busy = false
		if status == 200 and _art_use(bytes, want):
			art_tried.erase(want)
			_art_save(want, bytes)
		else:
			art_tried[want] = Time.get_ticks_msec())


func _art_use(bytes: PackedByteArray, want: String) -> bool:
	if bytes.size() < 33 or bytes.slice(0, 8) != PackedByteArray([137, 80, 78, 71, 13, 10, 26, 10]): return false
	var img = Image.new()
	if img.load_png_from_buffer(bytes) != OK: return false
	var w = img.get_width()
	var h = img.get_height()
	if w < 1 or h < 1 or w > ART_SIDE or h > ART_SIDE: return false
	if float(h) / float(w) > ART_TALL or float(w) / float(h) > ART_TALL: return false
	if maxi(w, h) > ART_TEX_SIDE:
		var k = float(ART_TEX_SIDE) / float(maxi(w, h))
		img.resize(maxi(1, int(w * k)), maxi(1, int(h * k)), Image.INTERPOLATE_LANCZOS)
	art_tex = ImageTexture.create_from_image(img)
	art_hash = want
	return true

func _art_save(want: String, bytes: PackedByteArray) -> void :
	DirAccess.make_dir_recursive_absolute(art_dir)
	var file = FileAccess.open(art_dir + want + ".png", FileAccess.WRITE)
	if file == null: return
	file.store_buffer(bytes)
	file.close()

	var others: Array = []
	for f in DirAccess.get_files_at(art_dir):
		if f.ends_with(".png") and f != want + ".png": others.append(f)
	others.sort_custom( func(a, b): return FileAccess.get_modified_time(art_dir + a) > FileAccess.get_modified_time(art_dir + b))
	for i in range(ART_KEEP - 1, others.size()):
		DirAccess.remove_absolute(art_dir + others[i])


func _art_fetch(hash: String, done: Callable) -> void :
	var route = "/boss_art?h=" + hash
	var rank = m.rank
	if rank.fake.is_valid():
		var answer: Array = rank.fake.call("GET", route, {})
		var one = answer[1] if answer[1] is Dictionary else {}
		var png = one.get("png", PackedByteArray())
		done.call(int(answer[0]), png if png is PackedByteArray else PackedByteArray())
		return
	if not rank.enabled() or not rank.is_inside_tree():
		done.call(0, PackedByteArray())
		return
	var request = HTTPRequest.new()
	request.timeout = 20.0
	request.body_size_limit = 2 * 1024 * 1024
	rank.add_child(request)
	request.request_completed.connect( func(result: int, code: int, _headers: PackedStringArray, raw: PackedByteArray):
		request.queue_free()
		done.call(code if result == HTTPRequest.RESULT_SUCCESS else 0, raw))
	if request.request(rank.server.trim_suffix("/") + route) != OK:
		request.queue_free()
		done.call(0, PackedByteArray())
