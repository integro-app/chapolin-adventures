extends RefCounted

# Geometria de combate independente da arte. Todas as coordenadas usam a
# posicao dos pes como origem, igual ao restante do controlador atual.

static func hurtbox(feet: Vector2, half_width: float, height: float, inset_x: float = 0.0, inset_top: float = 0.0) -> Rect2:
	var width := maxf(2.0, (half_width - inset_x) * 2.0)
	var body_height := maxf(2.0, height - inset_top)
	return Rect2(
		feet.x - width * 0.5,
		feet.y - body_height,
		width,
		body_height
	)

static func melee_hitbox(
	feet: Vector2,
	facing: int,
	reach: float,
	height: float,
	forward_offset: float = 3.0,
	bottom_offset: float = 6.0
) -> Rect2:
	var safe_reach := maxf(1.0, reach)
	var safe_height := maxf(2.0, height)
	var direction := 1 if facing >= 0 else -1
	var x := feet.x + forward_offset
	if direction < 0:
		x = feet.x - forward_offset - safe_reach
	return Rect2(x, feet.y - bottom_offset - safe_height, safe_reach, safe_height)

static func overlaps(a: Rect2, b: Rect2) -> bool:
	return a.intersects(b)

static func center_distance(a: Rect2, b: Rect2) -> float:
	return a.get_center().distance_to(b.get_center())
