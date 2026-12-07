




const INK = Color("4a2f24")
const PAPER = Color("f7ebd4")
const WHITE0 = Color(1.0, 1.0, 1.0, 0.0)
const RAINBOW_BANDS = ["e98a8a", "efb27a", "ecd77e", "93cf8f", "8db8e3", "b39be0"]

const LEAN: = 0.6
const PERIOD = [0.0, 720.0, 720.0, 430.0]

const FILL_A: = 0.42
const EDGE_W: = 3.5
const RADIUS: = 12.0

const GOLD_EVERY: = 4.5
const GOLD_PASS: = 1.1
const PRISM_FLOW: = 36.0
const PRISM_PASS: = 5.0

const SPARKS: = 7
const SPARK_LIFE: = 2.4

const FILLS = [
	[], 
	[[0.0, "dde2e9"], [0.12, "f4f6f9"], [0.3, "d0d7e0"], [0.5, "ebeef3"], [0.68, "d6dce4"], [0.85, "f6f8fa"], [1.0, "dde2e9"]], 
	[[0.0, "f3d682"], [0.15, "fcebb2"], [0.35, "eec96c"], [0.55, "fae4a0"], [0.75, "f0cd74"], [0.9, "fdeebb"], [1.0, "f3d682"]], 
	[[0.0, "ffd3e2"], [0.167, "ffe2c8"], [0.333, "fff3bd"], [0.5, "cff3d6"], [0.667, "c9e6ff"], [0.833, "e0d6ff"], [1.0, "ffd3e2"]], 
]

static func now() -> float:
	return Time.get_ticks_msec() / 1000.0

static func shade(stops: Array, t: float) -> Color:
	for s in range(stops.size() - 1):
		if t <= stops[s + 1][0]:
			return Color(stops[s][1]).lerp(Color(stops[s + 1][1]), clampf((t - stops[s][0]) / maxf(0.0001, stops[s + 1][0] - stops[s][0]), 0.0, 1.0))
	return Color(stops[-1][1])


static func edge_color(tier: int, p: Vector2, flow: float) -> Color:
	var t = fposmod((p.x + LEAN * p.y - flow) / PERIOD[tier], 1.0)
	if tier == 3:
		var k = t * 6.0
		var lo = int(floorf(k)) % 6
		return Color(RAINBOW_BANDS[lo]).lerp(Color(RAINBOW_BANDS[(lo + 1) % 6]), k - floorf(k)).darkened(0.1)
	var wave = 0.5 + 0.5 * sin(t * TAU * 2.0)
	if tier == 1: return Color("8490a0").lerp(Color("c9d0d9"), wave)
	return Color("b47f12").lerp(Color("eccb6a"), wave)


static func rr(box: Rect2, r: float, step: float) -> PackedVector2Array:
	var pts = PackedVector2Array()
	var cs = [Vector2(box.end.x - r, box.position.y + r), Vector2(box.end.x - r, box.end.y - r), Vector2(box.position.x + r, box.end.y - r), Vector2(box.position.x + r, box.position.y + r)]
	for k in range(4):
		for j in range(7): pts.append(cs[k] + Vector2.from_angle( - PI * 0.5 + k * PI * 0.5 + j * PI / 12.0) * r)
		var a = pts[-1]
		var b = cs[(k + 1) % 4] + Vector2.from_angle(k * PI * 0.5) * r
		var n = int(a.distance_to(b) / step)
		for j in range(1, n): pts.append(a.lerp(b, float(j) / n))
	return pts


static func mesh(c: CanvasItem, box: Rect2, r: float, step: float, paint: Callable) -> void :
	var xs = []
	var x = box.position.x
	while x < box.end.x:
		xs.append(x)
		x += step
	xs.append(box.end.x)
	var pts = PackedVector2Array()
	var cols = PackedColorArray()
	for px in xs:
		var d = 0.0
		if px < box.position.x + r: d = box.position.x + r - px
		elif px > box.end.x - r: d = px - (box.end.x - r)
		var lift = r - sqrt(maxf(0.0, r * r - d * d))
		for py in [box.position.y + lift, box.end.y - lift]:
			var p = Vector2(px, py)
			pts.append(p)
			cols.append(paint.call(p))
	var idx = PackedInt32Array()
	for i in range(xs.size() - 1):
		var a = i * 2
		idx.append_array([a, a + 1, a + 2, a + 1, a + 3, a + 2])
	RenderingServer.canvas_item_add_triangle_array(c.get_canvas_item(), idx, pts, cols)


static func sweep_at(box: Rect2, tier: int, seed: int) -> float:
	var t = now() + seed * 0.37
	var k = fposmod(t, GOLD_EVERY) / GOLD_PASS if tier == 2 else fposmod(t, PRISM_PASS) / PRISM_PASS
	if k > 1.0: return INF
	return lerpf(box.position.x - 120.0, box.end.x + 160.0, k)


static func draw_bar(c: CanvasItem, box: Rect2, tier: int, seed: int) -> void :
	if tier <= 0: return
	tier = mini(tier, 3)
	var inner = box.grow(-1.5)
	var flow = now() * PRISM_FLOW if tier == 3 else 0.0
	var stops: Array = FILLS[tier]
	mesh(c, inner, RADIUS - 1.0, 6.0, func(p: Vector2) -> Color:
		var col = shade(stops, fposmod((p.x + LEAN * p.y - flow) / PERIOD[tier], 1.0))
		col.a = FILL_A
		return col)

	if tier == 1:
		var rng = RandomNumberGenerator.new()
		rng.seed = 7
		var y = inner.position.y + 4.0
		while y < inner.end.y - 4.0:
			var a = rng.randf() * 0.2 * FILL_A
			var col = Color(1.0, 1.0, 1.0, a) if rng.randf() < 0.55 else Color(0.36, 0.42, 0.52, a * 0.7)
			c.draw_line(Vector2(inner.position.x + 8.0, y), Vector2(inner.end.x - 8.0, y), col, 1.0)
			y += 2.0

	var at = sweep_at(box, tier, seed)
	if is_finite(at):
		var wide = 16.0 if tier == 2 else 70.0
		var most = 0.55 if tier == 2 else 0.4
		mesh(c, inner, RADIUS - 1.0, 4.0 if tier == 2 else 8.0, func(p: Vector2) -> Color:
			var d = (p.x + LEAN * (p.y - box.end.y) - at) / wide
			return Color(1.0, 1.0, 1.0, most * exp( - d * d)))

	var white = rr(box.grow(-3.5), RADIUS - 3.0, 40.0)
	white.append(white[0])
	c.draw_polyline(white, Color(1.0, 1.0, 1.0, 0.7), 1.0, true)
	var line = rr(inner, RADIUS - 1.0, 22.0)
	line.append(line[0])
	var cols = PackedColorArray()
	for p in line: cols.append(edge_color(tier, p, flow))
	c.draw_polyline_colors(line, cols, EDGE_W, true)

	if tier >= 2 and is_finite(at):
		for y in [inner.position.y, inner.end.y]:
			var x = at + (LEAN * box.size.y if y == inner.position.y else 0.0)
			if x < inner.position.x + RADIUS or x > inner.end.x - RADIUS: continue
			c.draw_polyline_colors(PackedVector2Array([Vector2(x - 26.0, y), Vector2(x, y), Vector2(x + 26.0, y)]), PackedColorArray([WHITE0, Color(1.0, 1.0, 1.0, 0.9), WHITE0]), 3.5, true)
	if tier == 3: _sparks(c, inner, seed)


static func _sparks(c: CanvasItem, box: Rect2, seed: int) -> void :
	var t = now()
	for i in range(SPARKS):
		var h = _hash(seed * 31 + i * 7)
		var life = SPARK_LIFE * (0.8 + 0.4 * _hash(seed * 17 + i * 13))
		var k = fposmod(t / life + h, 1.0)
		var round_n = floorf(t / life + h)

		var x = box.position.x + 24.0 + _hash(int(round_n) * 97 + seed * 5 + i * 11) * (box.size.x - 48.0)
		var y = lerpf(box.end.y - 6.0, box.position.y + 6.0, k)
		var a = sin(k * PI)
		var size = (3.0 + 3.5 * _hash(seed * 3 + i * 19)) * (0.6 + 0.4 * a)
		var col = Color.WHITE if i % 3 == 0 else Color(RAINBOW_BANDS[(i + seed) % 6]).lightened(0.15)
		col.a = 0.9 * a
		_twinkle(c, Vector2(x, y), size, col)

static func _twinkle(c: CanvasItem, at: Vector2, r: float, col: Color) -> void :
	var pts = PackedVector2Array()
	for j in range(8):
		var ang = j * PI / 4.0
		pts.append(at + Vector2(cos(ang), sin(ang)) * (r if j % 2 == 0 else r * 0.3))
	c.draw_colored_polygon(pts, col)

static func _hash(n: int) -> float:
	var x = (n * 374761393 + 668265263) & 2147483647
	x = ((x ^ (x >> 13)) * 1274126177) & 2147483647
	return float(x % 10000) / 10000.0


static func draw_me(c: CanvasItem, box: Rect2) -> void :
	var line = rr(box.grow(3.0), RADIUS + 3.0, 40.0)
	line.append(line[0])
	c.draw_polyline(line, INK, 3.0, true)
	var tag = me_tag_rect(box)
	var pill = rr(tag, tag.size.y * 0.5, 40.0)
	c.draw_colored_polygon(pill, INK)

static func me_tag_rect(box: Rect2) -> Rect2:
	return Rect2(box.position.x + 12.0, box.position.y - 11.0, 34.0, 20.0)
