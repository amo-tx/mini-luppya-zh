extends RefCounted
## 纯函数工具模块（从 main.gd 拆出，第一阶段）。
## 不持有状态、不访问 main 成员，可独立编译与单测。
## main.gd 保留同名薄委托壳，因此所有既有调用点无需改动。

static func _ratio(value, fallback: float) -> float:
	if not (value is float or value is int) or is_nan(value): return fallback
	return clampf(float(value), 0.0, 1.0)

static func _count(value) -> float:
	if not (value is float or value is int) or is_nan(value) or is_inf(value): return 0.0
	return maxf(0.0, float(value))

static func num_text(v: float) -> String:
	if is_equal_approx(v, roundf(v)): return str(int(roundf(v)))
	return str(snappedf(v, 0.01))

static func comma(n: int) -> String:
	var s = str(absi(n))
	var out = ""
	while s.length() > 3:
		out = "," + s.substr(s.length() - 3) + out
		s = s.substr(0, s.length() - 3)
	return ("-" if n < 0 else "") + s + out

static func clock_text(seconds: float) -> String:
	var whole = int(seconds)
	return "%02d:%02d" % [whole / 60, whole % 60]

static func _tenths_text(tenths: int) -> String:
	return "%d" % (tenths / 10) if tenths % 10 == 0 else "%d.%d" % [tenths / 10, tenths % 10]

static func fit_size(font: Font, text: String, size: int, width: float, least: float = 0.7) -> int:
	var wide = font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, size).x
	if wide <= width: return size
	var low = maxi(1, int(ceilf(size * least)))
	var s = clampi(int(floorf(size * width / wide)), low, size)
	while s > low and font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, s).x > width: s -= 1
	return s
