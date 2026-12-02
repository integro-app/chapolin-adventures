extends RefCounted
static func landing_index(pads: Array[Dictionary], x: float, from_y: float, to_y: float, top_y: float) -> int:
	if to_y <= from_y:
		return -1
	for i in range(pads.size()):
		var rect: Rect2 = pads[i]["rect"]
		if absf(top_y - rect.position.y) < 0.01 and from_y <= rect.position.y and to_y >= rect.position.y and x + 6.0 > rect.position.x and x - 6.0 < rect.end.x:
			return i
	return -1

static func launch_speed(pad: Dictionary) -> float:
	return -clampf(float(pad.get("speed", 490.0)), 350.0, 550.0)
