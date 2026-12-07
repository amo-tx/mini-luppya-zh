extends Node






const FIRST: = 30.0
const EVERY: = 300.0
const WAIT: = 8.0

var boot: Node = null
var entry: = {}
var told: = 0
var state: = ""
var left: = FIRST
var plat: = ""
var _asking: = false



func find(tree: SceneTree) -> void :
	boot = tree.root.get_node_or_null("PatchBoot")
	if boot == null or not boot.get("done") or str(boot.plat) == "":
		boot = null
		return
	var keep = str(boot.state.get("file", ""))
	var d = DirAccess.open(boot.dir)
	if d == null: return
	for f in d.get_files():
		if f.begins_with("p") and f.ends_with(".pck") and f != keep: d.remove(f)


func live() -> bool:
	return boot != null


func pc() -> bool:
	return (str(boot.plat) if boot != null else plat) == "pc"


func _process(delta: float) -> void :
	if boot == null or state != "" or _asking or boot.busy: return
	left -= delta
	if left > 0.0: return
	left = EVERY
	_ask()


func _ask() -> void :
	_asking = true

	var r = await boot._ask(boot.LIST, WAIT)
	_asking = false
	if state != "" or int(r[0]) != 200: return
	var list = JSON.parse_string(r[1].get_string_from_utf8())
	var e = boot._pick(list)
	entry = e if e != null and boot._newer(e) else {}



func take_news() -> bool:
	if entry.is_empty() or state != "" or int(entry.n) == told: return false
	told = int(entry.n)
	return true



func fetch() -> void :
	if boot == null or entry.is_empty() or state == "getting": return
	state = "getting"
	await boot._fetch(entry)
	var ok = int(boot.state.get("applied", 0)) == int(entry.n) and str(boot.state.get("sha256", "")) == str(entry.sha256).to_lower()
	state = "done" if ok else "failed"



func percent() -> int:
	if boot == null or boot._req == null or int(boot._size) <= 0: return 0
	return clampi(boot._req.get_downloaded_bytes() * 100 / int(boot._size), 0, 99)



func reset() -> void :
	state = ""
	entry = {}
	left = EVERY
