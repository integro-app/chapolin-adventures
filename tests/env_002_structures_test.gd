extends SceneTree
const Structures = preload("res://scripts/env_002_structures.gd")

func _initialize() -> void:
	var s = Structures.new()
	if s.surfaces().size() != 4:
		quit(1)
		return
	s.tick(0.2, true)
	if s.broken or s.break_clock < 0.0:
		quit(2)
		return
	s.tick(0.5, false)
	if not s.broken or s.surfaces().size() != 3 or s.debris_clock <= 0.0:
		quit(3)
		return
	s.reset()
	s.tick(Structures.END_WAIT, false)
	var lift_delta: float = s.tick(0.5, false)
	if lift_delta >= 0.0 or s.lift_y >= Structures.ELEVATOR_BOTTOM:
		quit(4)
		return
	for i in range(1000):
		s.tick(0.05, false)
		if s.lift_y < Structures.ELEVATOR_TOP or s.lift_y > Structures.ELEVATOR_BOTTOM:
			quit(5)
			return
	s.reset()
	if s.broken or s.lift_y != Structures.ELEVATOR_BOTTOM or s.surfaces().size() != 4:
		quit(6)
		return
	print("CA-ENV-002 logic OK")
	quit(0)
