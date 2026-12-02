extends RefCounted
# CA-ART-LIGHT-001. Passes raster leves de CanvasItem, sem mudar o material
# do heroi, fisica, colisoes ou estado do jogo.
const ATLAS = preload("res://assets/stage/ca_art_light_001/lighting.webp")
const REGIONS := {
	"fixture": Rect2(0, 0, 96, 96),
	"beam": Rect2(96, 0, 160, 256),
	"glow": Rect2(256, 0, 128, 128),
	"shadow": Rect2(256, 128, 128, 32),
	"spark": Rect2(384, 0, 64, 64)
}
const ACT_STARTS := [0.0, 860.0, 2040.0, 3320.0]
const WARM := Color("#ffc071")
const COOL := Color("#a5caff")
const ROSE := Color("#f7a6cc")
const AMBER := Color("#ffc35b")
const LIGHT_COLORS := [WARM, COOL, ROSE, AMBER]
# X, fonte Y, largura do feixe, comprimento. Cada ala tem seu proprio ritmo.
const LAMPS := [
	Vector4(130, 51, 190, 246), Vector4(385, 55, 160, 242),
	Vector4(710, 52, 190, 245), Vector4(960, 50, 170, 245),
	Vector4(1265, 54, 170, 242), Vector4(1515, 49, 190, 248),
	Vector4(1710, 55, 120, 241), Vector4(2100, 51, 205, 246),
	Vector4(2440, 50, 160, 246), Vector4(2780, 54, 180, 242),
	Vector4(2990, 51, 142, 246), Vector4(3445, 50, 190, 246),
	Vector4(3725, 49, 180, 248), Vector4(4090, 53, 210, 244),
	Vector4(4370, 51, 180, 246), Vector4(4625, 49, 210, 248)
]
const GOLD := Color("#ffcf65")
const READY := Color("#a6efb1")
const WARN := Color("#f6a26c")

static func region(key: String) -> Rect2:
	return REGIONS.get(key, Rect2())

static func act_at(x: float) -> int:
	var result := 0
	for i in range(ACT_STARTS.size()):
		if x >= float(ACT_STARTS[i]):
			result = i
	return result

static func color_at(x: float) -> Color:
	return LIGHT_COLORS[act_at(x)]

static func intensity(elapsed: float, lamp_seed: float) -> float:
	# Pulso continuo, sem estrobo ou aleatoriedade por quadro.
	return 0.94 + 0.035 * sin(elapsed * 1.35 + lamp_seed * 0.019) + 0.025 * sin(elapsed * 2.6 + lamp_seed * 0.031)

static func visible(x: float, half_width: float, camera_x: float, view_width: float) -> bool:
	return x + half_width >= camera_x - 220.0 and x - half_width <= camera_x + view_width + 220.0

static func tinted(color: Color, alpha: float) -> Color:
	return Color(color.r, color.g, color.b, clampf(alpha, 0.0, 1.0))

static func draw_piece(canvas: CanvasItem, key: String, dest: Rect2, tint: Color = Color.WHITE) -> void:
	if dest.size.x <= 0.0 or dest.size.y <= 0.0:
		return
	var src: Rect2 = region(key)
	if src.size.x > 0.0:
		canvas.draw_texture_rect_region(ATLAS, dest, src, tint, false, true)

static func draw_glow(canvas: CanvasItem, center: Vector2, diameter: float, color: Color, opacity: float) -> void:
	draw_piece(canvas, "glow", Rect2(center - Vector2.ONE * diameter * 0.5, Vector2.ONE * diameter), tinted(color, opacity))

static func draw_spark(canvas: CanvasItem, center: Vector2, size: float, color: Color, opacity: float) -> void:
	draw_piece(canvas, "spark", Rect2(center - Vector2.ONE * size * 0.5, Vector2.ONE * size), tinted(color, opacity))

static func draw_shadow(canvas: CanvasItem, feet: Vector2, width: float, height: float = 8.0, opacity: float = 0.6) -> void:
	draw_piece(canvas, "shadow", Rect2(feet - Vector2(width * 0.5, height * 0.5), Vector2(width, height)), Color(0.045, 0.028, 0.065, clampf(opacity, 0.0, 1.0)))

static func draw_collectible(canvas: CanvasItem, center: Vector2, color: Color, elapsed: float, diameter: float = 38.0) -> void:
	var phase: float = elapsed * 2.1 + center.x * 0.027
	var pulse: float = 0.74 + sin(phase) * 0.16
	draw_glow(canvas, center, diameter, color, pulse * 0.45)
	var sparkle: float = maxf(0.0, sin(phase * 0.79))
	if sparkle > 0.62:
		draw_spark(canvas, center + Vector2(8.0, -10.0), 12.0, color, (sparkle - 0.62) * 2.0)

static func draw_studio_lights(canvas: CanvasItem, camera_x: float, view_width: float, elapsed: float) -> void:
	for lamp in LAMPS:
		var x: float = lamp.x
		var y: float = lamp.y
		var width: float = lamp.z
		var length: float = lamp.w
		if not visible(x, width * 0.5, camera_x, view_width):
			continue
		var color: Color = color_at(x)
		var pulse: float = intensity(elapsed, x)
		# Luz atras do plano funcional, da boca do refletor ate o piso.
		draw_piece(canvas, "beam", Rect2(x - width * 0.5, y, width, length), tinted(color, 0.63 * pulse))
		draw_glow(canvas, Vector2(x, y + 10.0), 76.0, color, 0.52 * pulse)
		# Poeira cenografica dentro do cone, pequena e de baixo contraste.
		for i in range(7):
			var t: float = fposmod(float(i) * 0.143 + elapsed * (0.015 + float(i % 3) * 0.004), 1.0)
			var spread: float = (0.5 + t * 0.5) * width * 0.31
			var px: float = x + sin(float(i) * 2.37 + elapsed * 0.42) * spread * t
			var py: float = y + t * length * 0.9
			canvas.draw_circle(Vector2(roundf(px), roundf(py)), 0.7 if i % 3 else 1.0, tinted(color, 0.26 * sin(t * PI)))
		# Fixado no trilho superior. Arte recortada da folha oficial.
		draw_piece(canvas, "fixture", Rect2(x - 34.0, y - 41.0, 68.0, 68.0))

static func clipped_region(source: Rect2, full_dest: Rect2, clip: Rect2) -> Rect2:
	if full_dest.size.x <= 0.0 or full_dest.size.y <= 0.0 or not full_dest.intersects(clip):
		return Rect2()
	var area: Rect2 = full_dest.intersection(clip)
	var ratio: Vector2 = source.size / full_dest.size
	return Rect2(source.position + (area.position - full_dest.position) * ratio, area.size * ratio)

static func draw_surface_lights(canvas: CanvasItem, surfaces: Array[Rect2], camera_x: float, view_width: float, elapsed: float) -> void:
	for lamp in LAMPS:
		var x: float = lamp.x
		if not visible(x, 100.0, camera_x, view_width):
			continue
		for surface in surfaces:
			# Manchas de luz restritas a materia solida, nao desenham travessia.
			var full := Rect2(x - 88.0, surface.position.y - 8.0, 176.0, 32.0)
			var area: Rect2 = full.intersection(surface)
			if area.size.x <= 0.0 or area.size.y <= 0.0:
				continue
			var src: Rect2 = clipped_region(region("glow"), full, surface)
			canvas.draw_texture_rect_region(ATLAS, area, src, tinted(color_at(x), 0.27 * intensity(elapsed, x)), false, true)

static func draw_vignette(canvas: CanvasItem, size: Vector2) -> void:
	# Margens suaves, nenhuma camada sobre HUD. Gradiente em 12 tiras finas.
	for i in range(12):
		var alpha: float = 0.10 * (1.0 - float(i) / 12.0)
		var color := Color(0.022, 0.018, 0.052, alpha)
		canvas.draw_rect(Rect2(float(i), 0.0, 1.0, size.y), color)
		canvas.draw_rect(Rect2(size.x - float(i) - 1.0, 0.0, 1.0, size.y), color)
		canvas.draw_rect(Rect2(0.0, size.y - float(i) - 1.0, size.x, 1.0), color)
