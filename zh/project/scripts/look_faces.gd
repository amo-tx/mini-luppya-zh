extends RefCounted



const FACES = {
	"lupa_weak": Rect2(50, 8, 92, 92), 
	"lupa_sad": Rect2(47, 0, 96, 96), 
	"look_flat": Rect2(205, 180, 310, 310), 
	"look_desk": Rect2(183, 50, 220, 220), 
	"lupa_basic": Rect2(49, 10, 96, 96), 
	"lupa_2": Rect2(22, 10, 100, 100), 
	"lupa_extra1": Rect2(38, 8, 96, 96), 
	"result_eat": Rect2(80, 60, 180, 180), 
	"lupa_extra2": Rect2(37, 12, 96, 96), 
	"lupa_extra5": Rect2(47, 12, 96, 96), 
	"lupa_extra6": Rect2(44, 14, 96, 96), 
	"lupa_guard": Rect2(52, 12, 96, 96), 
	"lupa_burrower": Rect2(52, 10, 96, 96), 
	"lupa_drummer": Rect2(30, 8, 100, 100), 
	"lupa_skirmisher": Rect2(55, 21, 92, 92), 
	"look_hot": Rect2(301, 140, 300, 300), 
	"lupa_splitter": Rect2(52, 82, 96, 96), 
	"lupa_extra3": Rect2(40, 25, 100, 100), 
	"look_blanket": Rect2(150, 210, 300, 300), 
	"lupa_sleep": Rect2(50, 0, 96, 96), 
	"look_suit": Rect2(290, 155, 340, 340), 
	"elite_2": Rect2(100, 12, 100, 100), 
	"elite_1": Rect2(70, 15, 130, 130), 
	"lupa_barrier": Rect2(52, 35, 104, 104), 
	"lupa_extra4": Rect2(50, 20, 100, 100), 
	"boss": Rect2(75, 30, 190, 190), 
	"lupa_waterer": Rect2(50, 25, 100, 100), 
	"elite_3": Rect2(75, 68, 100, 100), 
	"look_plump": Rect2(270, 105, 300, 300), 
	"lupa_strong": Rect2(56, 32, 104, 104), 
	"look_comet": Rect2(140, 260, 230, 230), 
	"look_moon": Rect2(185, 275, 300, 300), 
	"look_basket": Rect2(207, 480, 300, 300), 
	"look_burger": Rect2(78, 150, 150, 150), 
	"look_spin": Rect2(85, 160, 190, 190), 
	"look_bowl": Rect2(203, 100, 330, 330), 
	"look_cabbage": Rect2(412, 95, 300, 300), 
	"look_persimmon": Rect2(225, 105, 380, 380), 
	"look_final": Rect2(350, 172, 200, 200), 
	"look_999": Rect2(213, 80, 170, 170), 
}


static func face_of(look: String, size: Vector2) -> Rect2:
	if FACES.has(look): return FACES[look]
	var s = minf(size.x, size.y)
	return Rect2((size - Vector2(s, s)) * 0.5, Vector2(s, s))
