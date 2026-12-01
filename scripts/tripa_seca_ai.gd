extends RefCounted

# CA-CHAR-001: locomocao sem ataque corpo a corpo. O ataque de revolver
# sera implementado quando as artes especificas estiverem aprovadas.
const PATROL_PAUSE := 0.8

static func step(x: float, facing: float, state: String, age: float, dx: float, sees_hero: bool, patrol: Vector3, profile: Dictionary, chase_mult: float, delta: float) -> Dictionary:
	var direction: float = 1.0 if facing >= 0.0 else -1.0
	var next_state: String = "walk"
	var speed: float = float(profile.get("walk_speed", 46.0))
	var preferred: float = float(profile.get("preferred_range", 74.0))
	var retreat: float = float(profile.get("retreat_range", 40.0))
	if sees_hero:
		var hero_direction: float = 1.0 if dx >= 0.0 else -1.0
		if absf(dx) < retreat:
			direction = -hero_direction
			speed = float(profile.get("retreat_speed", 52.0))
		elif absf(dx) <= preferred:
			return {"x": x, "direction": hero_direction, "state": "idle"}
		else:
			direction = hero_direction
			next_state = "run" if absf(dx) > preferred + 12.0 else "walk"
			if next_state == "run":
				speed = float(profile.get("chase_speed", 102.0)) * chase_mult
		var next_x: float = clampf(x + direction * speed * delta, patrol.x, patrol.y)
		if is_equal_approx(next_x, x):
			return {"x": x, "direction": hero_direction, "state": "idle"}
		return {"x": next_x, "direction": direction, "state": next_state}
	# Retoma a patrulha ao perder o Chapolin de vista. Pausa em cada extremo.
	if x <= patrol.x + 0.1:
		direction = 1.0
	elif x >= patrol.y - 0.1:
		direction = -1.0
	if state == "idle" and age < PATROL_PAUSE:
		return {"x": x, "direction": direction, "state": "idle"}
	var patrol_x: float = clampf(x + direction * speed * delta, patrol.x, patrol.y)
	if patrol_x <= patrol.x or patrol_x >= patrol.y:
		return {"x": patrol_x, "direction": -direction, "state": "idle"}
	return {"x": patrol_x, "direction": direction, "state": "walk"}
