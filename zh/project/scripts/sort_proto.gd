extends Node2D











const Lang = preload("res://scripts/lang.gd")
const W: = 720.0
const H: = 1280.0



const SEG_TIME: = [25.0, 25.0, 25.0, 25.0, 22.0]
const SEG_SPEED: = [200.0, 205.0, 210.0, 215.0, 220.0]
const ENDLESS_SPEED: = 5.0
const SPEED_MAX: = 280.0
const HOT_SPEED: = 1.25
const HOT_BAD: = 1.5
const HOT_CLUMP: = 4
const SPEED_RAMP: = 0.0
const SEG_GAP: = [70.0, 66.0, 62.0, 60.0, 58.0]
const GAP_FLOOR: = 50.0
const FEVER_GAP: = 48.0
const RATE_MAX: = 4.2

const REST_EVERY: = 14
const REST_TIME: = 1.6

const ENDLESS_LIVES: = 5
const LIVES_MOST: = 7
const MISS_TIME: = 3.0
const MISS_GRACE: = 0.8
const START_FILL: = 0.0
const FEVER_EVERY: = 30
const SPARK_EVERY: = 25
const HOT_SCORE: = 1.5
const FEVER_TIME: = 3.5
const FEVER_SPEED: = 1.15
const FEVER_RATE: = 1.8
const TICKET_PIECES: = [22, 60]
const TICKETS_MOST: = 2
const RARE_TICKET_CHANCE: = 0.01
const RARE_WEEKLY_CHANCE: = 0.12
const WEEKLY_STEP: = 5.0
const WEEKLY_CEIL_SEG: = 3
const WEEKLY_MOST: = 8
const POINT_CHANCE: = 0.06
const TUB_NOTE_PER: = 12.0
const POINT_SHOW_TIME: = 1.4
const POINTS_MOST: = 30


const SCORE_HIT: = 10
const SCORE_COMBO_K: = 1.0 / 30.0
const SCORE_COMBO_MOST: = 60
const SCORE_FEVER: = 2
const SCORE_FED: = 5
const BEST_FILE: = "user://sort_proto.cfg"
const HELPER_EVERY: = 4.0
const HELPER_MOST: = 3


const GOOD_MOST: = 1
const TIMEPLUS_MOST: = 3
const DISCOUNT_GOODS: = ["time", "guard", "spots", "timeplus"]
const GOOD_RISE: = 1.25
const REROLL_RISE: = 1.5
const GUIDE_ITEMS: = 6
const NIBBLE_EVERY: = 6.0
const NIBBLE_CHANCE: = 0.25
const FEAST_TIME: = 1.8
const TUB_DRAW_MAX: = 26

const TUB_RIM_Y: = -92.0
const TUB_RX: = 92.0
const TUB_RX_BOT: = 76.0
const TUB_GAP_X: = 28.0
const TUB_GAP_Y: = 21.0
const TUB_ROW_BIAS: = 1.1
const TUB_POTATO: = 50.0
const MASK_REVEAL_Y: = 0.4
const MASK_REVEAL_TIME: = 0.3

const GY: = 1060.0
const LANE_X: = 360.0
const LANE_W: = 196.0
const LANE_TOP: = 210.0
const LANE_END: = 1008.0
const ITEM_H: = 84.0
const BOSS_FOOT: = Vector2(132, 1098)
const BOSS_TALL: = 250.0
const FARM_AT: = Vector2(592, 1106)
const PAD_Y: = 1140.0
const ZONE_MID: = 200.0
const PAD_H: = 80.0
const PAD_W: = 286.0


const SWAP_AT: = [6.0, 15.0]
const SWAP_MOVE: = 0.35
const SWAP_WARN: = 2.0


const COMP_BASE: = 6
const COMP_MAX: = 12
const COMP_X: = [
	104.0, 140.0, 68.0, 176.0, 32.0, 212.0, 
	114.0, 150.0, 78.0, 186.0, 42.0, 222.0
]
const COMP_MID: = 127.0
const COMP_Y: = [
	-20.0, -20.0, -18.0, -18.0, -22.0, -22.0, 
	-60.0, -60.0, -58.0, -58.0, -62.0, -62.0
]
const COMP_SWAP_ARC: = [
	44.0, 44.0, 44.0, 44.0, 44.0, 44.0, 
	44.0, 44.0, 44.0, 44.0, 44.0, 44.0
]
const COMP_TALL: = 54.0
const LEAVE_TIME: = 0.55
const SIDE_SHADE: = Color(0.29, 0.18, 0.14, 0.34)
const BACK_PAD: = 20.0
const HUD_END: = 138.0
const RAIN_DIR: = Vector2(-0.177153, 0.984183)
const RAIN_PUDDLES: = [Vector3(42.0, GY + 14.0, 34.0), Vector3(250.0, GY + 14.0, 48.0), Vector3(470.0, GY + 14.0, 40.0)]
const FOG_BANDS: = [[320.0, 360.0, 14.0, 0], [470.0, 760.0, 18.0, 1], [640.0, 500.0, 16.0, 2], [820.0, 860.0, 22.0, 0]]
const SKY_CLOUDS: = [[-60.0, GY - 250.0, 0.36, 2, 0.45], [520.0, GY - 205.0, 0.46, 1, 0.5], [-70.0, 250.0, 0.8, 0, 0.8], [520.0, 560.0, 0.7, 1, 0.75], [-90.0, 640.0, 0.6, 2, 0.7]]
const FIELD_CLUMPS: = [[18.0, 0.62, 6.0], [262.0, 0.42, 16.0], [470.0, 0.52, 2.0], [662.0, 0.5, 10.0]]

const INK: = Color("4a3a33")
const PAPER: = Color("fbf3e2")
const PINK: = Color("ff6f9c")
const GOLD: = Color("f2b632")
const GOOD: = Color("57b26a")
const BAD: = Color("e0525a")
const ROT: = Color(0.3, 0.86, 0.42)
const NOTE_COL: = Color(1.25, 1.0, 0.45)
const SOIL_HOLE: = Color("5c381f")

const SKIES: = [[Color("acd9ee"), Color("f7f5e6")], [Color("a3c7e3"), Color("fbe8c8")], [Color("e3b39c"), Color("fbe3c0")], 
	[Color("8c88b6"), Color("ecc1aa")], [Color("3b4780"), Color("6e6fa3")], [Color("1b2550"), Color("43477e")]]
const MOODS: = [[0.0, 0.0], [0.25, 0.0], [0.85, 0.05], [0.5, 0.45], [0.05, 0.85], [0.0, 1.0]]

const PIC: = {
	"potato": "sprites/potato", "baked": "sprites/jar_potato", "rainbow": "dig/potato_3", "rotten": "sprites/potato", 
	"lup0": "sprites/lupa_basic", "lup1": "sprites/lupa_2", "rare": "sprites/look_hot", "masked": "sprites/lupa_sleep", 
	"candy": "icons/candy", "boss": "sprites/boss", "tuber": "launch/tuber_2", 
	"sprout": "props/event_sprout", "guard": "sprites/lupa_guard", "clock": "sprites/item_clock", "star": "sprites/item_star", 
	"rstar": "sprites/rebirth_star", "stall": "props/shop_stall", "plate": "ui/clock_plate", 
	"mound2": "launch/mound", "panel": "ui/panel", "btnp": "ui/button_primary", "btnw": "ui/button", 
	"soil": "bg/field_soil", "grass": "bg/field_grass", "clump": "bg/field_clump", "hill": "bg/sky_hill", 
	"glow": "bg/sky_glow", "moon": "bg/sky_moon", "twinkle": "bg/sky_twinkle", "grain": "bg/sky_grain", 
	"cloud0": "bg/sky_cloud_0", "cloud1": "bg/sky_cloud_1", "cloud2": "bg/sky_cloud_2", 
	"shade0": "bg/sky_cloud_0_shade", "shade1": "bg/sky_cloud_1_shade", "shade2": "bg/sky_cloud_2_shade", 
	"a_fever": "icons/aug/feverish", "a_strong": "icons/aug/strong", "a_luck": "icons/aug/luck", 
	"a_star": "icons/aug/star", "a_gold": "icons/aug/gold", "a_spread": "icons/aug/spread", "a_slow": "icons/aug/slow", 
}


const T: = preload("res://scripts/tuning.gd")
const LUP_SKIP: = ["look_final", "look_999", "look_bonk", "look_toast"]



const TASTES: = [
	{"like": "baked", "hate": "", "line": "오늘 루뺘는 군고구마를 좋아해요 (×2)"}, 
	{"like": "potato", "hate": "", "line": "오늘 루뺘는 고구마를 좋아해요 (×2)"}, 
	{"like": "rainbow", "hate": "", "line": "오늘 루뺘는 무지개 고구마를 좋아해요 (×2)"}, 
]

const WEATHERS: = {
	"rain": {"name": "소나기", "line": "빗길이라 빨라져요"}, 
	"dusk": {"name": "안개", "line": "가까이 와야 보여요"}, 
	"wind": {"name": "산들바람", "line": "살랑살랑 흔들려요"}, 
}

const PERKS: = {
	"helper": {"name": "도와줘 루뺘", "line": "4초마다 통에\n고구마를 하나 넣어 줘요", "pic": "lup1"}, 
	"eye": {"name": "눈썰미", "line": "고구마 이불 속\n루뺘가 바로 보여요", "pic": "masked"}, 
	"compost": {"name": "퇴비", "line": "썩은 고구마를 날리면\n시간이 1초 늘어요", "pic": "rotten"}, 
	"gold": {"name": "무지개 밭", "line": "무지개 고구마가\n2배 자주 나와요", "pic": "rainbow"}, 
	"guard": {"name": "버팀", "line": "구간마다 2번 틀려도\n콤보가 이어져요", "pic": "guard"}, 
	"down": {"name": "별사탕", "line": "썩은 고구마 → 별사탕\n점수는 1.3배예요", "pic": "candy"}, 
	"spicy": {"name": "더 매운맛", "line": "방해가 2배 많아지고\n점수는 1.5배예요", "pic": "rare"}, 
	"slow": {"name": "느긋한 손", "line": "구간마다 시간이\n5초 더 늘어요", "pic": "clock"}, 
	"fever": {"name": "긴 피버", "line": "배달 피버가\n2초 더 길어져요", "pic": "star"}, 
	"spark": {"name": "불씨", "line": "콤보 25마다\n배달 피버가 켜져요", "pic": "a_fever"}, 
	"mouth": {"name": "큰 입", "line": "오늘 입맛 고구마가\n3배예요", "pic": "a_strong"}, 
	"magnet": {"name": "알아서 냠냠", "line": "놓친 루뺘가 구간마다\n1마리 옆자리로 가요", "pic": "a_luck"}, 
	"pouch": {"name": "별 주머니", "line": "통에서 얻는 별의 소리\n1.5배예요", "pic": "a_star"}, 
	"wide": {"name": "넓은 옆자리", "line": "옆자리가 3칸 늘고\n통 고구마를 안 먹어요", "pic": "a_gold"}, 
	"clover": {"name": "행운 고구마", "line": "환생 포인트가\n두 배로 잘 나와요", "pic": "a_spread"}, 
	"peek": {"name": "미리 보기", "line": "다음에 올 것 3개가\n미리 보여요", "pic": "star"}, 
	"snack": {"name": "간식", "line": "별의 소리를\n2개 받아요", "pic": "candy"}, 
}
const SNACK_NOTES: = 2


const GOODS: = {
	"time": {"name": "다음 구간 +6초", "cost": 2, "pic": "clock", "line": "다음 구간 시간이\n6초 늘어요"}, 
	"life": {"name": "목숨 +1", "cost": 4, "pic": "heart", "line": "무한 모드\n목숨이 하나 늘어요"}, 
	"guard": {"name": "버팀 +2", "cost": 2, "pic": "guard", "line": "두 번 틀려도\n콤보가 이어져요"}, 
	"fever": {"name": "피버로 시작", "cost": 3, "pic": "star", "line": "다음 구간을\n피버로 시작해요"}, 
	"rainbow": {"name": "무지개 셋", "cost": 3, "pic": "rainbow", "line": "무지개 고구마\n3개가 먼저 와요"}, 
	"reroll": {"name": "다시 뽑기", "cost": 1, "pic": "candy", "line": "단련 카드 셋을\n새로 뽑아요"}, 
	"bigtub": {"name": "큰 통", "cost": 3, "pic": "tub", "line": "통에서 얻는\n별의 소리가 2배예요"}, 
	"spots": {"name": "옆자리 +2", "cost": 2, "pic": "lup0", "line": "루뺘 옆자리가\n2칸 늘어요"}, 
	"timeplus": {"name": "매 구간 +2초", "cost": 2, "pic": "clock", "line": "구간마다 시간이\n2초 늘어요"}, 
	"unveil": {"name": "이불 걷기", "cost": 2, "pic": "masked", "line": "이불 속 루뺘가\n바로 보여요"}, 
}
const RARE_GOODS: = {
	"rare_ticket": {"name": "환생권", "cost": 8, "pic": "rstar", "line": "환생권\n1장을 받아요"}, 
	"rare_weekly": {"name": "주간 고구마 +5%", "cost": 6, "pic": "potato", "line": "주간 고구마 버프\n+5% (모두에게)"}, 
}

var pics: = {}
var font: Font
var snd: Node

var rng: = RandomNumberGenerator.new()
var fx_rng: = RandomNumberGenerator.new()
var state: = "intro"
var last_state: = ""
var state_t: = 0.0
var seg: = 0
var seg_left: = 0.0
var lives: = 0
var life_pop: = 0.0
var seg_clock: = 0.0
var seg_play: = 0.0
var run_over: = false
var fed_count: = 0
var pick_row: = -1
var pick_col: = 0
var help_on: = false
var weather: = ""
var wx_fade: = 0.0
var taste: = 0
var items: Array = []
var upcoming: Array = []
var flying: Array = []
var bits: Array = []
var spawn_due: = 0.0
var since_spawn: = 0.0
var rest_count: = 0
var lups: Array = []
var rares: Array = []
var combo: = 0
var best: = 0
var fever_left: = 0.0
var fever_fill: = 0
var guard_left: = 0
var helper_clock: = 0.0
var helper_hop: = 0.0
var perks: Array = []
var offer: Array = []
var shop: Array = []
var buy_counts: = {}
var shop_counts: = {}
var rare_bought: = false
var shake: = 0.0
var flash: = 0.0
var banner: = ""
var banner_sub: = ""
var banner_t: = 0.0
var banner_icon: = ""
var clock: = 0.0
var burp_t: = 0.0
var cam: = Vector2.ZERO


var fed: = 0.0
var sent: = 0
var right: = 0
var wrong: = 0
var pieces: = 0
var earned: = 0
var notes: = 0
var notes_spent: = 0
var note_pop: = 0.0
var point_t: = 0.0
var point_shown: = 0
var bought_tickets: = 0
var bought_weekly: = 0
var score: = 0
var best_score: = 0
var best_hot: = 0
var best_file: = BEST_FILE
var hot: = false
var food_got: = 0.0
var fixed_hot: = -1
var clump_side: = 0
var clump_run: = 0
var new_best: = false
var score_pop: = 0.0
var paused: = false
var pause_down: = ""
var pause_ms: = 0
var run_time: = 0.0


var host: Node = null
var side: = 0.0
var below: = 0.0


var next_time: = 0.0
var next_guard: = 0
var next_fever: = 0
var next_rainbow: = 0
var next_bigtub: = 0
var next_spots: = 0
var time_plus_n: = 0
var next_unveil: = false
var weekly_gifted: = false
var force_near_k: = 0.0
var force_belly: = 0.0
var force_lives: = 0
var force_weekly: = 0
var rainbow_due: = 0
var seg_bigtub: = 0
var seg_spots: = 0
var seg_unveil: = false
var magnet_left: = 0


var boss_squash: = 0.0
var boss_hop: = 0.0
var boss_no: = 0.0
var boss_belly: = 0.0
var boss_near: = 0.0
var tub_pop: = 0.0
var swap_goal: = 0.0
var swap_warn: = 0.0
var swap_k: = 0.0
var miss_grace: = 0.0
var guide_left: = 0


var cv: CanvasItem
var back: Node2D
var back_key: = ""
var sky_now: = 0.0
var force_sky: = -1.0
var pad_fx: = {}
var tub: Array = []
var tub_slots: Array = []
var companions: Array = []
var leavers: Array = []
var feast_t: = 0.0
var feast_total: = 0
var feast_visual: = 0
var feast_sent: = 0
var feast_pool: Array = []
var eaten: = 0
var combo_pop: = 0.0
var boxes: = {}
var force_wx: = ""


var press_at: = Vector2.ZERO
var pressing: = false
var press_used: = false
var press_wait: = false
var press_state: = ""
var press_mode: = -1


var shot_path: = ""
var shot_at: = 0.0
var is_movie: = false
var force_seg_left: = 0.0
var bot: = false
var bot_clock: = 0.0
var want_pick: = false
var want_done: = false
var force_tickets: = 0
var want_clear: = false
var want_swap: = false
var args_swap_mid: = false
var want_warn: = false
var want_feast: = false
var want_eat: = false
var force_tub: = 0
var force_comp: = 0
var force_spots: = 0
var comp_shot_leave: = false
var force_perks: Array = []
var force_shake: = false
var force_notes: = 0
var force_rare: = ""
var force_buys: Array = []
var force_sel: = ""
var force_help: = false
var want_point: = false
var force_press: = -99
var force_press_ok: = true
var force_press_done: = false
var force_combo: = 0
var force_fever: = false
var fever_flash: = 0.0
var bare_text: = false

func _ready() -> void :
	cv = self
	for id in PIC: pics[id] = load("res://assets/%s.png" % PIC[id])
	for look in T.MY_LOOKS:
		if look in LUP_SKIP: continue
		lups.append("lup:" + look)
		pics["lup:" + look] = load("res://assets/sprites/%s.png" % look)
	for look in T.RARE_LOOKS:
		if look in LUP_SKIP: continue
		rares.append("rare:" + look)
		pics["rare:" + look] = load("res://assets/sprites/%s.png" % look)
	font = load("res://assets/fonts/Jua-Regular.ttf")
	_make_frame()
	_make_tub_slots()
	snd = preload("res://scripts/sound.gd").new()
	var args: = {}
	if host == null:
		for a in OS.get_cmdline_user_args():
			var p = a.split("=", true, 1)
			args[p[0]] = p[1] if p.size() > 1 else "1"
	_load_best()
	if fixed_hot >= 0: hot = fixed_hot == 1
	shot_path = args.get("shot", "")
	is_movie = args.has("movie")
	bare_text = args.has("bare")
	force_seg_left = float(args.get("segleft", "0"))
	if args.has("hot"): hot = int(args.get("hot", "1")) != 0
	elif shot_path != "" or is_movie: hot = false
	shot_at = float(args.get("at", "3"))
	bot = args.has("bot")
	want_pick = args.has("pick")
	want_done = args.has("done")
	force_tickets = int(args.get("tickets", "0"))
	want_clear = args.has("clear")
	want_swap = args.has("swap")
	args_swap_mid = args.get("swap", "") == "mid"
	want_warn = args.has("warn")
	want_feast = args.has("feast")
	want_eat = args.has("eat")
	force_tub = int(args.get("tub", "10" if want_eat else "0"))
	force_comp = int(args.get("comp", "3" if want_eat else "0"))
	force_spots = int(args.get("spots", "0"))
	force_shake = args.has("shake")
	force_notes = int(args.get("notes", "0"))
	force_rare = args.get("rare", "")
	force_weekly = int(args.get("weekly", "0"))
	force_lives = int(args.get("lives", "0"))
	force_belly = float(args.get("belly", "0"))
	force_near_k = float(args.get("neark", "0"))
	want_point = args.has("point")
	if args.has("press"): force_press = int(args.get("press", "1"))
	force_press_ok = int(args.get("pressok", "1")) != 0
	force_combo = int(args.get("combo", "0"))
	force_fever = args.has("fever")
	force_sel = args.get("sel", "")
	force_help = args.has("help")
	for k in args.get("buys", "").split(",", false):
		force_buys.append(int(k))
	for k in args.get("perks", "").split(",", false):
		if PERKS.has(k): force_perks.append(k)
	snd.muted = shot_path != "" or (is_movie and not args.has("sfx"))
	if host != null and host.get("sound") != null:
		snd.muted = host.sound.muted
		snd.set_sfx(host.sound.sfx_volume)
		snd.set_music(host.sound.music_volume)
	add_child(snd)
	snd.music("game")
	if is_movie: snd.set_music(0.0)
	if args.has("seed"): rng.seed = int(args.seed)
	else: rng.randomize()
	var day_num = int(floor((Time.get_unix_time_from_system() + float(Time.get_time_zone_from_system().bias) * 60.0) / 86400.0))
	taste = int(args.get("taste", str(posmod(day_num, TASTES.size()))))
	Engine.time_scale = float(args.get("fast", "1"))
	force_wx = args.get("wx", "")
	force_sky = float(args.get("sky", "-1"))
	guide_left = GUIDE_ITEMS if (shot_path == "" and not is_movie) or args.has("guide") else 0
	back = Node2D.new()
	back.show_behind_parent = true
	back.draw.connect(_draw_backdrop)
	add_child(back)
	if (shot_path != "" or is_movie) and not args.has("intro"):
		var start_seg = int(args.get("seg", "4" if (want_swap or want_warn) else "0"))
		_start_run(start_seg)
		if args.has("endfeast"):
			want_pick = true
			shot_at = 0.0
			_end_seg()
		if want_feast:
			shot_at = 0.0
			_end_seg()
		if want_clear:
			shot_at = 0.0
			state = "clear"



func _start_run(from_seg: int = 0) -> void :
	seg = maxi(from_seg, 0)
	run_over = want_done
	fed_count = 0
	perks.clear()
	perks.append_array(force_perks)
	combo = 0
	fever_fill = 0
	lives = force_lives if force_lives > 0 else ENDLESS_LIVES
	life_pop = 0.0
	best = 0
	fed = 0.0
	food_got = 0.0
	sent = 0
	right = 0
	wrong = 0
	pieces = 0
	earned = 0
	notes = force_notes
	notes_spent = 0
	note_pop = 0.0
	point_t = 0.0
	point_shown = 0
	buy_counts.clear()
	shop_counts.clear()
	rare_bought = false
	bought_tickets = force_tickets
	bought_weekly = force_weekly
	weekly_gifted = false
	score = 0
	clump_side = 0
	clump_run = 0
	new_best = false
	paused = false
	run_time = 0.0
	score_pop = 0.0
	next_time = 0.0
	next_guard = 0
	next_fever = 0
	next_rainbow = 0
	next_bigtub = 0
	next_spots = force_spots
	time_plus_n = 0
	next_unveil = false
	rainbow_due = 0
	seg_bigtub = 0
	seg_spots = force_spots
	seg_unveil = false
	magnet_left = 0
	boss_belly = force_belly
	boss_near = 0.0
	guard_left = 0
	swap_goal = 0.0
	swap_warn = 0.0
	swap_k = 0.0
	pad_fx.clear()
	force_press_done = false
	eaten = 0
	tub.clear()
	companions.clear()
	leavers.clear()
	comp_shot_leave = false
	for i in force_tub:
		var k = "rainbow" if i % 11 == 10 else ("baked" if i % 5 == 4 else "potato")
		tub.append(k)
	for i in force_comp:
		_add_companion(lups[(i * 7 + 3) % lups.size()])
	if want_eat:
		for i in companions.size():
			companions[i].nibble_t = maxf(0.0, 1.3 - float(i) * 0.5)
	_start_seg()
	if force_combo > 0:
		combo = force_combo
		fever_fill = combo % fever_every()
		best = combo
	if force_fever:
		fever_left = _fever_time()
		fever_flash = 1.0

func _start_seg() -> void :
	state = "play"
	items.clear()
	upcoming.clear()
	seg_clock = 0.0
	seg_play = 0.0
	seg_left = _seg_time(seg) + (0.0 if _endless() else (5.0 if "slow" in perks else 0.0) + next_time + 2.0 * float(time_plus_n))
	if force_seg_left > 0.0: seg_left = force_seg_left
	fever_left = _fever_time() * float(next_fever)
	if fever_left > 0.0: fever_flash = 1.0
	guard_left = (2 if "guard" in perks else 0) + next_guard
	rainbow_due = next_rainbow
	seg_bigtub = next_bigtub
	seg_spots = next_spots
	seg_unveil = next_unveil
	magnet_left = 1 if "magnet" in perks else 0
	next_time = 0.0
	next_guard = 0
	next_fever = 0
	next_rainbow = 0
	next_bigtub = 0
	next_spots = 0
	next_unveil = false
	helper_clock = 0.0
	since_spawn = 0.0
	spawn_due = 0.0
	rest_count = 0
	miss_grace = 0.0
	wx_fade = 0.0
	if not _is_big(seg):
		weather = WEATHERS.keys()[rng.randi() % WEATHERS.size()]
		if force_wx != "": weather = force_wx
		var weather_name = Lang.L(WEATHERS[weather].name)
		_banner((Lang.L("무한 %d구간 · %s") % [_endless_n(seg), weather_name]) if _endless() else (Lang.L("%d구간 · %s") % [seg + 1, weather_name]), Lang.L(WEATHERS[weather].line))
		banner_icon = weather
	else:
		weather = ""
		_banner(Lang.L("큰 배달!"), Lang.L("주간 루뺘가 다가왔어요"))
	_fill_upcoming()

	var mask_limit = lerpf(LANE_TOP, LANE_END, 0.25)
	var y = lerpf(LANE_TOP, LANE_END, START_FILL)
	while y > LANE_TOP - 40.0:
		_spawn()
		while y >= mask_limit and items[-1].kind == "masked":
			items.pop_back()
			_spawn()
		items[-1].y = y
		y -= _gap()
	snd.play("level")

func _end_seg() -> void :
	items.clear()
	swap_warn = 0.0
	swap_goal = 0.0
	var carry_notes: = 0
	for b in bits:
		if b.kind == "text": carry_notes += int(b.get("note", 0))
	bits = bits.filter( func(b): return b.kind != "text")

	var keep: Array = []
	var arrive: Array = []
	for f in flying:
		if f.dir == 8:
			keep.append(f)
		else:
			arrive.append(f)
	arrive.sort_custom( func(a, b): return (a.dur - a.t) < (b.dur - b.t))
	for f in arrive:
		if f.dir == 1 and f.ok:
			for m in int(f.get("count", 1)): tub.append(f.kind)
		elif f.dir < 0 and f.ok:
			_add_companion(f.pic)
	flying = keep
	state = "feast"
	feast_t = 0.0
	feast_total = tub.size()
	feast_visual = mini(feast_total, 20)
	feast_sent = 0
	feast_pool = tub.duplicate()
	fed += float(feast_total) * reward_x()
	fed_count += feast_total
	if feast_total > 0: _score_add(feast_total * SCORE_FED)
	var base_notes = int(floor(float(feast_total) / TUB_NOTE_PER))
	var note_mult = (1.5 if "pouch" in perks else 1.0) * pow(2.0, float(seg_bigtub))
	var tub_notes = int(floor(float(base_notes) * note_mult))
	if tub_notes > 0 or carry_notes > 0:
		_note_gain(tub_notes, carry_notes)
	if feast_total > 0:
		snd.play("buy", 1.15)


func _pay_seg(big: bool) -> void :
	if host == null or shot_path != "" or bot or is_movie or not host.has_method("sort_seg_pay"): return
	var got: float = host.sort_seg_pay(big)
	if got <= 0.0: return
	food_got += got
	_pop(_tub_at() + Vector2(0, -150), Lang.L("고구마 +%s") % host.big_text(got), GOLD.darkened(0.2), 34)

func _after_feast() -> void :
	tub.clear()

	if not run_over and _endless() and _endless_n(seg) >= WEEKLY_CEIL_SEG and bought_weekly == 0 and not weekly_gifted:
		weekly_gifted = true
		bought_weekly += 1
		_banner(Lang.L("주간 고구마 +%s%%!") % String.num(WEEKLY_STEP), Lang.L("꾸준히 버텨서 받았어요"), 2.6)
		snd.play("level")
	for c in companions:
		_leave_companion(c.pic, _companion_pos(c))
	companions.clear()
	if not run_over: _pay_seg(_is_big(seg))
	if run_over:
		_finish()
		snd.play("level")
	elif not _is_big(seg):
		if _endless() and lives < LIVES_MOST:
			lives += 1
			life_pop = 1.0
			_pop(_boss_head() + Vector2(0, -40), Lang.L("목숨 +1"), PINK, 36)
		_open_shop()
	else:
		if _endless() and lives < LIVES_MOST:
			lives += 1
			life_pop = 1.0
			_pop(_boss_head() + Vector2(0, -40), Lang.L("목숨 +1"), PINK, 36)
		state = "burp"
		banner_t = 0.0
		burp_t = 0.0
		shake = 0.9
		boss_squash = 1.0
		for i in range(26):
			_bit(_boss_mouth(), Vector2.from_angle(rng.randf() * TAU) * rng.randf_range(160, 520), 1.1, Color(GOLD, 0.9), rng.randf_range(5, 11))
		_ring(_boss_mouth(), PINK)
		snd.play("jackpot")


func _clear_choose(go: bool) -> void :
	if state != "clear": return
	if go:
		lives = ENDLESS_LIVES
		_open_shop()
	else:
		_finish()
	snd.play("buy" if go else "level")


func _finish() -> void :
	state = "done"
	paused = false
	flying.clear()
	bits.clear()

	if host != null and shot_path == "" and not bot and score >= 1 and host.get("rank") != null:
		host.rank.offer("sort", {"score": score, "seg": seg + 1, "combo": best, "time": snappedf(maxf(run_time, 0.1), 0.1)})
	var cur_best = best_hot if hot else best_score
	if score > cur_best:
		new_best = cur_best > 0 or score > 0
		if hot: best_hot = score
		else: best_score = score
		if shot_path == "" and not bot and not is_movie:
			var cfg: = ConfigFile.new()
			cfg.load(best_file)
			cfg.set_value("best", "score_hot" if hot else "score", score)
			cfg.save(best_file)

func _load_best() -> void :
	var cfg: = ConfigFile.new()
	if cfg.load(best_file) == OK:
		best_score = maxi(0, int(cfg.get_value("best", "score", 0)))
		best_hot = maxi(0, int(cfg.get_value("best", "score_hot", 0)))
		hot = bool(cfg.get_value("pref", "hot", false))

func _set_hot(v: bool) -> void :
	if hot == v: return
	hot = v
	snd.play("pick", 1.25 if hot else 1.05, -10.0)
	if shot_path == "" and not bot and not is_movie:
		var cfg: = ConfigFile.new()
		cfg.load(best_file)
		cfg.set_value("pref", "hot", hot)
		cfg.save(best_file)

func _score_add(n: int) -> void :
	if n <= 0: return
	score += n
	score_pop = 1.0


func _hit_score() -> int:
	var k = (1.0 + float(mini(combo, SCORE_COMBO_MOST)) * SCORE_COMBO_K) * reward_x() * (HOT_SCORE if hot else 1.0)
	return int(round(float(SCORE_HIT) * k)) * (SCORE_FEVER if fever_left > 0.0 else 1)


func _comma(n: int) -> String:
	var s = str(absi(n))
	var out = ""
	while s.length() > 3:
		out = "," + s.substr(s.length() - 3) + out
		s = s.substr(0, s.length() - 3)
	return ("-" if n < 0 else "") + s + out


func _follow_host() -> void :
	if host != null and host.has_method("col_x"):
		side = maxf(0.0, host.col_x())
		position.x = side
		if host.has_method("view"): below = maxf(0.0, host.view().y - H)


func live() -> bool:
	return host != null and not state in ["intro", "done"]


func away() -> void :
	if live() and not paused: _pause(true)


func go_back() -> void :
	if paused: _pause(false)
	elif live(): _pause(true)
	else: _leave()

func _pause(on: bool) -> void :
	if paused == on: return
	paused = on
	pause_ms = Time.get_ticks_msec()
	pause_down = ""
	pressing = false
	press_wait = false
	press_used = false
	press_state = ""
	press_mode = -1
	_release_pads()
	snd.pause_music(on)
	snd.play("pick", 1.2 if on else 1.3, -8.0)


func _pause_quit(to_main: bool) -> void :
	paused = false
	snd.pause_music(false)
	_finish()
	if to_main: _leave()


func _pause_btn() -> Rect2:
	return Rect2(W - 190.0, T.HUD_TOP, 170.0, 74.0)

func _pause_btn_on() -> bool:
	return host != null and not paused and state in ["play", "feast", "burp"]

func _pause_rect() -> Rect2:
	return Rect2(W * 0.5 - 260.0, (H - 560.0) * 0.5, 520.0, 560.0)


func _pause_buttons() -> Array:
	var p = _pause_rect()
	var x = p.position.x + 70.0
	var w = p.size.x - 140.0
	return [["go", Rect2(x, p.position.y + 196.0, w, 88.0), Lang.L("이어하기")], ["quit", Rect2(x, p.position.y + 300.0, w, 88.0), Lang.L("그만하기")], 
		["main", Rect2(x, p.position.y + 404.0, w, 88.0), Lang.L("메인으로")]]


func _pause_input(event: InputEvent) -> void :
	if Time.get_ticks_msec() - pause_ms < 300: return
	if event is InputEventKey:
		if event.pressed and not event.echo and event.keycode in [KEY_ESCAPE, KEY_BACKSPACE, KEY_SPACE, KEY_ENTER, KEY_KP_ENTER]: _pause(false)
		return
	var pressed: = false
	var pos: = Vector2.ZERO
	if event is InputEventScreenTouch:
		pressed = event.pressed
		pos = event.position
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.device != InputEvent.DEVICE_ID_EMULATION:
		pressed = event.pressed
		pos = event.position
	else:
		return
	pos = get_global_transform_with_canvas().affine_inverse() * pos

	var at: = ""
	for b in _pause_buttons():
		if b[1].has_point(pos): at = b[0]
	if pressed:
		pause_down = at
		return
	var was = pause_down
	pause_down = ""
	if at == "" or at != was: return
	for b in _pause_buttons():
		if b[0] != at: continue
		match b[0]:
			"go": _pause(false)
			"quit": _pause_quit(false)
			"main": _pause_quit(true)
		return


func _leave() -> void :
	if host == null: return
	snd.play("wisp")
	host.call_deferred("_sort_close")


func _go_rect() -> Rect2:
	var y = 906.0 if state == "intro" else (978.0 if state == "done" else 946.0)
	var h = 88.0 if state == "intro" else 84.0
	if host == null: return Rect2(W * 0.5 - 150, y, 300, h)
	return Rect2(308, y, 344, h)

func _leave_rect() -> Rect2:
	var go = _go_rect()
	return Rect2(68, go.position.y, 224, go.size.y)

func _mode_rect(is_hot: bool) -> Rect2:
	if fixed_hot >= 0: return Rect2(255.0, 820.0, 210.0, 60.0)
	return Rect2(369.0 if is_hot else 141.0, 820.0, 210.0, 60.0)

func _clear_go_rect() -> Rect2:
	return Rect2(W * 0.5 - 160, 812, 320, 92)

func _clear_end_rect() -> Rect2:
	return Rect2(W * 0.5 - 120, 922, 240, 64)


func _endless_n(s: int) -> int:
	return s - SEG_TIME.size() + 1

func _open_shop() -> void :
	state = "pick"
	pick_row = -1
	pick_col = 0
	help_on = force_help
	_deal_offer()
	var next_endless = seg + 1 >= SEG_TIME.size()
	var pool = ["life" if next_endless else "time", "guard", "fever", "rainbow", "bigtub", "spots", "timeplus", "unveil"]
	if next_endless: pool.erase("timeplus")
	if time_plus_n >= TIMEPLUS_MOST: pool.erase("timeplus")
	if next_endless and lives >= LIVES_MOST: pool.erase("life")
	shop.clear()
	shop_counts.clear()
	rare_bought = false
	var rare_id: = ""
	if force_rare == "ticket": rare_id = "rare_ticket"
	elif force_rare == "weekly": rare_id = "rare_weekly"
	else:
		var rr = rng.randf()
		if rr < RARE_TICKET_CHANCE and _tickets() < TICKETS_MOST: rare_id = "rare_ticket"
		elif rr < RARE_TICKET_CHANCE + RARE_WEEKLY_CHANCE and bought_weekly < WEEKLY_MOST: rare_id = "rare_weekly"
	if rare_id != "": shop.append(rare_id)
	while shop.size() < 3: shop.append(pool.pop_at(rng.randi() % pool.size()))
	shop.append("reroll")
	if force_buys.size() > 0:
		for idx in force_buys: _buy(idx)
		force_buys.clear()
	if force_sel.length() >= 2:
		pick_row = 0 if force_sel[0] == "c" else 1
		pick_col = int(force_sel.substr(1))
	snd.play("wisp")

func _feast_step(delta: float) -> void :
	feast_t += delta
	if feast_visual > 0:
		var target_sent = mini(feast_visual, int(floor(feast_t / 1.05 * float(feast_visual))) + 1)
		while feast_sent < target_sent:
			var idx = mini(feast_pool.size() - 1, int(floor(float(feast_sent) * float(feast_pool.size()) / float(feast_visual))))
			var k: String = feast_pool[idx] if feast_pool.size() > 0 else "potato"
			var off = Vector2(rng.randf_range(-24, 24), rng.randf_range(-16, 16))
			var to = _boss_mouth() + off
			var comp_idx = -1
			if companions.size() > 0 and feast_sent % 3 == 1:
				comp_idx = (feast_sent / 3) % companions.size()
				to = _companion_pos(companions[comp_idx]) + Vector2(0, -14)
			var from = _tub_top(1) + Vector2(rng.randf_range(-20, 20), -8)
			flying.append({"pic": k, "kind": k, "from": from, "to": to, "off": off, "t": 0.0, "dur": 0.42, "dir": 7, "ok": true, "spin": rng.randf_range(-7, 7), "tall": 72.0, "comp_idx": comp_idx})
			feast_sent += 1
			tub_pop = 0.55
			var remain = int(round(float(feast_total) * (1.0 - float(feast_sent) / float(feast_visual))))
			while tub.size() > remain: tub.pop_back()
	elif feast_sent == 0 and feast_t >= 0.72:
		feast_sent = 1
		boss_hop = 0.85
		boss_no = 0.6
		for c in companions: c.hop = 0.85
		_pop(_boss_head() + Vector2(0, -10), Lang.L("텅 비었어요!"), INK, 32)
	if feast_t >= FEAST_TIME:
		_after_feast()

func _deal_offer() -> void :
	var pool = PERKS.keys().filter( func(k): return k != "snack" and ( not k in perks or (k == "helper" and helpers() < HELPER_MOST)))
	if seg + 1 >= SEG_TIME.size():
		pool = pool.filter( func(k): return not k in ["slow", "compost"])
	offer.clear()
	while offer.size() < 3 and pool.size() > 0:
		offer.append(pool.pop_at(rng.randi() % pool.size()))
	if offer.size() < 3: offer.append("snack")

func _pick(i: int) -> void :
	if i < 0 or i >= offer.size(): return
	if offer[i] == "snack": notes += SNACK_NOTES
	else: perks.append(offer[i])
	snd.play("buy")
	seg += 1
	_start_seg()

func _is_rare(id: String) -> bool:
	return RARE_GOODS.has(id)

func _good_info(id: String) -> Dictionary:
	return RARE_GOODS[id] if RARE_GOODS.has(id) else GOODS[id]

func _good_cost(id: String) -> int:
	if RARE_GOODS.has(id): return int(RARE_GOODS[id].cost)
	var n: int = buy_counts.get(id, 0)
	var raw: int = int(ceili(float(GOODS[id].cost) * pow(REROLL_RISE if id == "reroll" else GOOD_RISE, float(n))))
	if id in DISCOUNT_GOODS:
		return maxi(1, raw - 1 - int(floor(float(n) / 7.0)))
	return raw


func _good_left(id: String) -> int:
	if _is_rare(id): return 0 if rare_bought else 1
	var shop_left: int = GOOD_MOST - int(shop_counts.get(id, 0))
	if id == "timeplus": return maxi(0, mini(TIMEPLUS_MOST - time_plus_n, shop_left))
	return maxi(0, shop_left)


func helpers() -> int:
	return perks.count("helper")


func _buy(i: int) -> void :
	if i < 0 or i >= shop.size(): return
	var id: String = shop[i]
	var rare = _is_rare(id)
	var cost = _good_cost(id)
	if _good_left(id) <= 0 or notes_left() < cost:
		snd.play("hurt", 1.4, -8.0)
		return
	notes_spent += cost
	note_pop = 1.0
	if rare:
		rare_bought = true
		if id == "rare_ticket": bought_tickets += 1
		else: bought_weekly = mini(bought_weekly + 1, WEEKLY_MOST)
	else:
		buy_counts[id] = buy_counts.get(id, 0) + 1
		shop_counts[id] = shop_counts.get(id, 0) + 1
		match id:
			"time": next_time += 6.0
			"life":
				lives = mini(lives + 1, LIVES_MOST)
				life_pop = 1.0
			"guard": next_guard += 2
			"fever": next_fever += 1
			"rainbow": next_rainbow += 3
			"reroll": _deal_offer()
			"bigtub": next_bigtub += 1
			"spots": next_spots += 1
			"timeplus": time_plus_n += 1
			"unveil": next_unveil = true
	snd.play("paid")

func notes_left() -> int:
	return notes - notes_spent

func _note_gain(n: int, show_extra: int = 0) -> void :
	if n > 0:
		notes += n
		note_pop = 1.0
	var shown = n + show_extra
	if shown > 0:
		_pop(Vector2(_tub_at().x, _tub_top(1).y - 68), Lang.L("별의 소리 +%d") % shown, GOLD.darkened(0.22), 32)
		bits[-1]["note"] = shown

func _point_gain(n: int) -> void :
	n = mini(n, POINTS_MOST - earned)
	if n <= 0: return
	earned += n
	if point_t > 0.0: point_shown += n
	else: point_shown = n
	point_t = POINT_SHOW_TIME


func _is_big(s: int) -> bool:
	return (s + 1) % 5 == 0


func _endless() -> bool:
	return seg >= SEG_TIME.size()

func _seg_time(s: int) -> float:
	if s < SEG_TIME.size(): return SEG_TIME[s]
	return SEG_TIME[-1] if _is_big(s) else SEG_TIME[0]

func _seg_speed(s: int) -> float:
	if s < SEG_SPEED.size(): return SEG_SPEED[s]
	return SEG_SPEED[-1] + ENDLESS_SPEED * float(s - SEG_SPEED.size() + 1)


func _gap() -> float:
	var g = SEG_GAP[seg] if seg < SEG_GAP.size() else SEG_GAP[-1] - 2.0 * float(seg - SEG_GAP.size() + 1)
	return maxf(g, GAP_FLOOR)

func speed() -> float:
	var v = _seg_speed(seg) + seg_clock * SPEED_RAMP
	if hot: v *= HOT_SPEED
	if weather == "rain": v *= 1.2
	v = minf(v, SPEED_MAX * (HOT_SPEED if hot else 1.0))
	if fever_left > 0.0: v *= FEVER_SPEED
	return v

func reward_x() -> float:
	var k = 1.0
	if "spicy" in perks: k *= 1.5
	if "down" in perks: k *= 1.3
	return k

func like_x() -> float:
	return 3.0 if "mouth" in perks else 2.0

func fever_every() -> int:
	return SPARK_EVERY if "spark" in perks else FEVER_EVERY

func _fever_time() -> float:
	return FEVER_TIME + (2.0 if "fever" in perks else 0.0)


func _tickets() -> int:
	var n = bought_tickets
	for p in TICKET_PIECES:
		if pieces >= p: n += 1
	return mini(n, TICKETS_MOST)


func _ticket_just_now() -> bool:
	if not pieces in TICKET_PIECES: return false
	var before = bought_tickets
	for p in TICKET_PIECES:
		if pieces - 1 >= p: before += 1
	return _tickets() > mini(before, TICKETS_MOST)


func _next_ticket_at() -> int:
	if _tickets() >= TICKETS_MOST: return 0
	for p in TICKET_PIECES:
		if pieces < p: return p
	return 0



func _make_item(kind: String) -> Dictionary:
	var pic = kind
	if kind == "lup": pic = lups[rng.randi() % lups.size()]
	elif kind == "rare": pic = rares[rng.randi() % rares.size()]
	var mask = kind == "masked" and not ("eye" in perks or seg_unveil)
	return {"kind": kind, "pic": "potato" if mask else pic, "y": LANE_TOP - 40.0, "x0": rng.randf_range(-1.0, 1.0), "t": rng.randf() * 10.0, "mask": mask, "reveal": 0.0}

func _roll_side(kind: String) -> int:
	return 1 if want({"kind": kind}) == 1 else -1

func _roll(exclude_side: int = 0) -> Dictionary:
	var r = rng.randf()
	var rain_k = 0.06 * (2.0 if "gold" in perks else 1.0)
	var spicy_k = 2.0 if "spicy" in perks else 1.0
	var extra = minf(0.06, 0.01 * float(maxi(0, seg - SEG_TIME.size() + 1)))
	var bad_kind = "candy" if "down" in perks else "rotten"
	var bad_w = (0.09 + extra) * spicy_k
	var mask_w = ((0.09 + extra) * spicy_k) if seg > 0 else 0.0
	if hot:
		var rest_w = 0.3 + 0.14 + rain_k + 0.3 + 0.04
		var w0 = bad_w + mask_w
		if w0 > 0.0:
			var p0 = w0 / (rest_w + w0)
			var p1 = minf(p0 * HOT_BAD, 0.9)
			var scale = (p1 * rest_w / (1.0 - p1)) / w0
			bad_w *= scale
			mask_w *= scale
	var table = [["potato", 0.3], ["baked", 0.14], ["rainbow", rain_k], [bad_kind, bad_w], ["lup", 0.3], ["rare", 0.04], ["masked", mask_w]]
	if exclude_side != 0:
		table = table.filter( func(row): return _roll_side(row[0]) != exclude_side)
	var kind: String = "potato" if exclude_side == 0 else table[0][0]
	var sum = 0.0
	for row in table: sum += row[1]
	r *= sum
	for row in table:
		r -= row[1]
		if r <= 0.0:
			kind = row[0]
			break
	return _make_item(kind)

func _clamp_upcoming() -> void :
	if not hot: return
	var side: = clump_side
	var run: = clump_run
	for i in upcoming.size():
		var s: = _roll_side(upcoming[i].kind)
		if run >= HOT_CLUMP and s == side:
			upcoming[i] = _roll(side)
			s = _roll_side(upcoming[i].kind)
		if s == side: run += 1
		else:
			side = s
			run = 1

func _fill_upcoming() -> void :
	while upcoming.size() < 3:
		upcoming.append(_roll())
	_clamp_upcoming()

func _spawn() -> void :
	if rainbow_due > 0:
		rainbow_due -= 1
		items.append(_make_item("rainbow"))
	elif fever_left > 0.0:
		items.append(_make_item(_good_food()))
	else:
		_fill_upcoming()
		var it: Dictionary = upcoming.pop_front()
		var s = _roll_side(it.kind)
		if s == clump_side: clump_run += 1
		else:
			clump_side = s
			clump_run = 1
		_fill_upcoming()
		items.append(it)


func _good_food() -> String:
	var foods = ["potato", "potato", "baked"]
	var hate = TASTES[taste].hate
	foods = foods.filter( func(k): return k != hate)
	if rng.randf() < 0.08: return "rainbow"
	return foods[rng.randi() % foods.size()]


func want(it: Dictionary) -> int:
	match it.kind:
		"potato", "baked", "rainbow": return 0 if TASTES[taste].hate == it.kind else 1
		"rotten", "candy": return 0
	return -1

func current() -> int:
	var best_i = -1
	for i in items.size():
		if items[i].y < LANE_TOP: continue
		if best_i < 0 or items[i].y > items[best_i].y: best_i = i
	return best_i

func item_pos(it: Dictionary) -> Vector2:
	var x = LANE_X
	if weather == "wind": x += sin(clock * 1.6 + it.t) * 16.0 * it.x0
	if it.mask: x += sin(clock * 15.0 + it.t) * 10.0
	return Vector2(x, it.y)


func _flick_hit(pos: Vector2) -> int:
	var hit = -1
	for i in items.size():
		var it: Dictionary = items[i]
		if it.mask or want(it) != 0 or it.y < LANE_TOP - 20.0: continue
		var d = pos - item_pos(it)
		if absf(d.x) < 64.0 and absf(d.y) < 54.0 and (hit < 0 or it.y > items[hit].y): hit = i
	return hit

func send(dir: int, by_helper: bool = false, idx: int = -1) -> int:
	if state != "play" or _swap_moving(): return 0
	var i = idx if idx >= 0 else current()
	if i < 0: return 0
	var it: Dictionary = items[i]
	var ok = want(it) == dir
	if it.mask and dir != -1: ok = false
	items.remove_at(i)
	var from = item_pos(it)
	var count: = 1
	if ok and dir == 1:
		count = int(round((2.0 if fever_left > 0.0 else 1.0) * (like_x() if TASTES[taste].like == it.kind else 1.0)))
	if dir == 0:
		_fly(it, from, Vector2(clampf(from.x + rng.randf_range(-190, 190), 60, W - 60), from.y - 560.0), dir, ok, 0.5)
		for n in range(7):
			_bit(from + Vector2(rng.randf_range(-30, 30), 20), Vector2(rng.randf_range(-160, 160), rng.randf_range(40, 220)), 0.45, Color(1, 1, 1, 0.85), rng.randf_range(5, 10))
	elif dir < 0:
		_fly(it, from, _boss_mouth(), dir, ok)
	else:
		_fly(it, from, _tub_at() + Vector2(0, -90), dir, ok, 0.26, count)
	if ok: _good(it, dir, from, by_helper)
	elif dir == 0: _miss(from, Lang.L("아까워요!"))
	else: _miss(from, Lang.L("아니에요!"))
	return 1 if ok else -1

func _fly(it: Dictionary, from: Vector2, to: Vector2, dir: int, ok: bool, dur: float = 0.26, count: int = 1) -> void :
	var pic = it.pic
	if it.kind == "masked": pic = "masked"
	flying.append({"pic": pic, "kind": it.kind, "from": from, "to": to, "t": 0.0, "dur": dur, "dir": dir, "ok": ok, "count": count, "spin": rng.randf_range(-6, 6) if dir != 0 else (14.0 if rng.randf() < 0.5 else -14.0)})

func _good(it: Dictionary, dir: int, at: Vector2, by_helper: bool) -> void :
	right += 1
	combo += 1
	best = maxi(best, combo)
	combo_pop = 1.0
	_score_add(_hit_score())
	if dir == 1:
		sent += 1
		if it.kind == "rainbow": pieces += 1
	elif dir == 0:
		var compost = "compost" in perks and it.kind in ["rotten", "candy"] and not _endless()
		_pop(at + Vector2(0, -60), Lang.L("퇴비 +1초") if compost else Lang.L("휙!"), GOOD, 34)
		if compost: seg_left += 1.0
	if not by_helper: guide_left = maxi(0, guide_left - 1)
	if rng.randf() < (POINT_CHANCE * 2.0 if "clover" in perks else POINT_CHANCE):
		_point_gain(1)
	if dir == -1 and it.mask and not by_helper:
		_point_gain(1)
		_pop(at + Vector2(0, -60), Lang.L("미리 알아봤어요!"), GOOD, 30)
	snd.play("pick", 1.0 + minf(combo, 40) * 0.012)
	if fever_left <= 0.0: fever_fill += 1
	if fever_fill >= fever_every() and not by_helper:
		fever_fill = 0
		fever_left = _fever_time()
		fever_flash = 1.0
		_banner(Lang.L("배달 피버!"), Lang.L("고구마만 와요 · ×2"))
		_point_gain(1)
		_note_gain(1)
		snd.play("crit")


func _miss(at: Vector2, why: String, soft: bool = false) -> void :
	wrong += 1
	if guard_left > 0:
		guard_left -= 1
		_pop(at + Vector2(0, -60), Lang.L("버팀!"), GOOD, 34)
	else:
		combo = 0
		fever_fill = 0
	shake = maxf(shake, 0.25)
	_pop(at + Vector2(0, -60), why, BAD, 36)
	snd.play("hurt")
	if soft: return
	miss_grace = MISS_GRACE
	flash = 1.0
	if _endless():
		lives = maxi(0, lives - 1)
		life_pop = 1.0
		_bit(Vector2(W * 0.5 + 124, 96), Vector2(0, 36), 0.9, BAD, 34, "text", Lang.L("목숨 -1"))
		return
	seg_left = maxf(0.0, seg_left - MISS_TIME)
	_bit(Vector2(W * 0.5 + 124, 96), Vector2(0, 36), 0.9, BAD, 34, "text", Lang.L("-%d초") % int(MISS_TIME))


func _land(f: Dictionary) -> void :
	if f.dir < 0:
		if f.ok:
			boss_hop = 0.4
			boss_squash = 0.35
			_add_companion(f.pic)
		else:

			boss_no = 1.0
			flying.append({"pic": f.pic, "kind": f.kind, "from": _boss_mouth(), "to": _boss_mouth() + Vector2(rng.randf_range(60, 160), 700), "t": 0.0, "dur": 0.6, "dir": 9, "ok": true, "spin": 9.0})
	elif f.dir == 1:
		tub_pop = 1.0
		if f.ok:
			var n = int(f.get("count", 1))
			for m in n: tub.append(f.kind)
			for m in range(5):
				_bit(_tub_top(1) + Vector2(rng.randf_range(-40, 40), -6), Vector2(rng.randf_range(-120, 120), rng.randf_range(-220, -80)), 0.55, Color("d99a3a"), rng.randf_range(4, 7))
			if f.kind == "rainbow":
				_ring(_tub_top(1), Color("9b7bff"))
				_pop(Vector2(_tub_at().x, _tub_top(1).y - 86), (Lang.L("환생권 +1!") if _ticket_just_now() else (Lang.L("무지개 조각 %d/%d") % [pieces, _next_ticket_at()] if _next_ticket_at() > 0 else Lang.L("무지개 조각 %d") % pieces)), Color("8a63e8"), 28)
				snd.play("paid")
			_pop(Vector2(_tub_at().x, _tub_top(1).y - 48), Lang.L("쏙! ×%d") % n if n > 1 else Lang.L("쏙!"), GOLD.darkened(0.28), 34)
		else:

			flying.append({"pic": f.pic, "kind": f.kind, "from": _tub_at() + Vector2(0, -80), "to": _tub_at() + Vector2(rng.randf_range(-140, -60), 700), "t": 0.0, "dur": 0.6, "dir": 9, "ok": true, "spin": -9.0})
	elif f.dir == 7:

		boss_squash = 0.75
		boss_hop = 0.55
		boss_belly = minf(boss_belly + (float(feast_total) / maxf(1.0, float(feast_visual))) * 0.012, 1.0)
		var ci = int(f.get("comp_idx", -1))
		var hit_at = _boss_mouth()
		if ci >= 0 and ci < companions.size():
			companions[ci].hop = 1.0
			hit_at = _companion_pos(companions[ci]) + Vector2(0, -16)
		else:
			for c in companions: c.hop = maxf(c.hop, 0.75)
		for m in range(5):
			_bit(hit_at, Vector2(rng.randf_range(-180, 180), rng.randf_range(-300, -100)), 0.65, Color("c98a4b"), rng.randf_range(4, 7))
		if rng.randf() < 0.55:
			_bit(hit_at + Vector2(rng.randf_range(-36, 36), -36), Vector2(rng.randf_range(-40, 40), -180), 0.9, PINK, 12, "heart")
		if rng.randf() < 0.32:
			_pop(hit_at + Vector2(rng.randf_range(-24, 24), -60), Lang.L("냠냠!"), PINK.darkened(0.12), 40)
		snd.play("pick", rng.randf_range(1.05, 1.35), -5.0)
	elif f.dir == 8:

		var slot = int(f.get("slot", -1))
		var at = f.to
		for c in companions:
			if c.slot == slot:
				c.hop = 1.0
				at = _companion_pos(c)
				break
		for m in range(4):
			_bit(at + Vector2(0, -16), Vector2(rng.randf_range(-120, 120), rng.randf_range(-200, -80)), 0.5, Color("c98a4b"), rng.randf_range(3, 6))
		_pop(at + Vector2(0, -48), Lang.L("냠"), PINK.darkened(0.1), 28)
		snd.play("pick", 1.35, -7.0)



func _companion_pos(c: Dictionary) -> Vector2:
	var se = _swap_ease()
	var base_y = BOSS_FOOT.y + lerpf(0.0, -8.0, boss_near)
	var x0: float = COMP_X[c.slot]
	var x = x0 + (W - 2.0 * COMP_MID) * se
	var arc_y = - sin(se * PI) * COMP_SWAP_ARC[c.slot]
	var hop_y = - sin(c.hop * PI) * 24.0 - absf(sin(clock * 9.0 + c.slot * 0.8)) * 10.0 * _swap_wiggle()
	return Vector2(x, base_y + COMP_Y[c.slot] + arc_y + hop_y)

func _companion_max() -> int:
	return mini(COMP_BASE + (3 if "wide" in perks else 0) + seg_spots * 2, COMP_MAX)

func _add_companion(pic: String) -> void :
	var cap = _companion_max()
	if companions.size() >= cap:
		var side = -1.0 if _boss_foot().x < W * 0.5 else 1.0
		_leave_companion(pic, _boss_foot() + Vector2(side * 36.0, -150.0))
		return
	var used: Array = []
	for c in companions: used.append(c.slot)
	var slot = 0
	for s in cap:
		if not s in used:
			slot = s
			break
	var c: = {"slot": slot, "pic": pic, "hop": 1.0, "nibble_t": 0.0}
	companions.append(c)
	_bit(_companion_pos(c) + Vector2(0, -40), Vector2(0, -120), 0.7, PINK, 10, "heart")

func _leave_companion(pic: String, at: Vector2) -> void :
	var side = -1.0 if _boss_foot().x < W * 0.5 else 1.0
	leavers.append({"pic": pic, "at": at, "t": 0.0, "side": side})

func _companions_step(delta: float) -> void :
	var every = 1.5 if want_eat else NIBBLE_EVERY
	var chance = 1.0 if want_eat else NIBBLE_CHANCE
	for c in companions:
		c.hop = maxf(0.0, c.hop - delta * 3.2)
		if state == "play" and not "wide" in perks:
			c.nibble_t += delta
			if c.nibble_t >= every:
				c.nibble_t -= every
				if tub.size() > 0 and rng.randf() < chance:
					var kind: String = tub.pop_back()
					eaten += 1
					tub_pop = 0.6
					var from = _tub_top()
					var to = _companion_pos(c) + Vector2(0, -14)
					flying.append({"pic": kind, "kind": kind, "from": from, "to": to, "t": 0.0, "dur": 0.36, "dir": 8, "ok": true, "spin": rng.randf_range(-6, 6), "tall": 62.0, "slot": c.slot})
	for n in range(leavers.size() - 1, -1, -1):
		leavers[n].t += delta
		if leavers[n].t >= LEAVE_TIME: leavers.remove_at(n)



func _bit(at: Vector2, v: Vector2, life: float, color: Color, r: float, kind: String = "dot", text: String = "") -> void :
	bits.append({"at": at, "v": v, "life": life, "max": life, "color": color, "r": r, "kind": kind, "text": text})

func _pop(at: Vector2, text: String, color: Color, size: float) -> void :
	_bit(at, Vector2(0, -90), 0.9, color, size, "text", text)

func _ring(at: Vector2, color: Color) -> void :
	_bit(at, Vector2.ZERO, 0.6, color, 30, "ring")

func _banner(text: String, sub: String, long: float = 1.8) -> void :
	banner = text
	banner_sub = sub
	banner_t = long
	banner_icon = ""

func _boss_scale() -> float:
	return lerpf(1.0, force_near_k if force_near_k > 0.0 else 1.1, boss_near) * (1.0 + boss_belly * 0.2)


func _boss_foot() -> Vector2:
	var f = BOSS_FOOT + Vector2(0, lerpf(0, -8, boss_near))
	var wide = BOSS_TALL * _boss_scale() * 371.0 / 384.0
	f.x = minf(f.x, LANE_X - LANE_W * 0.5 - wide * 0.44)
	f.x = maxf(f.x, wide * 0.5 + 4.0)
	f.x = lerpf(f.x, W - f.x, _swap_ease())
	return f


func _tub_at() -> Vector2:
	return Vector2(lerpf(FARM_AT.x, W - FARM_AT.x, _swap_ease()), FARM_AT.y)


func _tub_top(back: int = 0) -> Vector2:
	var s: Array = tub_slots[clampi(_tub_vis(tub.size()) - back, 0, tub_slots.size() - 1)]
	return _tub_at() + Vector2(s[0], s[1])


func _tub_vis(n: int) -> int:
	return mini(n if n <= 12 else 12 + (n - 11) / 2, tub_slots.size())



func _make_tub_slots() -> void :
	var r: = RandomNumberGenerator.new()
	r.seed = 20261204
	var rows: = [5, 6, 5, 4, 3, 2, 1]
	var filled: Array = []
	for n in rows: filled.append([])
	for i in rows.size():
		for j in rows[i]: filled[i].append(false)
	var total: = 0
	for n in rows: total += n
	for n in mini(total, TUB_DRAW_MAX):
		var pick: = Vector2i(-1, -1)
		var best: = 1000000000.0
		for i in rows.size():
			for j in rows[i]:
				if filled[i][j]: continue
				var ok: = true
				if i == 1:
					var under: = 0
					for f in filled[0]: under += 1 if f else 0
					ok = under >= 3
				elif i >= 2:
					ok = filled[i - 1][j] and filled[i - 1][j + 1]
				if not ok: continue
				var score = i * TUB_ROW_BIAS + absf(j - (rows[i] - 1) * 0.5) * 0.35 + r.randf_range(0.0, 1.6)
				if score < best:
					best = score
					pick = Vector2i(i, j)
		filled[pick.x][pick.y] = true
		var x = (pick.y - (rows[pick.x] - 1) * 0.5) * TUB_GAP_X + r.randf_range(-4.0, 4.0)
		var y = TUB_RIM_Y + 8.0 - pick.x * TUB_GAP_Y + r.randf_range(-3.0, 3.0)
		var rot = r.randf_range(0.3, 1.25) * (1.0 if r.randf() < 0.5 else -1.0)
		tub_slots.append([x, y, rot, r.randf_range(0.94, 1.06)])


func _make_frame() -> void :
	var img: Image = pics.panel.get_image()
	if img.is_compressed(): img.decompress()
	img.clear_mipmaps()
	img.convert(Image.FORMAT_RGBA8)
	for y in range(img.get_height()):
		for x in range(img.get_width()):
			var c = img.get_pixel(x, y)
			if c.a > 0.5 and c.r8 >= 205 and c.g8 >= 185 and c.b >= c.r * 0.66: img.set_pixel(x, y, c.lerp(Color.WHITE, 0.5))
	var wood: = StyleBoxTexture.new()
	wood.texture = ImageTexture.create_from_image(img)
	wood.set_texture_margin_all(24.0)
	boxes["popup"] = wood

func _swap_ease() -> float:
	return swap_k * swap_k * (3.0 - 2.0 * swap_k)

func _swap_moving() -> bool:
	return swap_k > 0.0 and swap_k < 1.0

func _fly_to(f: Dictionary) -> Vector2:
	if f.dir == 1:
		return _tub_top()
	if f.dir < 0:
		return _boss_mouth()
	if f.dir == 8:
		var slot = int(f.get("slot", -1))
		for c in companions:
			if c.slot == slot:
				return _companion_pos(c) + Vector2(0, -14)
	if f.dir == 7:
		var ci = int(f.get("comp_idx", -1))
		if ci >= 0 and ci < companions.size():
			return _companion_pos(companions[ci]) + Vector2(0, -14)
		return _boss_mouth() + f.get("off", Vector2.ZERO)
	return f.to


func _swap_wiggle() -> float:
	return 1.0 if swap_warn > 0.0 else 0.0


func _side_to_dir(side: int) -> int:
	return - side if swap_k > 0.5 else side

func _boss_head() -> Vector2:
	return _boss_foot() + Vector2(0, - BOSS_TALL * _boss_scale() - 10)

func _boss_mouth() -> Vector2:
	return _boss_foot() + Vector2(6, - BOSS_TALL * _boss_scale() * 0.55)


func sky_goal() -> float:
	if force_sky >= 0.0: return force_sky
	if state == "intro": return 0.0
	var k = float(seg)
	if state == "play": k += clampf(seg_clock / _seg_time(seg), 0.0, 1.0)
	else: k += 1.0
	return clampf(k / float(SEG_TIME.size()), 0.0, 1.0) * (SKIES.size() - 1.0)



func _process(delta: float) -> void :
	if paused:

		_follow_host()
		back.queue_redraw()
		queue_redraw()
		return
	clock += delta
	if not state in ["intro", "done"]: run_time += delta
	if state != last_state:
		last_state = state
		state_t = 0.0
		pressing = false
		press_wait = false
		press_state = ""
		press_mode = -1
		_release_pads()
	state_t += delta
	banner_t = maxf(0.0, banner_t - delta)
	shake = maxf(0.0, shake - delta)
	flash = maxf(0.0, flash - delta * 3.0)
	boss_squash = maxf(0.0, boss_squash - delta * 4.0)
	boss_hop = maxf(0.0, boss_hop - delta * 3.0)
	boss_no = maxf(0.0, boss_no - delta * 2.2)
	tub_pop = maxf(0.0, tub_pop - delta * 4.0)
	helper_hop = maxf(0.0, helper_hop - delta * 4.0)
	combo_pop = maxf(0.0, combo_pop - delta * 5.0)
	fever_flash = maxf(0.0, fever_flash - delta / 0.7)
	note_pop = maxf(0.0, note_pop - delta * 4.0)
	life_pop = maxf(0.0, life_pop - delta * 3.0)
	score_pop = maxf(0.0, score_pop - delta * 5.0)
	if point_t > 0.0:
		point_t = maxf(0.0, point_t - delta)
		if point_t <= 0.0: point_shown = 0
	sky_now = move_toward(sky_now, sky_goal(), delta * 2.5) if shot_path == "" else sky_goal()
	if state != "play": swap_k = move_toward(swap_k, 0.0, delta / SWAP_MOVE)
	if shot_path != "" and force_comp > _companion_max() and not comp_shot_leave and clock >= maxf(0.0, shot_at - 0.22):
		comp_shot_leave = true
		_add_companion(lups[0])
	_companions_step(delta)
	boss_near = move_toward(boss_near, 1.0 if _is_big(seg) and state in ["play", "feast", "burp", "clear"] else 0.0, delta * 1.5)
	if state == "play":
		wx_fade = minf(1.0, wx_fade + delta / 0.6)
		_step(delta)
	elif state == "feast":
		_feast_step(delta)
	if state == "burp":
		burp_t += delta
		if burp_t > 1.6:
			if _endless(): _open_shop()
			else:
				state = "clear"
				snd.play("level")

	for n in range(flying.size() - 1, -1, -1):
		var f: Dictionary = flying[n]
		f.t += delta
		if f.t >= f.dur:
			flying.remove_at(n)
			if f.dir != 9 and f.dir != 0: _land(f)
	for n in range(bits.size() - 1, -1, -1):
		var b: Dictionary = bits[n]
		b.life -= delta
		if b.life <= 0.0:
			bits.remove_at(n)
			continue
		b.at += b.v * delta
		if b.kind in ["dot", "heart"]: b.v.y += 700.0 * delta if b.kind == "dot" else -20.0 * delta
	if bot: _bot(delta)
	if shot_path != "" and force_press != -99 and not force_press_done and clock >= maxf(0.0, shot_at - 0.045):
		force_press_done = true
		_press_pad(force_press, 1 if force_press_ok else -1, true)
	for k in pad_fx.keys():
		var f: Dictionary = pad_fx[k]
		f.t += delta
		if f.rel_t < 0.0:
			if not f.held and f.t >= PAD_IN + PAD_HOLD_MIN:
				f.rel_t = 0.0
		else:
			f.rel_t += delta
			if f.rel_t >= PAD_SPRING and f.t >= maxf(PAD_FLASH, PAD_SHAKE):
				pad_fx.erase(k)
	cam = Vector2.ZERO
	if shake > 0.0: cam = Vector2(rng.randf_range(-1, 1), rng.randf_range(-1, 1)) * 14.0 * shake
	if force_shake: cam = Vector2(-14.0, -14.0) * 0.9
	back.position = cam
	_follow_host()
	var wx_on = state == "play" and weather != ""
	var key = "%s|%d|%d|%d|%d" % [weather if wx_on else "", int(sky_now * 16.0), int(_wf() * 6.0) if wx_on else 0, int(side), int(below)]
	if key != back_key:
		back_key = key
		back.queue_redraw()
	queue_redraw()
	if shot_path != "" and clock >= shot_at and _shot_ready():
		_save_shot()

func _step(delta: float) -> void :
	var was = seg_clock
	seg_clock += delta
	miss_grace = maxf(0.0, miss_grace - delta)
	if _is_big(seg):
		for t in SWAP_AT:
			if was < t - SWAP_WARN and seg_clock >= t - SWAP_WARN:
				swap_warn = SWAP_WARN
				var to_swapped = swap_goal < 0.5
				_banner(Lang.L("곧 자리 바꿈!"), Lang.L("주간 루뺘와 통이 자리를 바꿔요") if to_swapped else Lang.L("주간 루뺘와 통이 제자리로 돌아가요"), SWAP_WARN)
				snd.play("wisp", 1.3)
			if was < t and seg_clock >= t:
				swap_warn = 0.0
				swap_goal = 0.0 if swap_goal > 0.5 else 1.0
				_banner(Lang.L("자리 바꿈!") if swap_goal > 0.5 else Lang.L("제자리!"), Lang.L("다시 바뀔 때까지 이대로예요"))
				shake = maxf(shake, 0.35)
				snd.play("wisp")
	swap_warn = maxf(0.0, swap_warn - delta)
	swap_k = move_toward(swap_k, swap_goal, delta / SWAP_MOVE)
	var lane_paused = swap_warn > 0.0 or _swap_moving()
	if not lane_paused and fever_left <= 0.0:
		seg_left -= delta
		seg_play += delta
	fever_left = maxf(0.0, fever_left - delta)
	if _endless() and lives <= 0:
		run_over = true
		_end_seg()
		return
	if seg_left <= 0.0 and not _endless():
		_end_seg()
		return
	if _endless() and seg_play >= _seg_time(seg):
		_end_seg()
		return
	if not lane_paused: _step_lane(delta)
	if "helper" in perks:
		helper_clock += delta
		if helper_clock >= HELPER_EVERY:
			helper_clock = 0.0
			helper_hop = 1.0
			var from = _helper_pos() + Vector2(0, -16)
			flying.append({"pic": "potato", "kind": "potato", "from": from, "to": _tub_top(), "t": 0.0, "dur": 0.28, "dir": 1, "ok": true, "count": helpers(), "spin": rng.randf_range(-5, 5), "tall": 72.0})
			snd.play("pick", 1.2, -5.0)


func _helper_pos() -> Vector2:
	var x0 = FARM_AT.x + 84.0
	var x = lerpf(x0, W - x0, _swap_ease())
	return Vector2(x, GY - 14.0 - sin(helper_hop * PI) * 32.0)

func _step_lane(delta: float) -> void :
	var v = speed()
	for it in items:
		it.y += v * delta
		if it.reveal > 0.0:
			it.reveal = maxf(0.0, it.reveal - delta)
		if it.mask and it.y > lerpf(LANE_TOP, LANE_END, MASK_REVEAL_Y):
			it.mask = false
			it.pic = "masked"
			it.reveal = MASK_REVEAL_TIME
			_bit(item_pos(it), Vector2.ZERO, 0.35, Color.WHITE, 26, "ring")
	for n in range(items.size() - 1, -1, -1):
		var it: Dictionary = items[n]
		if it.y >= LANE_END:
			items.remove_at(n)
			var at = item_pos(it)
			if "magnet" in perks and magnet_left > 0 and it.kind in ["lup", "rare", "masked"]:

				magnet_left -= 1
				right += 1
				_fly(it, at, _boss_mouth(), -1, true)
				continue
			flying.append({"pic": it.pic, "kind": it.kind, "from": at, "to": at + Vector2(rng.randf_range(-80, 80), 360), "t": 0.0, "dur": 0.5, "dir": 9, "ok": false, "spin": 6.0})
			if want(it) == 0: boss_no = 1.0
			_miss(at, Lang.L("썩었어요!") if it.kind == "rotten" else Lang.L("놓쳤어요!"), miss_grace > 0.0)
	since_spawn += delta
	var gap_t = maxf(_gap() / FEVER_RATE, FEVER_GAP) / v if fever_left > 0.0 else maxf(_gap() / v, 1.0 / RATE_MAX)
	if fever_left <= 0.0 and rest_count >= REST_EVERY: gap_t += REST_TIME
	if since_spawn >= gap_t:
		since_spawn = 0.0
		rest_count = 0 if rest_count >= REST_EVERY or fever_left > 0.0 else rest_count + 1
		_spawn()



func _input(event: InputEvent) -> void :

	if host != null:
		get_viewport().set_input_as_handled()
		host.wake_input(event)
	if paused:
		_pause_input(event)
		return
	if event is InputEventKey and event.pressed and not event.echo:
		if host != null and event.keycode == KEY_ESCAPE:
			go_back()
			return
		if state == "intro" and fixed_hot < 0:
			match event.keycode:
				KEY_LEFT, KEY_A:
					_set_hot(false)
					return
				KEY_RIGHT, KEY_D:
					_set_hot(true)
					return
		if state == "pick" and _pick_key(event.keycode): return
		if state == "clear":
			if state_t < 0.5: return
			match event.keycode:
				KEY_SPACE, KEY_ENTER, KEY_KP_ENTER, KEY_RIGHT, KEY_D: _clear_choose(true)
				KEY_ESCAPE, KEY_BACKSPACE, KEY_LEFT, KEY_A: _clear_choose(false)
			return
		match event.keycode:
			KEY_LEFT, KEY_A: _act(_side_to_dir(-1))
			KEY_RIGHT, KEY_D: _act(_side_to_dir(1))
			KEY_UP, KEY_W: _act(0)
			KEY_1: _pick_or(0)
			KEY_2: _pick_or(1)
			KEY_3: _pick_or(2)
			KEY_SPACE, KEY_ENTER, KEY_KP_ENTER: _tap(_go_rect().get_center() if state in ["intro", "done"] else Vector2(W * 0.5, 0))
			KEY_T:
				taste = (taste + 1) % TASTES.size()
				_banner(Lang.L("입맛을 바꿨어요"), Lang.L(TASTES[taste].line))
		return
	var down: = false
	var up: = false
	var pos: = Vector2.ZERO
	if event is InputEventScreenTouch:
		down = event.pressed
		up = not event.pressed
		pos = event.position
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.device != InputEvent.DEVICE_ID_EMULATION:
		down = event.pressed
		up = not event.pressed
		pos = event.position
	elif event is InputEventScreenDrag or (event is InputEventMouseMotion and event.device != InputEvent.DEVICE_ID_EMULATION):
		if pressing and not press_used and state == "play" and not _swap_moving():
			var d = get_global_transform_with_canvas().affine_inverse() * event.position - press_at
			if d.length() > 46.0:
				if absf(d.x) >= absf(d.y):
					press_used = true
					_act(_side_to_dir(-1 if d.x < 0 else 1), true)
				elif d.y < 0.0:
					press_used = true
					_act(0, true)
		return
	else:
		return
	pos = get_global_transform_with_canvas().affine_inverse() * pos
	if down and _pause_btn_on() and _pause_btn().grow(6.0).has_point(pos):
		_pause(true)
		return
	if down:
		pressing = true
		press_used = false
		press_wait = false
		press_state = state
		press_mode = -1
		press_at = pos
		if state != "play":
			if state == "intro" and fixed_hot < 0:
				if _mode_rect(false).grow(6.0).has_point(pos):
					press_mode = 0
					return
				if _mode_rect(true).grow(6.0).has_point(pos):
					press_mode = 1
					return
			for k in [-1, 0, 1]:
				if _pad_box(k).has_point(pos):
					press_used = true
					_pad_poke(k, true)
					return
			return
		if _swap_moving(): return


		var hit = _flick_hit(pos)
		var chip = _chip_rect()
		var i = current()
		if hit >= 0:
			press_used = true
			var res = send(0, false, hit)
			_press_pad(0, res, true)
		elif chip.grow(8).has_point(pos):
			press_used = true
			_act(0, true)
		elif pos.y < PAD_Y - 8.0 and absf(pos.x - LANE_X) <= ZONE_MID * 0.5:
			press_used = true
			_act(0, true)
		elif i >= 0 and not items[i].mask and want(items[i]) == 0:
			press_wait = true
		else:
			press_used = true
			_act(_side_to_dir(-1 if pos.x < W * 0.5 else 1), true)
	elif up:
		var was_pressing = pressing
		var started_mode = press_mode
		pressing = false
		press_mode = -1
		_release_pads()
		if state == "play":
			if was_pressing and press_wait and not press_used and not _swap_moving(): _act(_side_to_dir(-1 if press_at.x < W * 0.5 else 1))
		elif was_pressing and not press_used and press_state == state:
			if state == "intro" and started_mode >= 0:
				if state_t >= 0.5 and _mode_rect(started_mode == 1).grow(6.0).has_point(pos):
					_set_hot(started_mode == 1)
			else:
				_tap(pos)
		press_wait = false
		press_state = ""

func _act(dir: int, held: bool = false) -> void :
	var key = -1 if dir < 0 else dir
	if state == "play":
		if _swap_moving(): return
		var res = send(dir)
		if res == 0: _pad_poke(key, held)
		else: _press_pad(dir, res, held)
	else:
		_pad_poke(key, held)

func _pad_poke(key: int, held: bool = false) -> void :
	pad_fx[key] = {"t": 0.0, "held": held, "rel_t": -1.0, "ok": true}
	_pad_bits(key)
	snd.play("pick", 1.2, -12.0)

func _press_pad(dir: int, res: int, held: bool) -> void :
	var key = -1 if dir < 0 else dir
	pad_fx[key] = {"t": 0.0, "held": held, "rel_t": -1.0, "ok": res >= 0}
	if res > 0: _pad_bits(key)

func _release_pads() -> void :
	for k in pad_fx:
		pad_fx[k].held = false

func _pad_bits(dir: int) -> void :
	var r = _pad_box(dir)
	var lip = _pad_lip(dir)
	var n_bits = fx_rng.randi_range(6, 8)
	for n in n_bits:
		var side = lerpf(-0.46, 0.46, float(n) / float(n_bits - 1)) + fx_rng.randf_range(-0.05, 0.05)
		var px = r.get_center().x + side * r.size.x
		var py = r.position.y + 2.0 + absf(side) * 10.0
		var v = Vector2(side * fx_rng.randf_range(220.0, 380.0) + fx_rng.randf_range(-30.0, 30.0), fx_rng.randf_range(-380.0, -220.0))
		_bit(Vector2(px, py), v, fx_rng.randf_range(0.3, 0.4), lip if n % 2 == 0 else Color.WHITE, fx_rng.randf_range(4.0, 8.0))



func _pick_key(key: int) -> bool:
	var dx: = 0
	var dy: = 0
	match key:
		KEY_LEFT, KEY_A:
			dx = -1
			_pad_poke(_side_to_dir(-1))
		KEY_RIGHT, KEY_D:
			dx = 1
			_pad_poke(_side_to_dir(1))
		KEY_UP, KEY_W:
			dy = -1
			_pad_poke(0)
		KEY_DOWN, KEY_S: dy = 1
		KEY_H:
			if state_t < 0.5: return true
			help_on = not help_on
			snd.play("pick", 1.25, -10.0)
			return true
		KEY_SPACE, KEY_ENTER, KEY_KP_ENTER:
			if state_t < 0.5 or pick_row < 0: return true
			if pick_row == 0: _pick(pick_col)
			else: _buy(pick_col)
			return true
		_: return false
	if state_t < 0.5: return true
	if pick_row < 0:
		pick_row = 0
		pick_col = 0
	else:
		pick_row = clampi(pick_row + dy, 0, 1)
		pick_col += dx
	var n = offer.size() if pick_row == 0 else shop.size()
	pick_col = clampi(pick_col, 0, maxi(n - 1, 0))
	snd.play("pick", 1.3, -10.0)
	return true

func _pick_or(i: int) -> void :
	if state == "pick" and state_t > 0.5: _pick(i)


func _tap(pos: Vector2) -> void :
	if state_t < 0.5: return
	match state:
		"intro", "done":

			if host != null and _leave_rect().has_point(pos): _leave()
			elif state == "intro" and fixed_hot < 0 and _mode_rect(false).grow(6.0).has_point(pos): _set_hot(false)
			elif state == "intro" and fixed_hot < 0 and _mode_rect(true).grow(6.0).has_point(pos): _set_hot(true)
			elif state == "intro" or _go_rect().grow(12.0).has_point(pos): _start_run()
		"clear":
			if _clear_go_rect().has_point(pos): _clear_choose(true)
			elif _clear_end_rect().has_point(pos): _clear_choose(false)
		"pick":
			if _help_rect().grow(6.0).has_point(pos):
				help_on = not help_on
				snd.play("pick", 1.25, -10.0)
				return
			for i in shop.size():
				if _good_rect(i).has_point(pos): _buy(i)
			for i in offer.size():
				if _card_rect(i).has_point(pos): _pick(i)



func _bot(delta: float) -> void :
	if shot_path != "" and force_press != -99 and force_press_done: return
	bot_clock += delta
	if state == "pick":
		if bot_clock > 0.6 and not want_pick:
			bot_clock = 0.0
			_pick(rng.randi() % offer.size())
		return
	if state == "clear":
		if last_state == "clear" and state_t > 0.6 and not want_clear:
			bot_clock = 0.0
			_clear_choose(true)
		return
	if state != "play" or bot_clock < 0.16: return
	var i = current()
	if i < 0: return
	var it = items[i]
	if it.y < lerpf(LANE_TOP, LANE_END, 0.66): return
	bot_clock = 0.0
	var d = want(it)
	if it.mask: return
	if rng.randf() < 0.08: d = 1 if d != 1 else -1
	_act(d)

func _shot_ready() -> bool:
	if want_pick: return state == "pick" and state_t > 0.3
	if want_done: return state == "done" and state_t > 1.6
	if want_clear: return state == "clear" and state_t > 1.2
	if want_feast: return state == "feast" and feast_t >= 0.92
	if want_swap and args_swap_mid: return swap_k > 0.4 and swap_k < 0.6
	if want_swap: return swap_k >= 1.0 and swap_warn <= 0.0
	if want_warn: return swap_warn > 0.0 and swap_warn < SWAP_WARN * 0.6
	if want_point: return point_t > 0.35 and point_t < 1.25
	if force_press != -99:
		if not force_press_done: return false
		var fx: Dictionary = pad_fx.get(force_press, {})
		return float(fx.get("t", 0.0)) >= 0.035
	return true

func _save_shot() -> void :
	var path = shot_path
	shot_path = ""
	await RenderingServer.frame_post_draw
	get_viewport().get_texture().get_image().save_png(path)
	get_tree().quit()



func _draw() -> void :

	draw_set_transform(cam)
	if fever_left > 0.0 and state == "play":

		var p = 0.5 + 0.5 * sin(clock * 10.0)
		_grad(Rect2( - _padx(), - BACK_PAD, W + _padx() * 2.0, GY * 0.6 + BACK_PAD), Color("ffd36b", 0.4 + 0.15 * p), Color("ffd36b", 0.0))
	_draw_wind_back()
	_draw_lane_dash()
	_draw_fireflies()
	_draw_rain_back()
	_draw_boss()
	_draw_companions()
	_draw_tub(_tub_at() + Vector2(sin(clock * 30.0) * 5.0 * _swap_wiggle(), 0), tub.size(), tub_pop, 1.0)
	_draw_items()
	for f in flying:
		var k = f.t / f.dur
		var tall = f.get("tall", ITEM_H)
		var col = ROT if f.kind == "rotten" else Color.WHITE
		if f.dir == 0:

			var e = 1.0 - (1.0 - k) * (1.0 - k)
			var fp = f.from.lerp(f.to, e)
			var ft = tall * lerpf(1.0, 0.5, k)
			var fa = 1.0 - k * k
			_pic(f.pic, fp, ft, f.spin * k, 1.0, Color(col, fa))
			continue
		var to = _fly_to(f)
		var arc = 160.0 if f.dir != 9 else 60.0
		if f.dir != 9:
			for g in [0.22, 0.11]:
				var kk = maxf(0.0, k - g)
				_pic(f.pic, f.from.lerp(to, kk) + Vector2(0, - sin(kk * PI) * arc), tall * lerpf(1.0, 0.8, kk), f.spin * kk * 0.3, 1.0, Color(col, 0.22))
		var p = f.from.lerp(to, k) + Vector2(0, - sin(k * PI) * arc)
		var ft = tall * lerpf(1.0, 0.8, k) if f.dir != 9 else tall
		_pic(f.pic, p, ft, f.spin * k * 0.3, 1.0, col)
	_draw_bits()
	_draw_weather_front()
	_draw_fog_rotten()
	var shook = cam
	cam = Vector2.ZERO
	draw_set_transform(cam)

	if side > 0.0:
		draw_rect(Rect2( - side, - BACK_PAD, side, H + below + 400.0), SIDE_SHADE)
		draw_rect(Rect2(W, - BACK_PAD, side, H + below + 400.0), SIDE_SHADE)
	if flash > 0.0: draw_rect(_full(), Color(BAD, 0.16 * flash))
	if state == "play" and (fever_left > 0.0 or fever_flash > 0.0): _draw_fever_edge()
	_draw_pads()
	if not bare_text: _draw_hud()
	if state == "play": _draw_peek()
	if state == "play" and not bare_text: _draw_combo()
	if banner_t > 0.0 and state == "play" and not bare_text: _draw_banner()
	match state:
		"intro": _draw_intro()
		"pick": _draw_pick()
		"clear": _draw_clear()
		"done": _draw_done()
	if banner_t > 0.0 and state == "pick": _draw_banner()
	if _pause_btn_on():
		var pb = _pause_btn()
		_nine("btnw", pb, 18)
		_text(Lang.L("멈춤"), pb.get_center() + Vector2(0, 12), 34, INK)
	if paused: _draw_pause()
	cam = shook


func _draw_pause() -> void :
	var p = _pause_rect()
	_panel(p)
	_text(Lang.L("멈춤"), Vector2(W * 0.5, p.position.y + 104.0), 56, INK)
	var reach_s = Lang.L("무한 %d구간") % _endless_n(seg) if _endless() else Lang.L("%d구간") % (seg + 1)
	_text(Lang.L("지금 점수 %s점 · %s") % [_comma(score), reach_s], Vector2(W * 0.5, p.position.y + 160.0), 28, Color(INK, 0.8))
	for b in _pause_buttons():
		_nine("btnp" if b[0] == "go" else "btnw", b[1], 16 if b[0] == "go" else 18)
		_text(b[2], b[1].get_center() + Vector2(0, 13), 38, INK)


func _draw_backdrop() -> void :
	cv = back
	_draw_back()
	cv = self


func _padx() -> float:
	return BACK_PAD + side


func _full() -> Rect2:
	return Rect2( - side, 0, W + side * 2.0, H + below + 400.0)


func _side_offs() -> Array:
	var out = [0.0]
	for k in range(1, ceili(side / W) + 1):
		out.append( - W * k)
		out.append(W * k)
	return out

func _wf() -> float:
	return smoothstep(0.0, 1.0, wx_fade)


func _sky() -> Array:
	var at = clampf(sky_now, 0.0, SKIES.size() - 1.0)
	var i = int(floor(at))
	var j = mini(i + 1, SKIES.size() - 1)
	var k = at - i
	var top: Color = SKIES[i][0].lerp(SKIES[j][0], k)
	var low: Color = SKIES[i][1].lerp(SKIES[j][1], k)
	var warm = lerpf(MOODS[i][0], MOODS[j][0], k)
	var dark = lerpf(MOODS[i][1], MOODS[j][1], k)
	var wf = _wf()
	if weather == "rain" and state == "play":
		var r = (1.0 - dark * 0.6) * wf
		top = top.lerp(Color("93a6ba"), 0.55 * r)
		low = low.lerp(Color("d3dbe0"), 0.5 * r)
	elif weather == "dusk" and state == "play":
		var f = (1.0 - dark * 0.5) * wf
		var mist = Color("e8eef0").lerp(Color("8f94b8"), dark)
		top = top.lerp(mist, 0.34 * f)
		low = low.lerp(mist, 0.42 * f)
	elif weather == "wind" and state == "play":
		low = low.lerp(Color("f6fbe9"), 0.15 * wf)
	return [top, low, warm, dark, clampf((at - 2.5) / 1.5, 0.0, 1.0)]

func _grad(r: Rect2, top: Color, low: Color) -> void :
	cv.draw_polygon(PackedVector2Array([r.position, Vector2(r.end.x, r.position.y), r.end, Vector2(r.position.x, r.end.y)]), PackedColorArray([top, top, low, low]))

func _tex(id: String, r: Rect2, col: Color = Color.WHITE) -> void :
	cv.draw_texture_rect(pics[id], r, false, col)

static func _hash(x: float) -> float:
	return fposmod(sin(x * 12.9898) * 43758.5453, 1.0)

func _cloud_style(warm: float, dark: float, is_rain: bool, is_fog: bool) -> Array:
	var wf = _wf()
	var body = Color.WHITE.lerp(Color(1.0, 0.94, 0.88), warm).lerp(Color(0.72, 0.76, 0.92), dark)
	var shade = Color(0.8, 0.85, 0.93).lerp(Color(0.98, 0.68, 0.52), warm).lerp(Color(0.32, 0.36, 0.56), dark)
	if is_rain:
		body = body.lerp(Color("aeb8c4"), 0.6 * wf)
		shade = shade.lerp(Color("6f7b8c"), 0.5 * wf)
	var fade = lerpf(1.0, 0.4, dark)
	return [body, shade, fade * (lerpf(1.0, 0.55, wf) if is_fog else 1.0), 0.75 * fade * (lerpf(1.0, 0.3, wf) if is_fog else 1.0)]



func _draw_back() -> void :
	var s = _sky()
	var top: Color = s[0]
	var low: Color = s[1]
	var warm: float = s[2]
	var dark: float = s[3]
	var night: float = s[4]
	var is_rain = weather == "rain" and state == "play"
	var is_fog = weather == "dusk" and state == "play"
	var is_wind = weather == "wind" and state == "play"
	var wf = _wf()
	var mist = Color("e8eef0").lerp(Color("8f94b8"), dark)
	var mid = top.lerp(low, 0.62)
	var mid_y = GY * 0.55

	var px = _padx()
	_grad(Rect2( - px, - BACK_PAD, W + px * 2.0, mid_y + BACK_PAD), top, mid)
	_grad(Rect2( - px, mid_y, W + px * 2.0, GY - mid_y), mid, low)
	cv.draw_rect(Rect2( - px, GY, W + px * 2.0, 40), low)
	if dark < 0.99:
		var ga = 0.5 * (1.0 - dark) * (lerpf(1.0, 0.3, wf) if is_rain else (lerpf(1.0, 0.6, wf) if is_fog else 1.0))
		_tex("glow", Rect2(Vector2(W - 60, 40) - Vector2(460, 460), Vector2(920, 920)), Color(1.0, 0.98, 0.88).lerp(Color(1.0, 0.8, 0.6), warm) * Color(1, 1, 1, ga))
	if night > 0.0:
		for i in range(56):
			var at = Vector2(fposmod(i * 197.3 + 31.0, W), fposmod(i * 131.7 + 57.0, GY * 0.78))
			var a = (0.5 + 0.5 * _hash(i * 3.1)) * night
			if i % 9 == 4:
				var half = 9.0 + fposmod(i * 3.7, 5.0)
				_tex("twinkle", Rect2(at - Vector2(half, half), Vector2(half, half) * 2.0), Color(1.0, 0.97, 0.88, a))
			else:
				cv.draw_circle(at, 1.1 + fposmod(i * 1.37, 1.5), Color(1.0, 0.97, 0.9, a * 0.85))
		var moon = Vector2(118, 330)
		_tex("glow", Rect2(moon - Vector2(150, 150), Vector2(300, 300)), Color(1.0, 0.95, 0.8, 0.3 * night))
		_tex("moon", Rect2(moon - Vector2(58, 58), Vector2(116, 116)), Color(1.0, 0.96, 0.84, 0.95 * night))

	if not is_wind or wf < 1.0:
		var wa = 1.0 - wf if is_wind else 1.0
		var cs = _cloud_style(warm, dark, is_rain, is_fog)
		for off in _side_offs():
			for c in SKY_CLOUDS:
				var tex: Texture2D = pics["cloud%d" % c[3]]
				var r = Rect2(c[0] + off, c[1] - tex.get_height() * c[2] * 0.824, tex.get_width() * c[2], tex.get_height() * c[2])
				_tex("cloud%d" % c[3], r, Color(cs[0], c[4] * cs[2] * wa))
				_tex("shade%d" % c[3], r, Color(cs[1], c[4] * cs[3] * wa))
	if is_rain:

		var rc0 = Color("7f8ea0", 0.0)
		var rc1 = Color("7f8ea0", 0.12 * wf)
		var cy0 = 180.0
		var cy2 = GY - 40.0
		var cy1 = (cy0 + cy2) * 0.5
		for cur in [[60.0, 110.0], [440.0, 100.0], [600.0, 130.0]]:
			var sx: float = cur[0]
			var sw: float = cur[1]
			var sm: float = sw * 0.5
			var mc = Vector2(sx + 20.0 + sm, cy1)
			var cc = PackedColorArray([rc1, rc0, rc0, rc0])
			cv.draw_polygon(PackedVector2Array([mc, Vector2(sx + 20.0, cy1), Vector2(sx + 40.0, cy0), Vector2(sx + 40.0 + sm, cy0)]), cc)
			cv.draw_polygon(PackedVector2Array([mc, Vector2(sx + 40.0 + sm, cy0), Vector2(sx + 40.0 + sw, cy0), Vector2(sx + 20.0 + sw, cy1)]), cc)
			cv.draw_polygon(PackedVector2Array([mc, Vector2(sx + 20.0 + sw, cy1), Vector2(sx + sw, cy2), Vector2(sx + sm, cy2)]), cc)
			cv.draw_polygon(PackedVector2Array([mc, Vector2(sx + sm, cy2), Vector2(sx, cy2), Vector2(sx + 20.0, cy1)]), cc)

		var rb = Color("8d99aa").lerp(Color("4a5373"), dark)
		var rs = Color("5d6878")
		for c in [[-120.0, 186.0, 1.12, 0], [30.0, 162.0, 0.96, 1], [175.0, 204.0, 1.18, 2], [320.0, 170.0, 1.02, 0], [460.0, 198.0, 1.15, 1], [600.0, 176.0, 1.05, 2]]:
			var tex: Texture2D = pics["cloud%d" % c[3]]
			var r = Rect2(c[0], c[1] - tex.get_height() * c[2] * 0.824, tex.get_width() * c[2], tex.get_height() * c[2])
			_tex("cloud%d" % c[3], r, Color(rb, 0.9 * wf))
			_tex("shade%d" % c[3], r, Color(rs, 0.7 * wf))
	var hill = low.lerp(top, 0.3).lerp(Color("88a894"), 0.36 * (1.0 - dark)).lerp(low.darkened(0.15), dark * 0.5)
	if is_fog: hill = hill.lerp(mist, 0.55 * wf)
	for k in range( - ceili((side + 150.0) / 1024.0), ceili((side + 150.0) / 1024.0) + 1): _tex("hill", Rect2(-150 + k * 1024.0, GY - 150, 1024, 180), hill)
	var haze = low.lerp(Color.WHITE, 0.35 * (1.0 - dark)).lerp(low.lightened(0.12), dark)
	var haze_a = lerpf(0.6, 0.2, dark)
	var haze_top = GY - 280.0
	if is_fog:
		haze = haze.lerp(mist, wf)
		haze_a = lerpf(haze_a, lerpf(0.85, 0.45, dark), wf)
		haze_top = lerpf(haze_top, GY - 420.0, wf)
	cv.draw_polygon(PackedVector2Array([Vector2( - px, haze_top), Vector2(W + px, haze_top), Vector2(W + px, GY + 40), Vector2( - px, GY + 40)]), 
		PackedColorArray([Color(haze, 0.0), Color(haze, 0.0), Color(haze, haze_a), Color(haze, haze_a)]))
	for gx in range( - ceili(side / 256.0), 3 + ceili(side / 256.0)):
		for gy in 5: _tex("grain", Rect2(gx * 256.0 - 24.0, gy * 256.0 - 24.0, 256, 256), Color(1, 1, 1, 0.045))

	var beam = Color(1, 1, 1, 0.1 + 0.1 * dark)
	var none = Color(1, 1, 1, 0.0)
	var x0 = LANE_X - LANE_W * 0.5
	var x1 = LANE_X + LANE_W * 0.5
	cv.draw_polygon(PackedVector2Array([Vector2(x0 - 30, - BACK_PAD), Vector2(LANE_X, - BACK_PAD), Vector2(LANE_X, GY), Vector2(x0 - 30, GY)]), PackedColorArray([none, beam, beam, none]))
	cv.draw_polygon(PackedVector2Array([Vector2(LANE_X, - BACK_PAD), Vector2(x1 + 30, - BACK_PAD), Vector2(x1 + 30, GY), Vector2(LANE_X, GY)]), PackedColorArray([beam, none, none, beam]))

	var tint = Color.WHITE.lerp(Color(1.12, 0.86, 0.7), warm * 0.7).lerp(Color(0.42, 0.47, 0.68), dark * 0.85)
	if is_rain: tint = tint.lerp(tint * Color(0.84, 0.88, 0.95), wf)
	elif is_fog: tint = tint.lerp(tint * Color(0.94, 0.96, 0.98), wf)
	var sn = ceili(side / 512.0)
	for row in range(ceili((H + below + BACK_PAD - GY - 30.0) / 512.0)):
		for n in range( - sn, 2 + sn): _tex("soil", Rect2(n * 512.0 - 100.0, GY + 30 + row * 512.0, 512, 512), tint)
	for n in range( - sn, 3 + sn): _tex("grass", Rect2(n * 512.0 - 332.0, GY - 22, 512, 110), tint)
	if not is_wind or wf < 1.0:
		var wa = 1.0 - wf if is_wind else 1.0
		var clump: Texture2D = pics.clump
		var ctint = Color(tint, tint.a * wa)
		for off in _side_offs():
			for c in FIELD_CLUMPS:
				_tex("clump", Rect2(c[0] + off, GY + c[2] - clump.get_height() * c[1] * 0.85, clump.get_width() * c[1], clump.get_height() * c[1]), ctint)

	var pts = PackedVector2Array()
	for i in 28: pts.append(Vector2(LANE_X, GY + 6) + Vector2(cos(TAU * i / 28.0) * 86.0, sin(TAU * i / 28.0) * 15.0))
	cv.draw_colored_polygon(pts, Color(SOIL_HOLE, 0.3))
	if is_rain:

		var water = Color(top.lightened(0.25), 0.8 * wf)
		for pd in RAIN_PUDDLES:
			var pc = Vector2(pd.x, pd.y)
			var pr = Vector2(pd.z, pd.z * 0.17)
			_ellipse(pc, pr, Color("5c4a3e", 0.25 * wf))
			_ellipse(pc, pr * 0.85, water)
			_ellipse(pc + Vector2( - pr.x * 0.25, - pr.y * 0.25), Vector2(pr.x * 0.4, pr.y * 0.22), Color(1, 1, 1, 0.35 * wf))


func _draw_lane_dash() -> void :
	var v = speed() if state == "play" else 120.0
	var step = 60.0
	var shift = fmod(clock * v, step)
	var y = LANE_TOP - 30.0 + shift - step
	while y < LANE_END + 20.0:
		if y > LANE_TOP - 20.0: _round(Rect2(LANE_X - 3, y, 6, 24), Color(1, 1, 1, 0.5), 3)
		y += step


func _draw_fireflies() -> void :
	var night = clampf((sky_now - 2.5) / 1.5, 0.0, 1.0)
	if night <= 0.0: return
	for n in 10:
		var side = -1.0 if n % 2 == 0 else 1.0
		var p = Vector2(LANE_X + side * (150.0 + _hash(n * 2.3) * 190.0) + sin(clock * 0.7 + n) * 22.0, 520.0 + _hash(n * 5.9) * 440.0 + cos(clock * 0.9 + n * 1.7) * 18.0)
		var a = night * (0.35 + 0.65 * absf(sin(clock * 1.3 + n * 2.1)))
		draw_circle(p, 9, Color(1.0, 0.93, 0.6, 0.16 * a))
		draw_circle(p, 3, Color(1.0, 0.95, 0.7, 0.9 * a))


func _draw_companions() -> void :
	var upper_list: Array = []
	var lower_list: Array = []
	for c in companions:
		if c.slot < COMP_BASE: lower_list.append(c)
		else: upper_list.append(c)
	upper_list.sort_custom( func(a, b): return a.slot < b.slot)
	for c in upper_list:
		var p = _companion_pos(c)
		var bob = sin(clock * 3.2 + c.slot * 1.4) * 2.5
		_ellipse(Vector2(p.x, p.y + COMP_TALL * 0.38), Vector2(16, 4.5), Color(INK, 0.12))
		_pic(c.pic, p + Vector2(0, bob), COMP_TALL, sin(clock * 2.8 + c.slot) * 0.04, 1.0)
	lower_list.sort_custom( func(a, b): return a.slot < b.slot)
	for c in lower_list:
		var p = _companion_pos(c)
		var bob = sin(clock * 3.2 + c.slot * 1.4) * 2.5
		_ellipse(Vector2(p.x, p.y + COMP_TALL * 0.42), Vector2(22, 6), Color(INK, 0.14))
		_pic(c.pic, p + Vector2(0, bob), COMP_TALL, sin(clock * 2.8 + c.slot) * 0.04, 1.0)
	for e in leavers:
		var k = e.t / LEAVE_TIME
		_pic(e.pic, e.at + Vector2(e.side * k * 120.0, - sin(k * PI) * 92.0 + k * 18.0), COMP_TALL * (1.0 - 0.12 * k), e.side * k * 0.55, 1.0, Color(1, 1, 1, 1.0 - k * k))



func _draw_tub(at: Vector2, count: int, pop: float, sc: float = 1.0) -> void :
	var sx = (1.0 + pop * 0.07) * sc
	var sy = (1.0 - pop * 0.06) * sc
	var rx_top = TUB_RX * sx
	var rx_bot = TUB_RX_BOT * sx
	var rim_y = TUB_RIM_Y * sy
	var bot_y = 8.0 * sy
	var rim_ry = 21.0 * sy
	var bot_ry = 15.0 * sy
	var edge_w = maxf(2.2, 5.0 * sc)
	var wood = Color("d59a5b")
	var wood_hi = Color("ecbb7c")
	var wood_lo = Color("b9793f")
	var wood_ink = Color("8a5429")

	_ellipse(at + Vector2(0, bot_y + 5.0 * sc), Vector2(rx_bot * 1.12, bot_ry * 0.9), Color(INK, 0.14))

	for side in [-1.0, 1.0]:
		var hc = at + Vector2(side * (rx_top - 3.0 * sc), rim_y + 34.0 * sy)
		_ellipse(hc, Vector2(17.0, 20.0) * sc, INK)
		_ellipse(hc, Vector2(17.0, 20.0) * sc - Vector2(edge_w, edge_w), wood_lo)


	var ring_c = at + Vector2(0, rim_y - 2.0 * sy)
	var ring_r = Vector2(rx_top + 5.0 * sx, rim_ry)
	_ellipse(ring_c, ring_r + Vector2(edge_w, edge_w) * 0.4, INK)
	_ellipse(ring_c, ring_r - Vector2(edge_w, edge_w) * 0.4, Color("f3cc93"))
	_ellipse(ring_c + Vector2(0, 1.0 * sy), ring_r - Vector2(11.0 * sx, 6.0 * sy), INK)
	_ellipse(ring_c + Vector2(0, 1.0 * sy), ring_r - Vector2(11.0 * sx, 6.0 * sy) - Vector2(edge_w, edge_w) * 0.7, Color("7a4c28"))

	var vis = _tub_vis(count)
	for idx in vis:
		var s: Array = tub_slots[idx]
		var p = at + Vector2(s[0] * sx, s[1] * sy)
		var tall = TUB_POTATO * s[3] * sc
		var last = idx >= vis - 1
		if last:
			p.y -= pop * pop * 26.0 * sc
			tall *= 1.0 + pop * 0.14
		else:
			p.y += sin(idx * 1.7) * pop * 2.0 * sc
		var from_i = idx * count / vis
		var kind: String = tub[from_i] if from_i < tub.size() else "potato"
		_pic(kind, p + Vector2(1.5, 4.0) * sc, tall, s[2], 1.0, Color(0.25, 0.17, 0.13, 0.2))
		_pic(kind, p, tall, s[2], 1.0)

	var body = PackedVector2Array()
	for i in 15:
		var a = lerpf(0.0, PI, float(i) / 14.0)
		body.append(at + Vector2(cos(a) * rx_top, rim_y + sin(a) * rim_ry))
	for i in 7:
		var t = float(i + 1) / 8.0
		body.append(at + Vector2( - (lerpf(rx_top, rx_bot, t) + sin(t * PI) * 5.0 * sx), lerpf(rim_y, bot_y, t)))
	for i in 15:
		var a = lerpf(PI, 0.0, float(i) / 14.0)
		body.append(at + Vector2(cos(a) * rx_bot, bot_y + sin(a) * bot_ry))
	for i in 7:
		var t = 1.0 - float(i + 1) / 8.0
		body.append(at + Vector2(lerpf(rx_top, rx_bot, t) + sin(t * PI) * 5.0 * sx, lerpf(rim_y, bot_y, t)))
	draw_colored_polygon(body, wood)

	for face in [[0.6, 0.9, wood_hi, 0.7], [0.08, 0.34, wood_lo, 0.6]]:
		var fp = PackedVector2Array()
		for i in 6:
			var a = lerpf(PI * face[0], PI * face[1], float(i) / 5.0)
			fp.append(at + Vector2(cos(a) * rx_top, rim_y + sin(a) * rim_ry))
		for i in 6:
			var a = lerpf(PI * face[1], PI * face[0], float(i) / 5.0)
			fp.append(at + Vector2(cos(a) * rx_bot, bot_y + sin(a) * bot_ry))
		draw_colored_polygon(fp, Color(face[2], face[3]))

	for s in [-0.36, 0.42]:
		var a = acos(s)
		draw_line(at + Vector2(s * rx_top, rim_y + sin(a) * rim_ry + 16.0 * sy), at + Vector2(s * rx_bot, bot_y + sin(a) * bot_ry - 4.0 * sy), Color(wood_ink, 0.55), maxf(1.5, 3.0 * sc))

	_tub_band(at, lerpf(rim_y, bot_y, 0.76), lerpf(rx_top, rx_bot, 0.76) + 5.0 * sx, lerpf(rim_ry, bot_ry, 0.76), 14.0 * sy, wood_lo, wood, edge_w * 0.7)

	var out = body.duplicate()
	out.append(body[0])
	draw_polyline(out, INK, edge_w, true)

	_tub_band(at, rim_y + 7.0 * sy, rx_top + 5.0 * sx, rim_ry, 18.0 * sy, wood_hi, Color("f8d9a4"), edge_w * 0.8)

	var tag = at + Vector2(0, lerpf(rim_y, bot_y, 0.4) + 19.0 * sy)
	draw_set_transform(tag + cam, -0.07, Vector2(sx, sy))
	_round(Rect2(-31, -29, 62, 58).grow(edge_w / sc * 0.7), INK, 16)
	_round(Rect2(-31, -29, 62, 58), PAPER, 13)
	draw_set_transform(cam)
	_pic("potato", tag, 42.0 * sc, -0.07 + 0.3, 1.0)


func _tub_band(at: Vector2, y: float, rx: float, ry: float, h: float, col: Color, shine: Color, line_w: float) -> void :
	var poly = PackedVector2Array()
	for i in 15:
		var a = lerpf(0.0, PI, float(i) / 14.0)
		poly.append(at + Vector2(cos(a) * rx, y - h * 0.5 + sin(a) * ry))
	for i in 5:
		var t = PI * float(i + 1) / 6.0
		poly.append(at + Vector2( - rx - sin(t) * h * 0.1, y - cos(t) * h * 0.5))
	for i in 15:
		var a = lerpf(PI, 0.0, float(i) / 14.0)
		poly.append(at + Vector2(cos(a) * rx, y + h * 0.5 + sin(a) * ry))
	for i in 5:
		var t = PI * float(i + 1) / 6.0
		poly.append(at + Vector2(rx + sin(t) * h * 0.1, y + cos(t) * h * 0.5))
	draw_colored_polygon(poly, col)
	var hi = PackedVector2Array()
	for i in 9:
		var a = lerpf(PI * 0.55, PI * 0.88, float(i) / 8.0)
		hi.append(at + Vector2(cos(a) * (rx - line_w), y - h * 0.12 + sin(a) * ry))
	draw_polyline(hi, shine, maxf(1.5, h * 0.22), true)
	var out = poly.duplicate()
	out.append(poly[0])
	draw_polyline(out, INK, line_w, true)

func _draw_boss() -> void :
	var tex: Texture2D = pics.boss
	var s = _boss_scale()
	var tall = BOSS_TALL * s
	var squash = boss_squash
	var sx = 1.0 + squash * 0.14
	var sy = 1.0 - squash * 0.12
	var breathe = 1.0 + sin(clock * 2.2) * 0.015
	if fever_left > 0.0 and state == "play":
		sy *= 1.0 + absf(sin(clock * 9.0)) * 0.06
	if state == "burp" and burp_t < 1.0:
		var k = sin(burp_t * 30.0) * (1.0 - burp_t)
		sx *= 1.0 + k * 0.12
		sy *= 1.0 - k * 0.12
	var hop = - sin(boss_hop * PI) * 34.0 - absf(sin(clock * 9.0)) * 14.0 * _swap_wiggle()
	var tilt = sin(boss_no * 26.0) * 0.16 * boss_no
	var foot = _boss_foot() + Vector2(0, hop)
	var wide = tall * tex.get_width() / tex.get_height()

	_ellipse(_boss_foot() + Vector2(0, - BOSS_TALL * s * 0.07), Vector2(wide * 0.3, 10), Color(INK, 0.12))
	draw_set_transform(foot + cam, tilt, Vector2(sx * breathe, sy * breathe))
	draw_texture_rect(tex, Rect2( - wide * 0.5, - tall, wide, tall), false)
	draw_set_transform(cam)

	var bx = clampf(_boss_foot().x, 96.0, W - 96.0)
	var bar = Rect2(bx - 70, _boss_foot().y + 16, 140, 14)
	_round(bar.grow(3), Color(INK, 0.45), 10)
	_round(bar, PAPER, 7)
	if boss_belly > 0.0: _round(Rect2(bar.position, Vector2(maxf(14.0, bar.size.x * boss_belly), bar.size.y)), PINK, 7)


func _glow_col(it: Dictionary) -> Color:
	if it.mask or it.kind in ["potato", "baked", "rainbow"]: return Color(6.0, 5.7, 4.8)
	if it.kind in ["lup", "rare", "masked"]: return Color(6.0, 5.2, 5.6)
	return Color(6.0, 6.0, 6.0)

func _draw_items() -> void :
	var cur = current()
	var wf = _wf()
	for i in items.size():
		var it = items[i]
		if it.y < LANE_TOP - 60: continue
		var p = item_pos(it)
		var a = clampf((it.y - (LANE_TOP - 60)) / 60.0, 0.0, 1.0)
		var hide = (1.0 - smoothstep(_fog_end() - 110.0, _fog_end(), it.y)) * wf if weather == "dusk" else 0.0
		var front = i == cur and state == "play"
		var base_col = ROT if it.kind == "rotten" else Color.WHITE
		var col = Color(base_col.lerp(Color(0.62, 0.66, 0.72), hide), a)
		var hgt = ITEM_H * (1.15 if it.kind in ["rare", "masked"] or it.pic.begins_with("lup") else 1.0)
		if front: hgt *= 1.06 + 0.03 * sin(clock * 9.0)
		if it.reveal > 0.0:
			var rk = 1.0 - it.reveal / MASK_REVEAL_TIME
			hgt *= 1.0 + 0.32 * sin(rk * PI)
		var rot: = 0.0
		if it.mask:

			rot = sin(clock * 24.0 + it.t) * deg_to_rad(26.0)
			var hop = fposmod(clock * 1.6 + it.t * 0.37, 1.0)
			if hop < 0.25: p.y -= sin(hop / 0.25 * PI) * 16.0
		elif it.kind in ["lup", "rare", "masked", "candy"]:
			rot = sin(clock * 3.0 + it.t) * 0.04
		if front:
			var gc = _glow_col(it)
			var breath = (1.0 + 0.2 * sin(clock * 6.0)) * a * (1.0 - hide)
			for layer in [[6.0, 0.14], [3.0, 0.3]]:
				var lc = Color(gc.r, gc.g, gc.b, layer[1] * breath)
				for d in 8:
					_pic(it.pic, p + Vector2.from_angle(d * TAU / 8.0) * layer[0], hgt, rot, 1.0, lc)
		_pic(it.pic, p, hgt, rot, 1.0, col)
		if it.kind == "rotten" and hide <= 0.05: _draw_stink(p, hgt, a)
		if it.kind == "candy" and hide < 0.4:
			_star(p + Vector2(28, -28), 6.5 + sin(clock * 8.0 + it.t) * 1.6, Color(GOLD, a))
		if it.kind == "rare" and hide < 0.4:
			for n in 2:
				var sp = p + Vector2.from_angle(clock * 3.0 + n * PI) * 50.0
				_star(sp, 7.5, GOLD)
		if it.kind == "rainbow" and hide < 0.4:
			_star(p + Vector2(32, -32), 6.5 + sin(clock * 8.0) * 1.6, Color.WHITE)
	if "helper" in perks and state == "play":
		var hp = _helper_pos()
		_pic("lup1", hp, 70, 0.0, 1.0)
		var k = clampf(helper_clock / HELPER_EVERY, 0.0, 1.0)
		draw_arc(hp + Vector2(0, -50), 12, - PI * 0.5, - PI * 0.5 + TAU * k, 20, GOOD, 4)
		if helpers() > 1:
			_text("×%d" % helpers(), hp + Vector2(0, -70.0), 24, PAPER, INK)


func _draw_stink(p: Vector2, hgt: float, a: float) -> void :
	for s in 3:
		var phase = fposmod(clock / 1.4 + s / 3.0, 1.0)
		var sx = p.x + (s - 1) * 13.0
		var sy = p.y - hgt * 0.5 - phase * 27.0
		var sa = 0.9 * (1.0 - phase) * a
		var pts = PackedVector2Array()
		for k in 8:
			var u = float(k) / 7.0
			pts.append(Vector2(sx + sin(u * TAU + phase * TAU) * 4.0, sy - u * 21.0))
		draw_polyline(pts, Color(1.0, 1.0, 1.0, 0.55 * sa), 5.6)
		draw_polyline(pts, Color("5f8f3a", sa), 3.2)
	for n in 3:
		var fly = p + Vector2(sin(clock * 7.0 + n * 2.0) * 27.0, -43.0 + cos(clock * 9.0 + n) * 10.0)
		draw_circle(fly, 3.2, Color(INK, 0.8 * a))



func _draw_fog_rotten() -> void :
	if weather != "dusk" or state != "play": return
	var wf = _wf()
	for it in items:
		if it.kind != "rotten" or it.y < LANE_TOP - 60: continue
		var hide = (1.0 - smoothstep(_fog_end() - 110.0, _fog_end(), it.y)) * wf
		if hide <= 0.05: continue
		var p = item_pos(it)
		var a = clampf((it.y - (LANE_TOP - 60)) / 60.0, 0.0, 1.0)
		_pic(it.pic, p, ITEM_H, 0.0, 1.0, Color(ROT, 0.55 * a * hide))
		_draw_stink(p, ITEM_H, a)


func _draw_peek() -> void :
	if not "peek" in perks: return
	var n = 3
	var a = 0.4 if fever_left > 0.0 else 1.0
	var r = Rect2(476.0, 236.0, 84.0, 44.0 + float(n) * 64.0)
	_round(r.grow(3), Color(INK, 0.55 * a), 17)
	_round(r, Color(PAPER, 0.94 * a), 14)
	_text(Lang.L("다음"), Vector2(r.get_center().x, r.position.y + 28.0), 22, Color(INK, a))
	for i in mini(n, upcoming.size()):
		var it: Dictionary = upcoming[i]
		var cy = r.position.y + 44.0 + (float(i) + 0.5) * 64.0
		var base_c = ROT if it.kind == "rotten" else Color.WHITE
		_pic(it.pic, Vector2(r.get_center().x, cy), 56.0, 0.0, 1.0, Color(base_c, a))

func _draw_bits() -> void :
	for b in bits:
		var k = b.life / b.max
		match b.kind:
			"dot": draw_circle(b.at, b.r * k, Color(b.color, b.color.a * k))
			"heart": _heart(b.at, b.r, Color(b.color, k))
			"star": _star(b.at, b.r * (0.6 + 0.4 * k), Color(b.color, k))
			"ring": draw_arc(b.at, b.r + (1.0 - k) * 110.0, 0, TAU, 40, Color(b.color, k), 6.0 * k + 1.0)
			"text":
				if state in ["play", "feast"]:
					_text(b.text, b.at, b.r, Color(b.color, minf(1.0, k * 2.0)), Color(PAPER, minf(1.0, k * 2.0)))

func _fog_end() -> float:
	return lerpf(LANE_TOP, LANE_END, 0.58)

func _draw_rain_back() -> void :
	if state != "play" or weather != "rain": return
	var wf = _wf()
	if wf <= 0.0: return
	var dark: float = _sky()[3]
	var col = Color("6d86a1").lerp(Color("d8e4f6"), dark)
	var y_start = - BACK_PAD - 60.0
	var y_end = GY + 20.0
	var dist = (y_end - y_start) / RAIN_DIR.y
	var cycle = dist / 1100.0
	var x_span = W + _padx() * 2.0 - RAIN_DIR.x * dist
	var c_tail = Color(col, 0.32 * 0.25 * wf)
	var c_mid = Color(col, 0.32 * 0.9 * wf)
	var c_head = Color(col, 0.32 * 1.25 * wf)
	for n in 36:
		var t_all = clock + _hash(n * 17.3 + 1.1) * cycle
		var lap = floor(t_all / cycle)
		var t = t_all - lap * cycle
		var x0 = - _padx() + _hash(n * 43.1 + lap * 7.3) * x_span
		var length = lerpf(20.0, 28.0, _hash(n * 31.7 + lap * 3.1))
		var head = Vector2(x0, y_start) + RAIN_DIR * (t * 1100.0)
		var mid = head - RAIN_DIR * (length * 0.33)
		var tail = head - RAIN_DIR * length
		draw_polyline_colors(PackedVector2Array([tail, mid, head]), PackedColorArray([c_tail, c_mid, c_head]), 1.5)

func _draw_wind_back() -> void :
	if state != "play" or weather != "wind": return
	var wf = _wf()
	if wf <= 0.0: return
	var s = _sky()
	var warm: float = s[2]
	var dark: float = s[3]
	var cs = _cloud_style(warm, dark, false, false)
	for i in SKY_CLOUDS.size():
		var c = SKY_CLOUDS[i]
		var tex: Texture2D = pics["cloud%d" % c[3]]
		var cw = tex.get_width() * c[2]
		var ch = tex.get_height() * c[2]
		var spd = lerpf(12.0, 28.0, _hash(float(i) * 13.7 + 2.3))
		var span = W + cw + _padx() * 2.0
		var cx = fposmod(c[0] + cw + _padx() + clock * spd, span) - cw - _padx()
		var r = Rect2(cx, c[1] - ch * 0.824, cw, ch)
		_tex("cloud%d" % c[3], r, Color(cs[0], c[4] * cs[2] * wf))
		_tex("shade%d" % c[3], r, Color(cs[1], c[4] * cs[3] * wf))
	var tint = Color(Color.WHITE.lerp(Color(1.12, 0.86, 0.7), warm * 0.7).lerp(Color(0.42, 0.47, 0.68), dark * 0.85), wf)
	var clump: Texture2D = pics.clump
	for n in FIELD_CLUMPS.size():
		var c = FIELD_CLUMPS[n]
		var cw = clump.get_width() * c[1]
		var ch = clump.get_height() * c[1]
		var base = Vector2(c[0] + cw * 0.5, GY + c[2])
		var ang = 0.035 * sin(clock * 1.8 + float(n) * 1.3) + 0.02
		draw_set_transform(base + cam, ang, Vector2.ONE)
		draw_texture_rect(clump, Rect2( - cw * 0.5, - ch * 0.85, cw, ch), false, tint)
	draw_set_transform(cam)

func _draw_weather_front() -> void :
	if state != "play": return
	var wf = _wf()
	if wf <= 0.0: return
	if weather == "rain":
		var dark: float = _sky()[3]
		var col = Color("6d86a1").lerp(Color("d8e4f6"), dark)
		var c_tail = Color(col, 0.42 * 0.25 * wf)
		var c_mid = Color(col, 0.42 * 0.9 * wf)
		var c_head = Color(col, 0.42 * 1.25 * wf)
		var y_start = - BACK_PAD - 80.0
		for n in 14:
			var gy = GY - 4.0 + _hash(n * 23.7 + 5.3) * 26.0
			var dist = (gy - y_start) / RAIN_DIR.y
			var fall_t = dist / 1600.0
			var cycle = fall_t + 0.2
			var t_all = clock + _hash(n * 19.1 + 2.7) * cycle
			var lap = floor(t_all / cycle)
			var t = t_all - lap * cycle
			var x_span = W + _padx() * 2.0 - RAIN_DIR.x * dist
			var x0 = - _padx() + _hash(n * 53.3 + lap * 11.7) * x_span
			if t < fall_t:
				var length = lerpf(44.0, 60.0, _hash(n * 37.9 + lap * 5.1))
				var head = Vector2(x0, y_start) + RAIN_DIR * (t * 1600.0)
				var mid = head - RAIN_DIR * (length * 0.33)
				var tail = head - RAIN_DIR * length
				draw_polyline_colors(PackedVector2Array([tail, mid, head]), PackedColorArray([c_tail, c_mid, c_head]), 2.5)
			else:
				var p = (t - fall_t) / 0.2
				var hit = Vector2(x0, y_start) + RAIN_DIR * dist
				if absf(hit.x - BOSS_FOOT.x) < 95.0 or absf(hit.x - FARM_AT.x) < 110.0: continue
				var in_puddle = false
				for pd in RAIN_PUDDLES:
					var dx = (hit.x - pd.x) / pd.z
					var dy = (hit.y - pd.y) / (pd.z * 0.17)
					if dx * dx + dy * dy <= 1.0:
						in_puddle = true
						break
				var rx = lerpf(4.0, 16.0, p) * (1.4 if in_puddle else 1.0)
				var scol = Color(col.lightened(0.3), 0.6 * (1.0 - p) * wf)
				_ellipse_ring(hit, Vector2(rx, rx * 0.3), scol, 1.5)
				var rise = p * 6.0
				for sgn in [-1.0, 1.0]:
					var d = Vector2(sgn * 0.5, -0.866)
					draw_line(hit + d * rise, hit + d * (rise + 7.0), scol, 1.5)

		for pi in RAIN_PUDDLES.size():
			var pd: Vector3 = RAIN_PUDDLES[pi]
			var pc = Vector2(pd.x, pd.y)
			for ri in 2:
				var ph = fmod(clock * 1.2 + pi * 0.37 + ri * 0.5, 1.0)
				var rx = 4.0 + ph * (pd.z * 0.75)
				_ellipse_ring(pc, Vector2(rx, rx * 0.2), Color(1, 1, 1, 0.5 * (1.0 - ph) * wf), 1.5)
	elif weather == "wind":
		var dark: float = _sky()[3]
		var leaf_span = W + 80.0 + side * 2.0
		var green_i = 0
		for n in 10:
			var is_petal = n % 5 == 2 or n % 5 == 4
			var vx = lerpf(120.0, 200.0, _hash(float(n) * 11.3 + 3.7))
			var raw_x = _hash(float(n) * 19.7 + 4.1) * leaf_span + clock * vx
			var lap = floor(raw_x / leaf_span)
			var x = fposmod(raw_x, leaf_span) - 40.0 - side
			var y_base = lerpf(260.0, 960.0, _hash(float(n) * 29.3 + lap * 13.7 + 5.1))
			var y = y_base + sin(clock * 1.8 + float(n) * 2.1) * 34.0
			var spin = lerpf(1.2, 2.4, _hash(float(n) * 5.7 + 2.9))
			var ang = clock * spin + float(n)
			var sx = 0.35 + 0.65 * absf(cos(clock * 3.0 + float(n) * 1.7))
			var length = lerpf(24.0, 30.0, _hash(float(n) * 7.3 + 1.1)) if is_petal else lerpf(30.0, 40.0, _hash(float(n) * 7.3 + 1.1))
			var base_col: Color
			if is_petal:
				base_col = Color("ffb3c8")
			else:
				base_col = Color("7cc85a") if green_i % 2 == 0 else Color("5fb24f")
				green_i += 1
			base_col = base_col.lerp(Color(0.62, 0.66, 0.86), 0.45 * dark)
			var pts = PackedVector2Array()
			var hl = length * 0.5
			if is_petal:
				var pl = length * 0.48
				var pw = length * 0.1
				for k in 10:
					var a = TAU * float(k) / 10.0
					pts.append(Vector2(cos(a) * pl, sin(a) * pw * (1.0 + 0.12 * cos(a))))
			else:
				var hw = length * 0.45 * 0.5
				pts = PackedVector2Array([
					Vector2( - hl, 0.0), Vector2( - hl * 0.6, - hw * 0.62), Vector2( - hl * 0.2, - hw * 0.95), 
					Vector2(hl * 0.2, - hw * 0.95), Vector2(hl * 0.6, - hw * 0.62), Vector2(hl, 0.0), 
					Vector2(hl * 0.6, hw * 0.62), Vector2(hl * 0.2, hw * 0.95), 
					Vector2( - hl * 0.2, hw * 0.95), Vector2( - hl * 0.6, hw * 0.62), 
				])
			var hi_pts = PackedVector2Array()
			var hi_off = Vector2(0.0, - length * 0.06)
			for p in pts:
				hi_pts.append(p * 0.55 + hi_off)
			var outline = pts.duplicate()
			outline.append(pts[0])
			draw_set_transform(Vector2(x, y) + cam, ang, Vector2(sx, 1.0))
			draw_colored_polygon(pts, Color(base_col, 0.9 * wf))
			draw_colored_polygon(hi_pts, Color(base_col.lightened(0.25), 0.9 * wf))
			if not is_petal:
				draw_line(Vector2( - hl * 0.72, 0.0), Vector2(hl * 0.72, 0.0), Color(base_col.darkened(0.32), 0.5 * wf), 1.3)
			draw_polyline(outline, Color(INK, 0.45 * wf), 1.5)
			draw_set_transform(cam)

		for n in 3:
			var t_all = clock + float(n) * 1.13
			var lap = floor(t_all / 3.4)
			var t = t_all - lap * 3.4
			if t >= 1.7: continue
			var draw_frac = clampf(t / 0.3, 0.0, 1.0)
			if draw_frac < 0.05: continue
			var fade_out = 1.0 - clampf((t - 1.3) / 0.4, 0.0, 1.0)
			var head_a = lerpf(0.85, 0.55, dark) * fade_out * wf
			var gx = lerpf(40.0, 420.0, _hash(float(n) * 31.1 + lap * 17.3 + 2.1)) + t * 90.0
			var gy = lerpf(300.0, 880.0, _hash(float(n) * 47.9 + lap * 23.1 + 6.7))
			var glen = lerpf(170.0, 230.0, _hash(float(n) * 13.3 + lap * 7.7 + 1.5))
			var wpts = PackedVector2Array()
			var wcols = PackedColorArray()
			var spts = PackedVector2Array()
			var scols = PackedColorArray()
			for k in 18:
				var frac = float(k) / 17.0
				var u = frac * draw_frac
				var pt: Vector2
				if u <= 0.78:
					var s = u / 0.78
					pt = Vector2(gx + s * glen, gy - cos(s * TAU) * 8.0)
				else:
					var c = (u - 0.78) / 0.22
					var ca = lerpf(PI * 0.5, - PI * 0.5, c)
					pt = Vector2(gx + glen + cos(ca) * 10.0, gy - 18.0 + sin(ca) * 10.0)
				var a = head_a * frac
				wpts.append(pt)
				wcols.append(Color(1.0, 1.0, 1.0, a))
				spts.append(pt + Vector2(0.0, 1.5))
				scols.append(Color(INK, 0.12 * a))
			draw_polyline_colors(spts, scols, 4.0)
			draw_polyline_colors(wpts, wcols, 4.0)
	elif weather == "dusk":

		var dark: float = _sky()[3]
		var fog_col = Color(0.98, 0.99, 1.0).lerp(Color(0.8, 0.83, 0.94), dark)
		var max_a = 0.62 * lerpf(1.0, 0.85, dark) * wf
		var x0 = LANE_X - LANE_W * 0.5
		var x1 = LANE_X + LANE_W * 0.5
		var y0 = LANE_TOP - 34.0
		var y1 = _fog_end()

		var xs = [x0 - 70.0, x0, x1, x1 + 70.0]
		var xa = [0.0, 1.0, 1.0, 0.0]
		var ys = [y0 - 60.0, y0, y1 - 140.0, y1]
		var ya = [0.0, 1.0, 1.0, 0.0]
		for gy in 3:
			for gx in 3:
				draw_polygon(
					PackedVector2Array([Vector2(xs[gx], ys[gy]), Vector2(xs[gx + 1], ys[gy]), Vector2(xs[gx + 1], ys[gy + 1]), Vector2(xs[gx], ys[gy + 1])]), 
					PackedColorArray([Color(fog_col, max_a * xa[gx] * ya[gy]), Color(fog_col, max_a * xa[gx + 1] * ya[gy]), Color(fog_col, max_a * xa[gx + 1] * ya[gy + 1]), Color(fog_col, max_a * xa[gx] * ya[gy + 1])])
				)

		var cols_x = [x0 - 20.0, LANE_X, x1 + 20.0]
		var puff_col = Color(fog_col, 0.38 * wf)
		var n = 0
		var row = 0
		var py = y0 + 10.0
		while py <= y1 - 70.0 and n < 12:
			var shift_x = 50.0 if row % 2 == 1 else 0.0
			for cx in cols_x:
				if n >= 12: break
				var px = cx + shift_x + sin(clock * 0.35 + n * 1.7) * 26.0
				var jy = (_hash(float(n) * 3.1 + 2.7) - 0.5) * 36.0
				var id = "cloud%d" % (n % 3)
				var tex: Texture2D = pics[id]
				var wide = lerpf(230.0, 290.0, _hash(float(n) + 1.3)) * (1.0 + 0.04 * sin(clock * 0.5 + n))
				var tall = wide * tex.get_height() / tex.get_width()
				_tex(id, Rect2(px - wide * 0.5, py + jy - tall * 0.5, wide, tall), puff_col)
				n += 1
			py += 100.0
			row += 1

		var band_col = Color(fog_col, lerpf(0.12, 0.09, dark) * wf)
		for b in FOG_BANDS:
			var bx = fposmod(b[1] + side + clock * b[2], W + side * 2.0 + 640.0) - 600.0 - side
			_tex("cloud%d" % b[3], Rect2(bx, b[0] - 35.0, 560.0, 70.0), band_col)


func _draw_hud() -> void :
	var playing = state == "play"

	if point_t > 0.0 and point_shown > 0:
		var u = 1.0 - point_t / POINT_SHOW_TIME
		var a = minf(minf(1.0, u / 0.12), minf(1.0, point_t / 0.35))
		var py = lerpf(166.0, 142.0, minf(1.0, u * 1.4))
		if banner_t > 0.0 and state == "play": py += HUD_END + 84.0 - 120.0
		_pic("rstar", Vector2(36, py), 34, 0.0, 1.0, Color(1, 1, 1, a))
		_text(Lang.L("환생 포인트 +%d") % point_shown, Vector2(58, py + 9), 24, Color(INK, a), Color(PAPER, a), HORIZONTAL_ALIGNMENT_LEFT)

	var low = seg_left < 5.0 and playing and not _endless()
	var pr = Rect2(W * 0.5 - 80, 54, 160, 64)
	var hearts = playing and _endless()
	if not hearts: _nine("plate", pr, 20)
	if hearts:

		var slots = maxi(ENDLESS_LIVES, lives)
		var step = 46.0 if slots <= 5 else 42.0
		for n in slots:
			var hc = Vector2(W * 0.5 + (float(n) - float(slots - 1) * 0.5) * step, 80.0)
			var has = n < lives
			var hr = 22.0 * (1.0 + 0.25 * life_pop * (1.0 if n == lives or n == lives - 1 else 0.0))
			if has and lives == 1: hr *= 1.0 + 0.12 * absf(sin(clock * 6.0))
			_hud_heart(hc, hr, has)
	elif playing: _text("%d" % ceili(maxf(seg_left, 0.0)), pr.get_center() + Vector2(0, 15), 42 + (4.0 * absf(sin(clock * 8.0)) if low else 0.0), BAD if low else (GOLD.darkened(0.25) if fever_left > 0.0 else INK))
	elif state == "feast": _text(Lang.L("냠냠!") if feast_total > 0 else Lang.L("텅..."), pr.get_center() + Vector2(0, 12), 34, PINK if feast_total > 0 else INK)
	elif state == "pick": _text(Lang.L("큰 배달") if _is_big(seg + 1) else (Lang.L("무한 %d") % _endless_n(seg + 1) if seg + 1 >= SEG_TIME.size() else Lang.L("%d구간") % (seg + 2)), pr.get_center() + Vector2(0, 11), 30, INK)
	elif state == "clear": _text(Lang.L("성공!"), pr.get_center() + Vector2(0, 12), 34, PINK)
	elif state == "done": _text(Lang.L("끝"), pr.get_center() + Vector2(0, 13), 36, INK)
	elif state == "intro": _text(Lang.L("준비"), pr.get_center() + Vector2(0, 12), 32, INK)
	else: _text("-", pr.get_center() + Vector2(0, 14), 40, Color(INK, 0.5))

	var ticks = SEG_TIME.size()
	var endless_n = _endless_n(seg + (1 if state == "pick" else 0))
	if endless_n >= 1:

		var er = Rect2(W * 0.5 - 84, 22, 168, 26)
		_round(er.grow(2), Color(INK, 0.5), 14)
		_round(er, Color("7a55d8"), 12)
		_text(Lang.L("무한 %d구간") % endless_n, er.get_center() + Vector2(0, 8), 21, PAPER)
		ticks = 0
	for i in ticks:
		var c = Color(INK, 0.18)
		if i < seg or state in ["done", "clear"]: c = GOOD
		elif i == seg and state in ["play", "feast", "pick", "burp"]: c = PINK
		var r = Rect2(W * 0.5 - 84 + i * 35.2, 28, 30, 12)
		_round(r.grow(2), Color(INK, 0.5), 8)
		_round(r, PAPER.lerp(c, 1.0 if c.a >= 1.0 else 0.0), 6)

	for n in guard_left: _pic("guard", Vector2(W - 30, 148 + n * 38), 36, 0.0, 1.0)

	if state != "intro" and state != "done":
		var sc_s = _comma(score)
		var sc_fs = 36.0 * (1.0 + 0.18 * score_pop)
		var sc_w = font.get_string_size(sc_s, HORIZONTAL_ALIGNMENT_LEFT, -1, int(sc_fs)).x
		if sc_w > 170.0:
			sc_fs = floorf(sc_fs * 170.0 / sc_w)
			sc_w = font.get_string_size(sc_s, HORIZONTAL_ALIGNMENT_LEFT, -1, int(sc_fs)).x
		_text(Lang.L("점수"), Vector2(26, 62), 20, Color(INK, 0.75), Color(PAPER, 0.8), HORIZONTAL_ALIGNMENT_LEFT)
		_text(sc_s, Vector2(26, 100), sc_fs, GOLD.darkened(0.25) if fever_left > 0.0 and state == "play" else INK, PAPER, HORIZONTAL_ALIGNMENT_LEFT)

const PAD_IN: = 0.045
const PAD_HOLD_MIN: = 0.1
const PAD_SPRING: = 0.32
const PAD_FLASH: = 0.18
const PAD_SHAKE: = 0.2


func _pad_box(dir: int) -> Rect2:
	if dir < 0: return _pad_rect(-1)
	if dir == 1: return _pad_rect(1)
	return _chip_rect()


func _pad_lip(dir: int) -> Color:
	if dir < 0: return Color("e8799c")
	if dir == 1: return Color("d99a3a")
	return Color("8a9a52")


func _pad_rect(to: int) -> Rect2:
	var a = 20.0 + PAD_W * 0.5
	var b = W - 20.0 - PAD_W * 0.5
	var cx = lerpf(a, b, _swap_ease()) if to < 0 else lerpf(b, a, _swap_ease())
	cx += sin(clock * 30.0) * 5.0 * _swap_wiggle()
	return Rect2(cx - PAD_W * 0.5, PAD_Y, PAD_W, PAD_H)


func _chip_rect() -> Rect2:
	return Rect2(W * 0.5 - 44, PAD_Y, 88, PAD_H)


func _guide(dir: int) -> float:
	if guide_left <= 0 or state != "play": return 0.0
	var i = current()
	if i < 0 or items[i].y < lerpf(LANE_TOP, LANE_END, 0.35): return 0.0
	var d = -1 if items[i].mask else want(items[i])
	return 0.5 + 0.5 * sin(clock * 9.0) if d == dir else 0.0


func _pad(r: Rect2, face: Color, lip: Color, fx: Dictionary, glow: float) -> Rect2:
	var depth: = 0.0
	var sx: = 1.0
	var sy: = 1.0
	var shake_x: = 0.0
	var face_now: = face
	if not fx.is_empty():
		var t: float = fx.t
		var rel_t: float = fx.rel_t
		var ok: bool = fx.ok
		if rel_t < 0.0:
			var k_in = clampf(t / PAD_IN, 0.0, 1.0)
			var p = 1.0 - (1.0 - k_in) * (1.0 - k_in)
			depth = 8.0 * p
			sx = 1.0 + 0.03 * p
			sy = 1.0 - 0.04 * p
		elif rel_t < PAD_SPRING:
			var u = rel_t / PAD_SPRING
			var wave = exp(-2.2 * u) * cos(u * PI * 2.5)
			depth = 8.0 * wave
			if wave >= 0.0:
				sx = 1.0 + 0.03 * wave
				sy = 1.0 - 0.04 * wave
			else:
				var stretch = clampf( - wave / 0.415, 0.0, 1.0)
				sx = 1.0 - 0.02 * stretch
				sy = 1.0 + 0.03 * stretch
		if t < PAD_FLASH:
			var fk = 1.0 - t / PAD_FLASH
			face_now = face.lerp(Color.WHITE, 0.55 * fk) if ok else face.lerp(BAD, 0.45 * fk)
		if not ok and t < PAD_SHAKE:
			var sk = 1.0 - t / PAD_SHAKE
			shake_x = sin((t / PAD_SHAKE) * PI * 7.0) * 5.0 * sk
	var base = Rect2(r.position + Vector2(shake_x, 0.0), r.size)
	if glow > 0.0: _round(base.grow(6.0 + 8.0 * glow), Color(1, 1, 1, 0.55 + 0.35 * glow), 36)
	var d01 = clampf(depth / 8.0, 0.0, 1.0)
	_round(Rect2(base.position + Vector2(0, lerpf(8.0, 6.5, d01)), base.size).grow(lerpf(4.0, 2.0, d01)), Color(INK, 0.75), 32)
	_round(Rect2(base.position + Vector2(0, 8), base.size), lip, 28)
	var top_c = base.get_center() + Vector2(0, depth)
	var top_sz = Vector2(base.size.x * sx, base.size.y * sy)
	var top = Rect2(top_c - top_sz * 0.5, top_sz)
	_round(top, face_now, 28)
	return top


func _draw_pads() -> void :

	var rb = _pad(_pad_box(-1), Color("ffd3e1"), _pad_lip(-1), pad_fx.get(-1, {}), _guide(-1))
	_pad_row(rb, [["lup0", ""], ["lup1", ""]], 60.0, -1 if rb.get_center().x < W * 0.5 else 1)

	var rt = _pad(_pad_box(1), Color("ffe49a"), _pad_lip(1), pad_fx.get(1, {}), _guide(1))
	var els: Array = []
	for k in ["potato", "baked", "rainbow"]:
		if TASTES[taste].hate == k: continue
		els.append([k, "×%d" % int(like_x()) if TASTES[taste].like == k else ""])
	_pad_row(rt, els, 50.0, -1 if rt.get_center().x < W * 0.5 else 1)

	var ru = _pad(_pad_box(0), Color("e6efc2"), _pad_lip(0), pad_fx.get(0, {}), _guide(0))
	var uc = ru.get_center()
	var hate = TASTES[taste].hate
	var bad_pic = "candy" if "down" in perks else "rotten"
	var bad_col = Color.WHITE if "down" in perks else ROT
	_tri_v(uc + Vector2(0, -22), -1)
	if hate == "":
		_pic(bad_pic, uc + Vector2(0, 12), 40, 0.0, 1.0, bad_col)
	else:
		_pic(bad_pic, uc + Vector2(-17, 12), 34, 0.0, 1.0, bad_col)
		_pic(hate, uc + Vector2(17, 12), 34, 0.0, 1.0)


func _pad_row(r: Rect2, els: Array, tall: float, side: int) -> void :
	var c = r.get_center()
	var wide = 44.0
	for e in els: wide += tall * 0.86 + (46.0 if e[1] != "" else 0.0)
	var x = c.x - wide * 0.5
	if side < 0:
		_tri(Vector2(x + 14, c.y), -1, 1.3)
		x += 44
	for e in els:
		_pic(e[0], Vector2(x + tall * 0.43, c.y), tall, 0.0, 1.0)
		x += tall * 0.86
		if e[1] != "":
			_text(e[1], Vector2(x, c.y + 11), 30, PINK, PAPER, HORIZONTAL_ALIGNMENT_LEFT)
			x += 46
	if side > 0: _tri(Vector2(x + 30, c.y), 1, 1.3)



func _draw_fever_edge() -> void :
	var fade = minf(1.0, fever_left / 0.5) if fever_left > 0.0 else 0.0
	var fl = fever_flash * fever_flash
	var beat = 0.5 + 0.5 * sin(clock * 10.0)
	var a = maxf(fade * (0.6 + 0.25 * beat), 0.9 * fl)
	if a <= 0.01: return
	var col = Color("ffc94a").lerp(Color("ff8fb5"), 0.5 + 0.5 * sin(clock * 2.6))
	var t = lerpf(22.0, 30.0, beat) * fade + 70.0 * fl
	var c0 = Color(col, a)
	var c1 = Color(col, 0.0)
	var cw = Color(1, 1, 1, a * 0.7)

	for e in [[Vector2(0, 0), Vector2(W, 0), Vector2(0, 1)], [Vector2(0, H), Vector2(W, H), Vector2(0, -1)], [Vector2(0, 0), Vector2(0, H), Vector2(1, 0)], [Vector2(W, 0), Vector2(W, H), Vector2(-1, 0)]]:
		var p0: Vector2 = e[0]
		var p1: Vector2 = e[1]
		var n: Vector2 = e[2]
		draw_polygon(PackedVector2Array([p0, p1, p1 + n * t, p0 + n * t]), PackedColorArray([c0, c0, c1, c1]))
		draw_polygon(PackedVector2Array([p0, p1, p1 + n * 4.0, p0 + n * 4.0]), PackedColorArray([cw, cw, Color(cw, 0.0), Color(cw, 0.0)]))
	if fl > 0.0: draw_rect(_full(), Color("fff1c4", 0.22 * fl))

	var per = 2.0 * (W + H)
	for i in 10:
		var d = fmod(clock * 90.0 + i * per / 10.0, per)
		var p: Vector2
		if d < W: p = Vector2(d, 7)
		elif d < W + H: p = Vector2(W - 7, d - W)
		elif d < 2.0 * W + H: p = Vector2(W - (d - W - H), H - 7)
		else: p = Vector2(7, H - (d - 2.0 * W - H))
		var tw = 0.5 + 0.5 * sin(clock * 7.0 + i * 1.7)
		_star(p, 5.0 + 4.0 * tw, Color(1, 1, 1, maxf(fade, fl) * (0.45 + 0.5 * tw)))

const COMBO_AT: = Vector2(LANE_X, 1049)




func _draw_combo() -> void :
	if combo < 2 and fever_left <= 0.0: return
	var hot = fever_left > 0.0
	var every = fever_every()
	var left_n = every - fever_fill
	var k = float(fever_fill) / every
	if hot: k = minf(1.0, fever_left / _fever_time())
	var near = not hot and left_n <= 3
	var g = 0.5 + 0.5 * sin(clock * (10.0 if hot else 7.0))
	var num = "%d" % combo
	var word = Lang.L("피버 ×2") if hot else Lang.L("콤보")
	var nsize = 48.0
	var nw = font.get_string_size(num, HORIZONTAL_ALIGNMENT_LEFT, -1, int(nsize)).x
	var h = 58.0
	var bw = maxf(70.0, nw + 30.0)
	var rw = 124.0
	var w = bw + rw - 10.0
	var r = Rect2( - w * 0.5, - h * 0.5, w, h)
	var s = 1.0 + 0.06 * combo_pop
	var at = COMBO_AT + Vector2(0, -7.0 * sin(combo_pop * PI))
	draw_set_transform(at, sin(clock * 14.0) * 0.025 if hot else 0.0, Vector2(s, s))
	var bub = Rect2(r.position.x - 4.0, - h * 0.5 - 8.0, bw, h + 8.0)
	var main_c = Color("f5b324") if hot else PINK
	if hot or near:
		_round(r.grow(7.0 + 5.0 * g), Color(GOLD if hot else PINK, 0.22 + 0.28 * g), 34)

	_round(Rect2(r.position + Vector2(0, 5), r.size).grow(4), Color(INK, 0.75), 31)
	_round(r.grow(4), INK, 31)
	_round(r, PAPER, 27)

	var x0 = bub.end.x + 10.0
	var gr = Rect2(x0, 5.0, r.end.x - x0 - 30.0, 13.0)
	_round(gr.grow(2.5), Color(INK, 0.8), 9)
	_round(gr, Color("efe3c8"), 7)
	if k > 0.0:
		var fc = Color("ffcf4a") if hot else Color("ff8fb5")
		if near: fc = fc.lerp(Color.WHITE, 0.3 * g)
		_round(Rect2(gr.position, Vector2(maxf(gr.size.y, gr.size.x * k), gr.size.y)), fc, 7)
		_round(Rect2(gr.position + Vector2(3, 2), Vector2(maxf(0.0, gr.size.x * k - 6.0), 3.0)), Color(1, 1, 1, 0.45), 2)
	if not hot:
		var steps = int(round(every / 5.0))
		for i in range(1, steps):
			var tx = gr.position.x + gr.size.x * i / steps
			draw_line(Vector2(tx, gr.position.y + 2), Vector2(tx, gr.end.y - 2), Color(INK, 0.28), 2.0)
	_text(word, Vector2(x0 + 2.0, -5.0), 24, INK, Color(0, 0, 0, 0), HORIZONTAL_ALIGNMENT_LEFT)

	_round(Rect2(bub.position + Vector2(0, 5), bub.size).grow(4), Color(INK, 0.75), 33)
	_round(bub.grow(4), INK, 33)
	_round(bub, main_c, 29)
	_round(Rect2(bub.position + Vector2(8, 5), Vector2(bub.size.x - 16, 13)), Color(1, 1, 1, 0.3), 7)
	var ns = nsize * (1.0 + 0.22 * combo_pop)
	_text(num, bub.get_center() + Vector2(0, ns * 0.36), ns, PAPER, main_c.darkened(0.35))
	draw_set_transform(cam)

	var pk = Vector2(gr.end.x + 13.0, gr.get_center().y - 4.0)
	var wob = (sin(clock * 12.0) * 0.18) if (hot or near) else 0.0
	_pic("potato", at + pk * s, 34.0 * s * (1.0 + (0.1 * g if hot or near else 0.0)), wob, 1.0)


func _draw_banner() -> void :
	var k = minf(1.0, banner_t / 0.3)
	var r = Rect2(70, HUD_END + 4, W - 140, 74)
	var hot = swap_warn > 0.0 or _swap_moving()
	_round(r.grow(3), Color(GOLD.darkened(0.1) if hot else PINK, 0.9 * k), 22)
	_round(r, Color(PAPER, 0.97 * k), 19)
	var tc = r.get_center()
	if banner_icon != "":
		_draw_wx_icon(banner_icon, Vector2(r.position.x + 44, r.get_center().y), k)
		tc += Vector2(22, 0)
	if banner_sub == "":
		_text(banner, tc + Vector2(0, 13), 38, Color(PINK, k))
	else:
		_text(banner, tc + Vector2(0, -4), 34, Color(BAD if hot else PINK, k))
		_text(banner_sub, tc + Vector2(0, 26), 24, Color(INK, k))
	if swap_warn > 0.0:
		var left = swap_warn / SWAP_WARN
		var bar = Rect2(r.position.x + 24, r.end.y + 8, r.size.x - 48, 12)
		_round(bar.grow(3), Color(INK, 0.5), 9)
		_round(bar, PAPER, 6)
		if left > 0.03: _round(Rect2(bar.position, Vector2(bar.size.x * left, bar.size.y)), GOLD, 6)

func _draw_wx_icon(id: String, c: Vector2, a: float) -> void :
	if id == "rain":
		var tex: Texture2D = pics["cloud0"]
		var cw = 42.0
		var ch = cw * tex.get_height() / tex.get_width()
		_tex("cloud0", Rect2(c.x - cw * 0.5, c.y - ch * 0.5 - 8.0, cw, ch), Color("8d99aa", a))
		var drop_col = Color("6d86a1", a)
		for d in [Vector2(-11, 11), Vector2(0, 15), Vector2(11, 11)]:
			var p = c + d
			draw_circle(p + Vector2(0, 2.5), 3.0, drop_col)
			draw_colored_polygon(PackedVector2Array([p + Vector2(0, -4.5), p + Vector2(-2.9, 2.0), p + Vector2(2.9, 2.0)]), drop_col)
	elif id == "dusk":
		var tex0: Texture2D = pics["cloud0"]
		var w0 = 36.0
		var h0 = w0 * tex0.get_height() / tex0.get_width()
		_tex("cloud0", Rect2(c.x - w0 * 0.5 - 5.0, c.y - h0 * 0.5 - 8.0, w0, h0), Color("d4e0ee", 0.9 * a))
		var tex1: Texture2D = pics["cloud1"]
		var w1 = 34.0
		var h1 = w1 * tex1.get_height() / tex1.get_width()
		_tex("cloud1", Rect2(c.x - w1 * 0.5 + 6.0, c.y - h1 * 0.5 - 2.0, w1, h1), Color("eef4fa", 0.9 * a))
		var wave_col = Color("8ea6bf", 0.9 * a)
		for row in [6.0, 14.0]:
			var pts = PackedVector2Array()
			for i in 10:
				var u = float(i) / 9.0
				pts.append(Vector2(c.x - 18.0 + u * 36.0, c.y + row + sin(u * TAU) * 2.4))
			draw_polyline(pts, wave_col, 2.6)
	elif id == "wind":
		var line_col = Color("7aa8c8", 0.92 * a)
		for ln in [[-20.0, -7.0, 26.0, 5.5], [-16.0, 8.0, 24.0, -5.0]]:
			var pts = PackedVector2Array()
			for i in 14:
				var u = float(i) / 13.0
				if u <= 0.72:
					var s = u / 0.72
					pts.append(Vector2(c.x + ln[0] + s * ln[2], c.y + ln[1] - sin(s * PI) * 2.5))
				else:
					var t = (u - 0.72) / 0.28
					var ang = lerpf(PI * 0.5, - PI * 0.65, t) if ln[3] > 0.0 else lerpf( - PI * 0.5, PI * 0.65, t)
					var rr = absf(ln[3])
					pts.append(Vector2(c.x + ln[0] + ln[2] + cos(ang) * rr, c.y + ln[1] - ln[3] + sin(ang) * rr))
			draw_polyline(pts, line_col, 2.6)
		var hl = 10.0
		var hw = 4.6
		var lpts = PackedVector2Array([
			Vector2( - hl, 0.0), Vector2( - hl * 0.6, - hw * 0.62), Vector2( - hl * 0.2, - hw * 0.95), 
			Vector2(hl * 0.2, - hw * 0.95), Vector2(hl * 0.6, - hw * 0.62), Vector2(hl, 0.0), 
			Vector2(hl * 0.6, hw * 0.62), Vector2(hl * 0.2, hw * 0.95), 
			Vector2( - hl * 0.2, hw * 0.95), Vector2( - hl * 0.6, hw * 0.62), 
		])
		var hi_pts = PackedVector2Array()
		for p in lpts: hi_pts.append(p * 0.55 + Vector2(0.0, -1.0))
		var out = lpts.duplicate()
		out.append(lpts[0])
		var lcol = Color("66b85c")
		draw_set_transform(c + Vector2(12.0, -1.0) + cam, -0.55)
		draw_colored_polygon(lpts, Color(lcol, 0.95 * a))
		draw_colored_polygon(hi_pts, Color(lcol.lightened(0.25), 0.95 * a))
		draw_line(Vector2( - hl * 0.72, 0.0), Vector2(hl * 0.72, 0.0), Color(lcol.darkened(0.32), 0.55 * a), 1.2)
		draw_polyline(out, Color(INK, 0.5 * a), 1.3)
		draw_set_transform(cam)

func _panel(r: Rect2) -> void :
	draw_rect(_full(), Color(INK, 0.42))
	_nine("popup", r, 30)

func _button(b: Rect2, label: String) -> void :
	_nine("btnp", b, 16)
	_text(label, b.get_center() + Vector2(0, 13), 38, INK)


func _draw_intro() -> void :
	var r = Rect2(40, 200, W - 80, 842)
	_panel(r)
	_text(Lang.L("나눠라! 루뺘!"), Vector2(W * 0.5, 288), 54, PINK)
	_text(Lang.L("구간이 끝나면 통의 고구마를 다 같이 먹어요!"), Vector2(W * 0.5, 332), 25, INK)
	var hate = TASTES[taste].hate
	var y = 412.0
	_pic("lup0", Vector2(118, y), 74, 0.0, 1.0)
	_pic("lup1", Vector2(196, y), 74, 0.0, 1.0)
	_text(Lang.L("◀ 주간 루뺘 옆에 둬요"), Vector2(264, y + 11), 30, INK, Color(0, 0, 0, 0), HORIZONTAL_ALIGNMENT_LEFT)
	_pic("boss", Vector2(598, y), 90, 0.0, 1.0)
	y = 504.0
	var x = 104.0 if hate == "" else 131.0
	for k in ["potato", "baked", "rainbow"]:
		if k == hate: continue
		_pic(k, Vector2(x, y), 60, 0.0, 1.0)
		x += 54.0
	_text(Lang.L("고구마 통에 담아요 ▶"), Vector2(264, y + 11), 30, INK, Color(0, 0, 0, 0), HORIZONTAL_ALIGNMENT_LEFT)
	_draw_tub(Vector2(598, y + 34), 12, 0.0, 0.42)
	y = 596.0
	x = 158.0 if hate == "" else 122.0
	_pic("rotten", Vector2(x, y), 66, 0.0, 1.0, ROT)
	if hate != "": _pic(hate, Vector2(194, y), 66, 0.0, 1.0)
	for n in 3: draw_circle(Vector2(x + sin(clock * 7.0 + n * 2.0) * 30.0, y - 40 + cos(clock * 9.0 + n) * 10.0), 4, Color(INK, 0.8))
	_text(Lang.L("▲ 썩은 건 가운데를 눌러요"), Vector2(264, y + 11), 30, INK, Color(0, 0, 0, 0), HORIZONTAL_ALIGNMENT_LEFT)
	y = 688.0
	_pic("potato", Vector2(128, y), 60, sin(clock * 24.0) * deg_to_rad(16.0), 1.0)
	_text("?", Vector2(128, y + 12), 34, PAPER, INK)
	_pic("masked", Vector2(200, y), 68, 0.0, 1.0)
	_text(Lang.L("흔들리면 속에 루뺘예요!"), Vector2(264, y + 11), 30, INK, Color(0, 0, 0, 0), HORIZONTAL_ALIGNMENT_LEFT)
	_text(Lang.L(TASTES[taste].line), Vector2(W * 0.5, 760), 25, Color("7a55d8"))
	_text(Lang.L("화면 왼쪽 · 가운데 · 오른쪽 어디든 눌러요 · PC는 방향키"), Vector2(W * 0.5, 794), 24, Color(INK, 0.7))
	for m in ([] if fixed_hot >= 0 else [false, true]):
		var mr = _mode_rect(m)
		var picked = (hot == m)
		if picked:
			var dr = Rect2(mr.position + Vector2(0, 3), mr.size)
			_round(dr.grow(4), Color(BAD if m else GOOD, 0.85), 19)
			_nine("btnp", dr, 16)
			_text(Lang.L("매운맛") if m else Lang.L("순한맛"), dr.get_center() + Vector2(0, 11), 30, BAD.darkened(0.25) if m else INK)
		else:
			_round(Rect2(mr.position + Vector2(0, 4), mr.size), Color(INK, 0.25), 16)
			_nine("btnw", mr, 16)
			_text(Lang.L("매운맛") if m else Lang.L("순한맛"), mr.get_center() + Vector2(0, 11), 28, Color(INK, 0.65))
	_draw_go_row(Lang.L("시작해요"))


func _draw_go_row(label: String) -> void :
	_button(_go_rect(), label)
	if host == null: return
	var lr = _leave_rect()
	_nine("btnw", lr, 18)
	_text(Lang.L("메인으로"), lr.get_center() + Vector2(0, 12), 34, INK)

func _card_rect(i: int) -> Rect2:
	return Rect2(46 + i * 214, 404, 200, 352)

func _help_rect() -> Rect2:
	return Rect2(610, 762, 64, 64)

func _good_rect(i: int) -> Rect2:
	return Rect2(46 + i * 160, 832, 148, 152)


func _draw_pick() -> void :
	_panel(Rect2(20, 236, W - 40, 830))
	_pic("stall", Vector2(96, 312), 112, 0.0, 1.0)
	_text(Lang.L("상점이 열렸어요!"), Vector2(W * 0.5, 318), 42, PINK)
	_text(Lang.L("단련 하나를 골라요"), Vector2(W * 0.5, 364), 26, INK)

	if pick_row >= 0:
		var sr = _card_rect(pick_col) if pick_row == 0 else _good_rect(pick_col)
		var breath = 0.5 + 0.5 * sin(clock * 5.0)
		_round(sr.grow(9.0 + 2.0 * breath), Color(PINK, 0.38 + 0.22 * breath), 26)

	var nl_s = "%d" % notes_left()
	var nl_fs: = 40.0
	var nl_w = font.get_string_size(nl_s, HORIZONTAL_ALIGNMENT_LEFT, -1, int(nl_fs)).x
	if nl_w > 96.0:
		nl_fs = floorf(nl_fs * 96.0 / nl_w)
		nl_w = font.get_string_size(nl_s, HORIZONTAL_ALIGNMENT_LEFT, -1, int(nl_fs)).x
	var nl_x = 664.0 - nl_w
	_pic("star", Vector2(nl_x - 30.0, 312), 52.0 * (1.0 + 0.22 * note_pop), 0.0, 1.0, NOTE_COL)
	_text(nl_s, Vector2(nl_x, 312.0 + nl_fs * 0.37), nl_fs, INK, Color(0, 0, 0, 0), HORIZONTAL_ALIGNMENT_LEFT)
	for i in offer.size():
		var p = PERKS[offer[i]]
		var r = _card_rect(i)
		_nine("btnw", r, 18)
		var pic_c = r.position + Vector2(r.size.x * 0.5, 100)
		_pic(p.pic, pic_c, 124, 0.0, 1.0, ROT if p.pic == "rotten" else Color.WHITE)
		var max_w = r.size.x - 20.0
		var name_fs: = 32.0
		var perk_name = Lang.L(p.name)
		var name_w = font.get_string_size(perk_name, HORIZONTAL_ALIGNMENT_LEFT, -1, int(name_fs)).x
		if name_w > max_w: name_fs = floorf(name_fs * max_w / name_w)
		_text(perk_name, r.position + Vector2(r.size.x * 0.5, 228), name_fs, INK)
		var p_line = Lang.L(p.line)
		if offer[i] == "helper" and helpers() > 0: p_line = Lang.L("4초마다 통에\n고구마를 %d개씩 넣어 줘요") % (helpers() + 1)
		var ls = p_line.split("\n")
		var fs: = 24.0
		for line in ls:
			var lw = font.get_string_size(line, HORIZONTAL_ALIGNMENT_LEFT, -1, 24).x
			if lw > max_w: fs = minf(fs, floorf(24.0 * max_w / lw))
		for j in ls.size():
			_text(ls[j], r.position + Vector2(r.size.x * 0.5, 274 + j * 32), fs, INK)

	var hr = _help_rect()
	_nine("btnp" if help_on else "btnw", hr, 16)
	_text("?", hr.get_center() + Vector2(0, 13), 38, INK)
	for i in shop.size():
		var id: String = shop[i]
		var g = _good_info(id)
		var r = _good_rect(i)
		var rare = _is_rare(id)
		var cost = _good_cost(id)
		var left_n = _good_left(id)
		var gone = left_n <= 0
		var poor = notes_left() < cost and not gone
		var a = 0.45 if gone or poor else 1.0

		if rare: _round(r.grow(5), Color(GOLD, 0.95 * a), 21)
		_nine("btnw", r, 18)
		var g_max_w = r.size.x - 18.0
		if help_on:
			var ls = Lang.L(g.line).split("\n")
			var h_fs: = 19.0
			for line in ls:
				var lw = font.get_string_size(line, HORIZONTAL_ALIGNMENT_LEFT, -1, int(h_fs)).x
				if lw > g_max_w: h_fs = minf(h_fs, floorf(h_fs * g_max_w / lw))
			for j in ls.size():
				_text(ls[j], r.position + Vector2(r.size.x * 0.5, 34 + j * 24), h_fs, INK)
		else:
			if id == "bigtub":
				_draw_tub(r.position + Vector2(r.size.x * 0.5, 50), 10, 0.0, 0.3)
			else:
				if id == "life": _life_heart(r.position + Vector2(r.size.x * 0.5, 30), 18.0, PINK)
				else: _pic(g.pic, r.position + Vector2(r.size.x * 0.5, 36), 48, 0.0, 1.0)
			var g_fs: = 22.0
			var good_name = Lang.L(g.name)
			var g_w = font.get_string_size(good_name, HORIZONTAL_ALIGNMENT_LEFT, -1, int(g_fs)).x
			if g_w > g_max_w: g_fs = floorf(g_fs * g_max_w / g_w)
			_text(good_name, r.position + Vector2(r.size.x * 0.5, 80), g_fs, INK)
		if gone:
			_round(r, Color(PAPER, 0.5), 14)
			_text(Lang.L("샀어요"), r.position + Vector2(r.size.x * 0.5, 134), 24, GOOD, PAPER)
		else:
			_text(Lang.L("한 번만"), r.position + Vector2(r.size.x * 0.5, 100), 15, Color(INK, 0.8))
			var pr = Rect2(r.position.x + 10, r.position.y + 106, r.size.x - 20, 38)
			_nine("btnp", pr, 16)
			var cost_s = "%d" % cost
			var cw = font.get_string_size(cost_s, HORIZONTAL_ALIGNMENT_LEFT, -1, 24).x
			var row_x = pr.get_center().x - (28.0 + cw) * 0.5
			_pic("star", Vector2(row_x + 12.0, pr.get_center().y - 1.0), 24, 0.0, 1.0, NOTE_COL)
			_text(cost_s, Vector2(row_x + 28.0, pr.get_center().y + 9.0), 24, BAD if poor else INK, Color(0, 0, 0, 0), HORIZONTAL_ALIGNMENT_LEFT)
			if poor: _round(r, Color(PAPER, 0.45), 14)
		if rare:
			var br = Rect2(r.position.x + 8, r.position.y - 12, 52, 24)
			_round(br.grow(2), Color(INK, 0.55 * a), 11)
			_round(br, Color(GOLD, a), 9)
			_text(Lang.L("희귀"), r.position + Vector2(34, 6), 17, Color(PAPER, a), Color(INK, 0.6 * a))
	_text(Lang.L("최고 콤보 %d · 먹인 고구마 %d개") % [best, fed_count], Vector2(W * 0.5, 1028), 22, Color(INK, 0.65))


func _draw_clear() -> void :
	var r = Rect2(40, 250, W - 80, 760)
	_panel(r)
	var k = clampf(state_t / 0.5, 0.0, 1.0)
	var s = 1.0 + 0.18 * sin(k * PI)
	_text(Lang.L("큰 배달 성공!"), Vector2(W * 0.5, 340), 56.0 * s, PINK)
	_text(Lang.L("주간 루뺘가 배불러요"), Vector2(W * 0.5, 388), 28, INK)
	_pic("boss", Vector2(W * 0.5, 512), 170, sin(clock * 3.0) * 0.05, 1.0)
	var line = Lang.L("먹인 고구마 %d개 · 최고 콤보 %d · 환생 포인트 +%d") % [fed_count, best, earned]
	var fs: = 25.0
	var lw = font.get_string_size(line, HORIZONTAL_ALIGNMENT_LEFT, -1, int(fs)).x
	if lw > r.size.x - 60.0: fs = floorf(fs * (r.size.x - 60.0) / lw)
	_text(line, Vector2(W * 0.5, 648), fs, INK)
	if host != null and food_got > 0.0:
		_text(Lang.L("고구마 +%s 받았어요") % host.big_text(food_got), Vector2(W * 0.5, 604), 30, GOLD.darkened(0.25), PAPER)
	_round(Rect2(84, 682, W - 168, 104), Color("fff3cf"), 18)
	_text(Lang.L("계속 배달할까요?"), Vector2(W * 0.5, 724), 32, Color("7a55d8"))
	_text(Lang.L("시계 없이 목숨 %d개 · 다 잃으면 끝나요") % ENDLESS_LIVES, Vector2(W * 0.5, 764), 24, Color(INK, 0.8))
	_button(_clear_go_rect(), Lang.L("무한 모드"))
	var er = _clear_end_rect()
	_round(er.grow(3), Color(INK, 0.55), 20)
	_round(er, PAPER, 18)
	_text(Lang.L("받고 끝내요"), er.get_center() + Vector2(0, 10), 28, INK)


func _draw_done() -> void :
	var r = Rect2(36, 214, W - 72, 900)
	_panel(r)
	_pic("boss", Vector2(W * 0.5, 176), 150, 0.0, 1.0)
	_text(Lang.L("무한 모드 끝!") if _endless() else Lang.L("배달 끝!"), Vector2(W * 0.5, 318), 54, PINK)

	var sk = clampf(state_t / 0.8, 0.0, 1.0)
	var se = 1.0 - (1.0 - sk) * (1.0 - sk)
	_text(Lang.L("점수 %s") % _comma(int(round(score * se))), Vector2(W * 0.5, 374), 46, INK)
	var cur_best = best_hot if hot else best_score
	if new_best and sk >= 1.0:
		_text((Lang.L("매운맛 · 새 기록!") if hot else Lang.L("새 기록!")), Vector2(W * 0.5, 410), 28.0 * (1.0 + 0.06 * sin(clock * 6.0)), GOLD.darkened(0.2), PAPER)
	else:
		_text((Lang.L("매운맛 최고 점수 %s") if hot else Lang.L("최고 점수 %s")) % _comma(cur_best), Vector2(W * 0.5, 408), 23, Color(INK, 0.7))

	var wk_pct = WEEKLY_STEP * float(bought_weekly)
	var tiles = [["rstar", earned, "+%d", Lang.L("환생 포인트")], ["potato", fed_count, Lang.L("%d개"), Lang.L("먹인 고구마")], ["potato", wk_pct, "+%.1f%%", Lang.L("주간 고구마")]]
	for i in 3:
		var k = clampf((state_t - 0.15 - i * 0.25) / 0.6, 0.0, 1.0)
		var e = 1.0 - (1.0 - k) * (1.0 - k)
		var t = Rect2(66 + i * 200, 428 + (1.0 - e) * 18.0, 188, 200)
		_round(t.grow(4), Color(INK, 0.5 * e), 22)
		var wk_off = i == 2 and bought_weekly <= 0
		_round(t, Color(Color("fff3c4") if i == 2 and not wk_off else Color.WHITE, e), 18)
		_pic(tiles[i][0], t.position + Vector2(94, 58), 78 * (1.0 + 0.25 * sin(k * PI)), 0.0, 1.0, Color(1, 1, 1, e * (0.45 if wk_off else 1.0)))
		var num_s = (tiles[i][2] %(float(tiles[i][1]) * e)) if i == 2 else (tiles[i][2] %int(round(tiles[i][1] * e)))
		var num_fs: = 46.0
		var num_w = font.get_string_size(num_s, HORIZONTAL_ALIGNMENT_LEFT, -1, int(num_fs)).x
		if num_w > 172.0: num_fs = floorf(num_fs * 172.0 / num_w)
		var num_col = PINK
		if i == 2: num_col = Color(INK, 0.35) if wk_off else GOLD.darkened(0.3)
		_text(num_s, t.position + Vector2(94, 140), num_fs, Color(num_col, num_col.a * e))
		_text(tiles[i][3], t.position + Vector2(94, 178), 25, Color(INK, e))

	var tickets = _tickets()
	var ty = 660.0
	if tickets > 0:
		var chip_s = Lang.L("환생권 +%d장") % tickets
		var chip_w = font.get_string_size(chip_s, HORIZONTAL_ALIGNMENT_LEFT, -1, 27).x + 48.0
		var cr = Rect2(W * 0.5 - chip_w * 0.5, ty - 21, chip_w, 42)
		_round(cr.grow(3), Color(INK, 0.55), 24)
		_round(cr, Color("7a55d8"), 21)
		_text(chip_s, Vector2(W * 0.5, ty + 10), 27, PAPER)
		ty += 46.0

	var rows: Array = [[Lang.L("간 곳"), (Lang.L("무한 %d구간") % _endless_n(seg)) if _endless() else (Lang.L("%d구간") % (seg + 1))], 
		[Lang.L("최고 콤보"), "%d" % best], [Lang.L("맞힘"), "%d / %d" % [right, right + wrong]], 
		[Lang.L("별의 소리"), Lang.L("%d개 남음 · %d개 씀") % [notes_left(), notes_spent]]]
	var rh = 34.0
	var tb = Rect2(66, ty - 12.0, 588, 14.0 + rows.size() * rh)
	_round(tb.grow(2), Color(INK, 0.35), 18)
	_round(tb, Color("fff8ea"), 16)
	for i in rows.size():
		var yy = tb.position.y + 8.0 + i * rh
		if i > 0: draw_rect(Rect2(tb.position.x + 18, yy - 1, tb.size.x - 36, 1.5), Color(INK, 0.12))
		_text(rows[i][0], Vector2(tb.position.x + 22, yy + 26), 25, Color(INK, 0.72), Color(0, 0, 0, 0), HORIZONTAL_ALIGNMENT_LEFT)
		_text(rows[i][1], Vector2(tb.end.x - 22, yy + 26), 26, INK, Color(0, 0, 0, 0), HORIZONTAL_ALIGNMENT_RIGHT)

	if perks.size() > 0:
		var names: Array = []
		for k in perks:
			if not k in names: names.append(k)
		var cy0 = tb.end.y + 14.0
		var rws: Array = [[]]
		var fsz: = 22
		var pitch: = 46.0
		var ch: = 38.0
		for try_fs in [22, 20, 18, 16, 15]:
			fsz = try_fs
			rws = [[]]
			var x = 66.0
			for k in names:
				var nm = Lang.L(PERKS[k].name)
				if perks.count(k) > 1: nm += " ×%d" % perks.count(k)
				var w = font.get_string_size(nm, HORIZONTAL_ALIGNMENT_LEFT, -1, fsz).x + fsz * 2.45
				if x + w > 654.0 and rws[-1].size() > 0:
					rws.append([])
					x = 66.0
				rws[-1].append([k, nm, w])
				x += w + 8.0
			pitch = minf(46.0, (970.0 - cy0) / float(rws.size()))
			ch = minf(38.0, pitch - 4.0)
			if ch >= fsz * 1.45: break
		for ri in rws.size():
			var total = 0.0
			for c in rws[ri]: total += c[2] + 8.0
			var cx = W * 0.5 - (total - 8.0) * 0.5
			for c in rws[ri]:
				var pr = Rect2(cx, cy0 + ri * pitch, c[2], ch)
				_round(pr.grow(2), Color(INK, 0.45), ch * 0.53)
				_round(pr, Color("fff8ea"), ch * 0.5)
				_pic(PERKS[c[0]].pic, pr.position + Vector2(ch * 0.58, ch * 0.5), ch - 10.0, 0.0, 1.0)
				_text(c[1], pr.position + Vector2(ch * 1.1, ch * 0.5 + fsz * 0.4), fsz, INK, Color(0, 0, 0, 0), HORIZONTAL_ALIGNMENT_LEFT)
				cx += c[2] + 8.0
	_draw_go_row(Lang.L("한 판 더 해요"))
	if host != null:
		var foot_s = Lang.L("받은 고구마 +%s · 나머지는 시험판 기록이에요") % host.big_text(food_got)
		var foot_fs: = 23.0
		var foot_w = font.get_string_size(foot_s, HORIZONTAL_ALIGNMENT_LEFT, -1, int(foot_fs)).x
		if foot_w > W - 100.0: foot_fs = floorf(foot_fs * (W - 100.0) / foot_w)
		_text(foot_s, Vector2(W * 0.5, 1092), foot_fs, INK)



func _pic(id: String, center: Vector2, tall: float, rot: float, scale: float, col: Color = Color.WHITE) -> void :
	var tex: Texture2D = pics[id]
	var h = tall * scale
	var w = h * tex.get_width() / tex.get_height()
	if w > tall * 1.35:
		w = tall * 1.35
		h = w * tex.get_height() / tex.get_width()
	draw_set_transform(center + cam, rot)
	draw_texture_rect(tex, Rect2( - w * 0.5, - h * 0.5, w, h), false, col)
	draw_set_transform(cam)

func _text(s: String, at: Vector2, size: float, col: Color, edge: Color = Color(0, 0, 0, 0), align: = HORIZONTAL_ALIGNMENT_CENTER) -> void :
	if bare_text: return
	var width = 680.0
	var x = at.x - width * 0.5
	if align == HORIZONTAL_ALIGNMENT_LEFT: x = at.x
	elif align == HORIZONTAL_ALIGNMENT_RIGHT: x = at.x - width
	if edge.a > 0.0: draw_string_outline(font, Vector2(x, at.y), s, align, width, int(size), 8, edge)
	draw_string(font, Vector2(x, at.y), s, align, width, int(size), col)
	if Lang.POTATO_CHAR in s:
		var text_width = font.get_string_size(s, HORIZONTAL_ALIGNMENT_LEFT, -1, int(size)).x
		var left = at.x - text_width * 0.5 if align == HORIZONTAL_ALIGNMENT_CENTER else x
		if align == HORIZONTAL_ALIGNMENT_RIGHT: left = at.x - text_width
		Lang.draw_potatoes(self, font, Vector2(left, at.y), s, int(size), col.a)

func _ellipse(c: Vector2, r: Vector2, col: Color) -> void :
	var pts = PackedVector2Array()
	for i in 28: pts.append(c + Vector2(cos(TAU * i / 28.0) * r.x, sin(TAU * i / 28.0) * r.y))
	cv.draw_colored_polygon(pts, col)

func _ellipse_ring(c: Vector2, r: Vector2, col: Color, width: float = 1.5) -> void :
	var pts = PackedVector2Array()
	for i in 17: pts.append(c + Vector2(cos(TAU * i / 16.0) * r.x, sin(TAU * i / 16.0) * r.y))
	cv.draw_polyline(pts, col, width)

func _star(c: Vector2, r: float, col: Color) -> void :
	var pts = PackedVector2Array()
	for i in 10: pts.append(c + Vector2.from_angle( - PI * 0.5 + i * PI / 5.0) * (r if i % 2 == 0 else r * 0.45))
	draw_colored_polygon(pts, col)


func _life_heart(c: Vector2, r: float, col: Color) -> void :
	_heart(c, r + 3.5, Color(INK, col.a))
	_heart(c, r, col)
	if col.s > 0.3: draw_circle(c + Vector2( - r * 0.5, - r * 0.12), r * 0.2, Color(1, 1, 1, 0.55 * col.a))


func _heart(c: Vector2, r: float, col: Color) -> void :
	var a = r * 0.53
	var d = r - a
	var o = c + Vector2(0, - r * 0.22)
	var tip = o + Vector2(0, r * 1.02)
	var rt = r * 0.2
	var rc = o + Vector2(d, 0)
	var v = tip - rc
	var phi = atan2(v.y, v.x)
	var beta = acos(clampf((a - rt) / v.length(), -1.0, 1.0))
	var na = phi - beta if cos(phi - beta) > 0.0 else phi + beta
	var notch = atan2( - sqrt(a * a - d * d), - d)
	var pl: Array = []
	var arc = func(cen: Vector2, rad: float, from: float, to: float, n: int):
		for i in n + 1: pl.append(cen + Vector2.from_angle(lerpf(from, to, float(i) / n)) * rad)
	arc.call(rc, a, notch, na, 28)
	arc.call(tip, rt, na, PI - na, 10)
	arc.call(o - Vector2(d, 0), a, PI - na, PI - notch + TAU * (1.0 if PI - notch < PI - na else 0.0), 28)
	var pts = PackedVector2Array(pl)
	draw_colored_polygon(pts, col)
	pts.append(pts[0])
	draw_polyline(pts, col, 1.5, true)


func _hud_heart(c: Vector2, r: float, has: bool) -> void :
	var k = r / 22.0
	_heart(c + Vector2(0, 4.0 * k), r, Color(INK, 0.35))
	_heart(c, r, PAPER if has else Color(PAPER, 0.7))
	_heart(c, r * 19.0 / 22.0, INK)
	_heart(c, r * 16.0 / 22.0, PINK if has else Color("3a2e3c"))
	if has: draw_circle(c + Vector2(-7.0, -4.0) * k, 3.6 * k, Color(1, 1, 1, 0.75), true, -1.0, true)


func _round(r: Rect2, col: Color, radius: float) -> void :
	var key = "r%s/%d" % [col.to_html(), int(radius)]
	if not boxes.has(key):
		var sb: = StyleBoxFlat.new()
		sb.bg_color = col
		sb.set_corner_radius_all(int(radius))
		sb.anti_aliasing = true
		boxes[key] = sb
	cv.draw_style_box(boxes[key], r)


func _nine(id: String, r: Rect2, margin: float) -> void :
	if not boxes.has(id):
		var sb: = StyleBoxTexture.new()
		sb.texture = pics[id]
		sb.set_texture_margin_all(margin)
		boxes[id] = sb
	draw_style_box(boxes[id], r)

func _tri(c: Vector2, dir: int, s: float = 1.0) -> void :
	draw_colored_polygon(PackedVector2Array([c + Vector2(dir * 13, 0) * s, c + Vector2( - dir * 9, -15) * s, c + Vector2( - dir * 9, 15) * s]), INK)


func _tri_v(c: Vector2, dir: int, s: float = 1.0) -> void :
	draw_colored_polygon(PackedVector2Array([c + Vector2(0, dir * 13) * s, c + Vector2(-15, - dir * 9) * s, c + Vector2(15, - dir * 9) * s]), INK)
