extends Node2D

var _shapes: Array = []

func _process(delta: float) -> void:
	if not OS.is_debug_build():
		return
	var dirty = false
	for i in range(_shapes.size() - 1, -1, -1):
		_shapes[i]["time"] -= delta
		if _shapes[i]["time"] <= 0.0:
			_shapes.remove_at(i)
			dirty = true
	if dirty or _shapes.size() > 0:
		queue_redraw()

func _draw() -> void:
	if not OS.is_debug_build():
		return
	for shape in _shapes:
		match shape["type"]:
			"line":
				draw_line(shape["start"], shape["end"], shape["color"], shape["width"])
			"circle":
				draw_circle(shape["pos"], shape["radius"], shape["color"])
			"rect":
				draw_rect(shape["rect"], shape["color"], shape["filled"])
			"point":
				draw_circle(shape["pos"], shape["radius"], shape["color"])
			"text":
				draw_string(ThemeDB.fallback_font, shape["pos"], shape["text"], HORIZONTAL_ALIGNMENT_LEFT, -1, shape["size"], shape["color"])

func debug_text(pos: Vector2, text: String, color: Color = Color.WHITE, duration: float = 1.0, size: int = 16) -> void:
	if not OS.is_debug_build(): return
	_shapes.append({"type": "text", "pos": pos, "text": text, "color": color, "size": size, "time": duration})
	queue_redraw()

func debug_line(start: Vector2, end: Vector2, color: Color = Color.RED, duration: float = 1.0, width: float = 1.0) -> void:
	if not OS.is_debug_build(): return
	_shapes.append({"type": "line", "start": start, "end": end, "color": color, "width": width, "time": duration})
	queue_redraw()

func debug_circle(pos: Vector2, radius: float = 8.0, color: Color = Color.RED, duration: float = 1.0) -> void:
	if not OS.is_debug_build(): return
	_shapes.append({"type": "circle", "pos": pos, "radius": radius, "color": color, "time": duration})
	queue_redraw()

func debug_rect(rect: Rect2, color: Color = Color.RED, duration: float = 1.0, filled: bool = false) -> void:
	if not OS.is_debug_build(): return
	_shapes.append({"type": "rect", "rect": rect, "color": color, "filled": filled, "time": duration})
	queue_redraw()

func debug_point(pos: Vector2, color: Color = Color.RED, duration: float = 1.0, radius: float = 4.0) -> void:
	if not OS.is_debug_build(): return
	_shapes.append({"type": "point", "pos": pos, "radius": radius, "color": color, "time": duration})
	queue_redraw()
