extends RefCounted
# Projeteis cenograficos, lentos e esquivaveis.
const SPEED := 150.0
const LIFE := 2.4
const RADIUS := 2.0
const DRAW_TIME := 0.60
const AIM_TIME := 0.78
const SHOT_TIME := 0.32
const HOLSTER_TIME := 0.60
const MIN_RANGE := 102.0
const MAX_RANGE := 210.0
const LOW_HEIGHT := 30.0
const CROUCH_PROJECTILE_HEIGHT := 77.0

static func pattern(phase: int) -> Array[bool]:
	var result: Array[bool] = []
	var count: int = randi_range(2 if phase >= 2 else 1, 3)
	for i in range(count):
		result.append(randf() < 0.45)
	return result

static func muzzle(feet: Vector2, direction: float, scale_factor: float) -> Vector2:
	return feet + Vector2(51.4 * direction, -93.0) * scale_factor

static func projectile(origin: Vector2, feet_y: float, direction: float, target_x: float, low: bool) -> Dictionary:
	var travel := Vector2(direction, 0.0)
	if low:
		var span: float = maxf(44.0, absf(target_x - origin.x))
		travel = Vector2(direction * span, feet_y - LOW_HEIGHT - origin.y).normalized()
	return {"pos": origin, "vel": travel * SPEED, "life": LIFE, "low": low}

# Intersecao varrida: -1 sem contato, 0..1 primeiro contato.
static func hit_fraction(start: Vector2, finish: Vector2, box: Rect2) -> float:
	var bounds: Rect2 = box.grow(RADIUS)
	var d: Vector2 = finish - start
	var enter := 0.0
	var leave := 1.0
	for axis in range(2):
		if absf(d[axis]) < 0.00001:
			if start[axis] < bounds.position[axis] or start[axis] > bounds.end[axis]:
				return -1.0
			continue
		var a: float = (bounds.position[axis] - start[axis]) / d[axis]
		var b: float = (bounds.end[axis] - start[axis]) / d[axis]
		enter = maxf(enter, minf(a, b))
		leave = minf(leave, maxf(a, b))
		if enter > leave:
			return -1.0
	return enter
