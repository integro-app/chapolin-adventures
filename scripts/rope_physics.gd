extends RefCounted
# CA-PHYS-ROPE-001: pendulo arcade em coordenadas de mundo, radianos e px/s.
const MAX_ANGLE := 1.15
const MAX_TANGENT_SPEED := 420.0
const MAX_OMEGA := 5.0
const GRAVITY := 900.0
const DRIVE := 9.2
const HELD_DAMPING := 0.48
const FREE_DAMPING := 1.25
const LAUNCH_GAIN := 1.22
const LAUNCH_BOOST := 185.0
const LAUNCH_MAX_X := 460.0

static func direction(angle: float) -> Vector2:
	return Vector2(sin(angle), cos(angle))

static func tangent(angle: float) -> Vector2:
	return Vector2(cos(angle), -sin(angle))

static func bounded_omega(omega: float, radius: float) -> float:
	var limit := minf(MAX_OMEGA, MAX_TANGENT_SPEED / maxf(radius, 1.0))
	return clampf(omega, -limit, limit)

static func capture_omega(incoming: Vector2, angle: float, radius: float, free_omega: float) -> float:
	# O contato absorve a componente radial; conserva quase todo o impulso tangencial.
	var speed := incoming.dot(tangent(angle))
	return bounded_omega(0.88 * speed / maxf(radius, 1.0) + 0.12 * free_omega, radius)

static func change_grip(omega: float, old_radius: float, new_radius: float) -> float:
	# Conserva momento angular ao subir/descer, limitado para evitar catapultas.
	var ratio := old_radius / maxf(new_radius, 1.0)
	return bounded_omega(omega * ratio * ratio, new_radius)

static func step(state: Vector2, radius: float, axis: float, delta: float, held: bool) -> Vector2:
	var angle := state.x
	var omega := state.y
	# Subpassos deixam a resposta consistente em dispositivos com FPS diferentes.
	var count := maxi(1, ceili(delta * 120.0))
	var dt := delta / float(count)
	var gravity_rate := GRAVITY / maxf(radius, 24.0)
	var damping := HELD_DAMPING if held else FREE_DAMPING
	for i in range(count):
		var drive := clampf(axis, -1.0, 1.0) * DRIVE if held else 0.0
		omega += (-sin(angle) * gravity_rate + drive) * dt
		omega = bounded_omega(omega * exp(-damping * dt), radius)
		angle += omega * dt
		if absf(angle) > MAX_ANGLE:
			angle = clampf(angle, -MAX_ANGLE, MAX_ANGLE)
			if angle * omega > 0.0:
				omega *= -0.12
	if not held and absf(angle) < 0.004 and absf(omega) < 0.015:
		return Vector2.ZERO
	return Vector2(angle, omega)

static func launch(angle: float, omega: float, radius: float, radial_speed: float = 0.0) -> Vector2:
	var velocity := tangent(angle) * omega * radius * LAUNCH_GAIN + direction(angle) * radial_speed
	velocity.x = clampf(velocity.x, -LAUNCH_MAX_X, LAUNCH_MAX_X)
	velocity.y = clampf(velocity.y - LAUNCH_BOOST, -390.0, -85.0)
	return velocity
