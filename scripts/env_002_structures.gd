extends RefCounted
# CA-ENV-002 — experimental reusable surfaces. World units match the tutorial.
const SCAFFOLD := Rect2(205, 246, 46, 5)
const BRIDGE := Rect2(520, 300, 110, 5)
const BREAKABLE := Rect2(365, 246, 48, 6)
const ELEVATOR_X := 678.0
const ELEVATOR_WIDTH := 44.0
const ELEVATOR_BOTTOM := 300.0
const ELEVATOR_TOP := 232.0
const ELEVATOR_SPEED := 32.0
const BREAK_DELAY := 0.65
const DEBRIS_DURATION := 0.45
const END_WAIT := 1.2
var break_clock := -1.0
var debris_clock := 0.0
var broken := false
var lift_y := ELEVATOR_BOTTOM
var lift_dir := -1.0
var lift_wait := END_WAIT

func reset() -> void:
	break_clock = -1.0
	debris_clock = 0.0
	broken = false
	lift_y = ELEVATOR_BOTTOM
	lift_dir = -1.0
	lift_wait = END_WAIT

func elevator() -> Rect2:
	return Rect2(ELEVATOR_X, lift_y, ELEVATOR_WIDTH, 5.0)

func surfaces() -> Array[Rect2]:
	var result: Array[Rect2] = [SCAFFOLD, BRIDGE, elevator()]
	if not broken:
		result.append(BREAKABLE)
	return result

func tick(delta: float, on_breakable: bool) -> float:
	# Once cracked, the platform breaks even if the player jumps away.
	debris_clock = maxf(0.0, debris_clock - delta)
	if not broken:
		if break_clock < 0.0 and on_breakable:
			break_clock = 0.0
		if break_clock >= 0.0:
			break_clock += delta
			if break_clock >= BREAK_DELAY:
				broken = true
				debris_clock = DEBRIS_DURATION
	var old_y := lift_y
	if lift_wait > 0.0:
		lift_wait = maxf(0.0, lift_wait - delta)
		return 0.0
	lift_y = clampf(lift_y + lift_dir * ELEVATOR_SPEED * delta, ELEVATOR_TOP, ELEVATOR_BOTTOM)
	if lift_y <= ELEVATOR_TOP or lift_y >= ELEVATOR_BOTTOM:
		lift_dir = -lift_dir
		lift_wait = END_WAIT
	return lift_y - old_y
