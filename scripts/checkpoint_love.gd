extends RefCounted

# CA-HERO-LOVE-001: visual apenas; nunca modifica controles, fisica ou save.
const HOLD_SECONDS := 0.28
const DURATION := 0.80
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
