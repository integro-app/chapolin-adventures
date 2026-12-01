extends RefCounted

# CA-CP-LOVE-002: beijo sincronizado com CA-HERO-LOVE-001, somente visual.
const HOLD_SECONDS := 0.28
const HERO_DURATION := 0.80
const KISS_AT := 0.30
const DURATION := KISS_AT + HERO_DURATION
const GIRL_FRAMES := 6
const GIRL_CELL := Vector2(144.0, 128.0)
const GIRL_ANCHOR := Vector2(72.0, 122.0)
const GIRL_BODY_HEIGHT := 116.0

static func elapsed(remaining: float) -> float:
	return clampf(DURATION - remaining, 0.0, DURATION)

static func girl_frame(time: float) -> int:
	if time < 0.10:
		return 0
	if time < 0.20:
		return 1
	if time < KISS_AT:
		return 2
	if time < 0.42:
		return 3
	if time < 0.55:
		return 4
	return 5

static func hero_frame(time: float) -> int:
	if time < KISS_AT:
		return -1
	return clampi(int(floor((time - KISS_AT) * 10.0)), 0, 7)

# Os pes da mocinha permanecem no checkpoint. A inclinacao ja esta
# desenhada nos seis quadros; nao deslocar o ator na direcao oposta ao heroi.
static func girl_feet(mark: Vector2) -> Vector2:
	return mark + Vector2(0.0, -1.0)

static func girl_rect(feet: Vector2, height: float) -> Rect2:
	var scale_factor: float = height / GIRL_BODY_HEIGHT
	return Rect2(feet - GIRL_ANCHOR * scale_factor, GIRL_CELL * scale_factor)

static func girl_source(time: float, direction: float) -> Rect2:
	var frame: int = girl_frame(time)
	if direction < 0.0:
		frame = GIRL_FRAMES - 1 - frame
	return Rect2(Vector2(float(frame) * GIRL_CELL.x, 0.0), GIRL_CELL)

const RADIUS_X := 22.0
const RADIUS_Y := 7.0
const STILL_SPEED := 8.0

static func advance(state: Dictionary, nearby: int, eligible: bool, delta: float) -> Dictionary:
	var visit: int = int(state.get("visit", -1))
	var hold: float = float(state.get("hold", 0.0))
	var played: bool = bool(state.get("played", false))
	var remaining: float = float(state.get("remaining", 0.0))
	if nearby != visit:
		visit = nearby
		hold = 0.0
		played = false
		remaining = 0.0
	if nearby < 0 or not eligible:
		return {"visit": visit, "hold": 0.0, "played": played, "remaining": 0.0}
	if remaining > 0.0:
		remaining = maxf(0.0, remaining - delta)
	elif not played:
		hold += delta
		if hold >= HOLD_SECONDS:
			played = true
			remaining = DURATION
	return {"visit": visit, "hold": hold, "played": played, "remaining": remaining}
