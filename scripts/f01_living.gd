extends RefCounted
# CA-F01-LIVING-001: deterministic ambient motion, no physics, timers or nodes.
# Each object has its own phase; quantized offsets preserve pixel-art edges.
static func sway(time: float, seed: float, amplitude: float, speed: float) -> float:
	return roundf(sin(time * speed + seed) * amplitude)

static func shutter_open(time: float, seed: float, near_hero: bool) -> float:
	var cycle: float = fposmod(time + seed, 12.0)
	var opening: float = smoothstep(1.0, 2.2, cycle) * (1.0 - smoothstep(7.0, 8.2, cycle))
	return maxf(opening, 0.75 if near_hero else 0.0)

static func worker_look(hero_x: float, worker_x: float, time: float, index: int) -> float:
	if absf(hero_x - worker_x) < 155.0:
		return -1.0 if hero_x < worker_x else 1.0
	return -1.0 if sin(time * 0.43 + float(index) * 2.0) < 0.0 else 1.0

static func lamp_pulse(time: float, seed: float) -> float:
	return 0.69 + 0.04 * sin(time * 1.1 + seed) + 0.015 * sin(time * 2.3 + seed * 0.7)
