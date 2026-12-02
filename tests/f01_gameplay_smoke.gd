extends SceneTree
const Stage = preload("res://scripts/stage_test.gd")
const Impulse = preload("res://scripts/platform_impulse.gd")
func _initialize() -> void:
	var errors: Array[String] = []
	var pads := Stage.impulse_pads()
	var platforms := Stage.platforms()
	# Continuous ballistic reference, not a substitute for input/playtesting.
	for route in Stage.bonus_routes():
		var pad: Dictionary = pads[int(route["pad"])]
		var launch: Rect2 = pad["rect"]
		var target: Rect2 = platforms[int(route["platform"])]
		var v: float = -Impulse.launch_speed(pad)
		var discriminant: float = v*v-2.0*900.0*(launch.position.y-target.position.y)
		if discriminant <= 0.0:
			errors.append("Bonus unreachable vertically")
			continue
		var time: float = (v+sqrt(discriminant))/900.0
		var x: float = launch.get_center().x+190.0*time
		if x < target.position.x or x > target.end.x:
			errors.append("Bonus outside theoretical landing")
		var safe := false
		for floor in Stage.ground():
			if target.position.x >= floor.position.x and target.end.x <= floor.end.x:
				safe = true
		if not safe:
			errors.append("Bonus above unsafe floor")
	if Stage.enemy_types().size() != 4 or Stage.golden_hearts().size() != 39 or Stage.medals().size() != 6 or Stage.secret_rewards().size() != 2:
		errors.append("Save index counts changed")
	for patrol in Stage.enemy_patrols():
		var supported := false
		for surface in Stage.ground()+platforms:
			if absf(surface.position.y-patrol.z)<0.01 and patrol.x>=surface.position.x and patrol.y<=surface.end.x:
				supported = true
		if not supported:
			errors.append("Patrol without support")
	for error in errors:
		push_error(error)
	print("CA-F01-GAMEPLAY-001: ", "OK" if errors.is_empty() else "FALHA")
	quit(0 if errors.is_empty() else 1)
