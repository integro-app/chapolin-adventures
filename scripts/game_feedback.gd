extends RefCounted
# Feedback cinematografico de baixo custo para Android.
# Particulas em coordenadas do mundo; nenhuma delas altera fisica ou colisao.
const PARTICLE_LIFETIME := 0.50
const LABEL_LIFETIME := 1.30
const PARTICLE_LIMIT := 80
const LABEL_LIMIT := 4
const TRAIL_LIMIT := 20
const Vfx = preload("res://scripts/premium_vfx.gd")
const VISUAL_LIMIT := 18
var visuals: Array[Dictionary] = []
var mirror_atlas: Texture2D

func prepare_textures() -> void:
	mirror_atlas = Vfx.make_mirror()

var sparks: Array[Dictionary] = []
var labels: Array[Dictionary] = []
var clock := 0.0
var trail_clock := 0.0
var combat_caption := ""
var combat_caption_life := 0.0

func reset() -> void:
	sparks.clear()
	labels.clear()
	visuals.clear()
	clock = 0.0
	trail_clock = 0.0
	clear_combat_caption()

func show_combat_caption(value: String) -> void:
	combat_caption = value
	combat_caption_life = LABEL_LIFETIME

func clear_combat_caption() -> void:
	combat_caption = ""
	combat_caption_life = 0.0

# Poeira de corrida sem alocacao excessiva nem efeito na colisao.
func footstep(origin: Vector2, speed: float, delta: float) -> void:
	trail_clock = maxf(0.0, trail_clock - delta)
	if absf(speed) < 95.0 or trail_clock > 0.0 or sparks.size() >= TRAIL_LIMIT:
		return
	trail_clock = 0.09 if absf(speed) > 220.0 else 0.16
	var direction := signf(speed)
	visual("run", origin + Vector2(-direction * 11.0, -2.0), direction)
	for i in range(2):
		sparks.append({"position": origin + Vector2(-direction * (5.0 + float(i) * 3.0), -2.0), "velocity": Vector2(-direction * (35.0 + float(i) * 12.0), -22.0), "life": 0.25, "color": Color("#b8a38e"), "size": 2.0})

func visual(kind: String, origin: Vector2, direction: float = 1.0, scale_factor: float = 1.0) -> void:
	var data: Dictionary = Vfx.spec(kind)
	if data.is_empty():
		return
	var duration: float = float(data["duration"])
	visuals.append({"kind": kind, "pos": origin, "direction": direction, "scale": clampf(scale_factor, 0.15, 2.0), "life": duration, "duration": duration})
	while visuals.size() > VISUAL_LIMIT:
		visuals.pop_front()

func burst(origin: Vector2, kind: String, text: String = "") -> void:
	# Apenas tipos que correspondem a eventos visuais confirmados.
	match kind:
		"land":
			visual("land", origin)
		"hurt":
			visual("hurt", origin)
		"wood":
			visual("paper", origin)
		"nano":
			visual("nano", origin)
		"medal", "secret":
			visual("medal", origin)
		"pickup":
			visual("heart" if text.contains("CORACAO") else "spark", origin)
		"checkpoint":
			visual("activate" if text == "ATIVADO" else "love", origin)
	var color := Color("#e6cda2")
	match kind:
		"hurt":
			color = Color("#f06d7e")
		"horn":
			color = Color("#87d7ef")
		"nano":
			color = Color("#9cdaa9")
		"medal", "pickup", "checkpoint", "secret":
			color = Color("#ffe097")
		"enemy":
			color = Color("#e8b5a0")
		"wood":
			color = Color("#cf9871")
		"jump", "land", "ledge":
			color = Color("#d6bea5")

	var amount: int = 12 if kind == "checkpoint" or kind == "wood" else 7
	for i in range(amount):
		var angle: float = float(i) * TAU / float(amount) + clock * 0.4
		var strength: float = 53.0 + float(i % 4) * 19.0
		var velocity := Vector2(cos(angle) * strength, sin(angle) * strength - 28.0)
		sparks.append({
			"position": origin,
			"velocity": velocity,
			"life": PARTICLE_LIFETIME,
			"color": color
		})
	while sparks.size() > PARTICLE_LIMIT:
		sparks.pop_front()

	if not text.is_empty():
		labels.append({
			"position": origin + Vector2(0.0, -39.0),
			"life": LABEL_LIFETIME,
			"text": text,
			"color": color
		})
		while labels.size() > LABEL_LIMIT:
			labels.pop_front()

func tick(delta: float) -> void:
	clock += delta
	for i in range(visuals.size() - 1, -1, -1):
		var fx: Dictionary = visuals[i]
		fx["life"] = float(fx["life"]) - delta
		if float(fx["life"]) <= 0.0:
			visuals.remove_at(i)
		else:
			visuals[i] = fx
	combat_caption_life = maxf(0.0, combat_caption_life - delta)
	if combat_caption_life <= 0.0:
		combat_caption = ""
	for i in range(sparks.size() - 1, -1, -1):
		var spark: Dictionary = sparks[i]
		var life: float = float(spark["life"]) - delta
		if life <= 0.0:
			sparks.remove_at(i)
			continue
		var velocity: Vector2 = spark["velocity"]
		spark["position"] = Vector2(spark["position"]) + velocity * delta
		spark["velocity"] = velocity * maxf(0.0, 1.0 - 2.4 * delta) + Vector2(0.0, 140.0 * delta)
		spark["life"] = life
		sparks[i] = spark

	for i in range(labels.size() - 1, -1, -1):
		var msg: Dictionary = labels[i]
		var life: float = float(msg["life"]) - delta
		if life <= 0.0:
			labels.remove_at(i)
			continue
		msg["position"] = Vector2(msg["position"]) + Vector2(0.0, -13.0 * delta)
		msg["life"] = life
		labels[i] = msg

func draw_on(canvas: CanvasItem, camera_x: float = 0.0, view_width: float = 640.0) -> void:
	# So invocar durante Node2D._draw(), depois do personagem.
	for fx in visuals:
		var center: Vector2 = fx["pos"]
		if center.x < camera_x - 220.0 or center.x > camera_x + view_width + 220.0:
			continue
		var progress: float = 1.0 - float(fx["life"]) / maxf(0.001, float(fx["duration"]))
		var mirror: Texture2D = null
		if float(fx["direction"]) < 0.0:
			mirror = mirror_atlas
		Vfx.draw_effect(canvas, String(fx["kind"]), center, progress, float(fx["scale"]), mirror)
	for spark in sparks:
		var pos: Vector2 = spark["position"]
		var tint: Color = spark["color"]
		var alpha: float = clampf(float(spark["life"]) / PARTICLE_LIFETIME, 0.0, 1.0)
		var size := float(spark.get("size", 4.0))
		if pos.x >= camera_x - 220.0 and pos.x <= camera_x + view_width + 220.0:
			canvas.draw_rect(Rect2(pos.round() - Vector2.ONE * size * 0.5, Vector2.ONE * size), Color(tint.r, tint.g, tint.b, alpha * 0.58))

	for msg in labels:
		var pos: Vector2 = msg["position"]
		var caption: String = msg["text"]
		var tint: Color = msg["color"]
		var alpha: float = clampf(float(msg["life"]) / LABEL_LIFETIME, 0.0, 1.0)
		var width: float = maxf(58.0, ThemeDB.fallback_font.get_string_size(caption, HORIZONTAL_ALIGNMENT_LEFT, -1, 11).x + 16.0)
		canvas.draw_rect(Rect2(pos.x - width * 0.5, pos.y - 18.0, width, 23.0), Color(0.07, 0.08, 0.15, alpha * 0.83))
		canvas.draw_rect(Rect2(pos.x - width * 0.5, pos.y - 18.0, 3.0, 23.0), Color(tint.r, tint.g, tint.b, alpha))
		canvas.draw_string(ThemeDB.fallback_font, Vector2(pos.x - width * 0.5 + 8.0, pos.y - 3.0), caption, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color(1.0, 0.96, 0.87, alpha))
