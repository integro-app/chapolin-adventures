extends RefCounted

# Base reutilizavel para duelos e chefes. Nao cria arena nem bloqueia fase:
# apenas calcula fases e enquadramento. Cada fase decide se o encontro sera
# integrado ao platforming ou se fara uma transicao para arena dedicada.

static func health_ratio(current_health: int, max_health: int) -> float:
	return clampf(float(current_health) / maxf(1.0, float(max_health)), 0.0, 1.0)

static func phase_from_thresholds(current_health: int, max_health: int, thresholds: Array) -> int:
	var ratio := health_ratio(current_health, max_health)
	var phase := 1
	for threshold_variant in thresholds:
		var threshold := float(threshold_variant)
		if ratio <= threshold:
			phase += 1
	return phase

static func duel_camera_x(
	hero_x: float,
	opponent_x: float,
	screen_width: float,
	world_width: float,
	bias_x: float = 0.0
) -> float:
	var center := (hero_x + opponent_x) * 0.5 + bias_x
	return clampf(center - screen_width * 0.5, 0.0, maxf(0.0, world_width - screen_width))

static func phase_changed(previous_phase: int, current_phase: int) -> bool:
	return current_phase > previous_phase
