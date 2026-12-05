extends RefCounted
const BootTexture = preload("res://scripts/safe_texture.gd")
# CA-FINAL-ENV-001: somente desenho. Sem colisores, input ou estado de jogo.
static var FLOOR: Texture2D = BootTexture.load_or_placeholder("res://assets/stage/ca_final_env_001/floor_atlas.svg",Vector2i(384,60))
static var DECK: Texture2D = BootTexture.load_or_placeholder("res://assets/stage/ca_final_env_001/deck_atlas.svg",Vector2i(384,18))
static var PROPS: Texture2D = BootTexture.load_or_placeholder("res://assets/stage/ca_final_env_001/props_atlas.svg",Vector2i(240,64))
static var CRATE: Texture2D = BootTexture.load_or_placeholder("res://assets/stage/ca_final_env_001/crate.svg",Vector2i(36,36))
static var FRAGILE: Texture2D = BootTexture.load_or_placeholder("res://assets/stage/ca_final_env_001/fragile.svg",Vector2i(22,44))
static var FLOOR_VARIANTS: Texture2D = BootTexture.load_or_placeholder("res://assets/stage/ca_final_env_001a/floor_variants.svg",Vector2i(1152,60))
static var DECK_VARIANTS: Texture2D = BootTexture.load_or_placeholder("res://assets/stage/ca_final_env_001a/platform_variants.svg",Vector2i(1152,18))
static var HORIZON: Texture2D = BootTexture.load_or_placeholder("res://assets/stage/ca_final_env_001a/horizon.svg",Vector2i(2048,120))
static var CITY_STRIP: Texture2D = BootTexture.load_or_placeholder("res://assets/stage/ca_final_env_001a/city_strip.svg",Vector2i(3072,190))
static var DRESSING_V2: Texture2D = BootTexture.load_or_placeholder("res://assets/stage/ca_final_env_001a/dressing.svg",Vector2i(512,96))
static var EXIT: Texture2D = BootTexture.load_or_placeholder("res://assets/stage/ca_final_env_001a/exit_atlas.svg",Vector2i(130,100))
static var GLOW: Texture2D = BootTexture.load_or_placeholder("res://assets/stage/ca_final_env_001a/lamp_glow.svg",Vector2i(128,128))
static var CONTACT_SHADOW: Texture2D = BootTexture.load_or_placeholder("res://assets/stage/ca_final_env_001a/contact_shadow.svg",Vector2i(128,32))
const TILE_WIDTH := 96.0
const ARCHITECTURE := [
	Vector3(112, 0, 1.0), Vector3(320, 2, 0.86), Vector3(440, 1, 0.95),
	Vector3(705, 3, 0.86), Vector3(980, 0, 1.05), Vector3(1154, 2, 0.92),
	Vector3(1405, 5, 0.90), Vector3(1590, 4, 0.98), Vector3(1735, 6, 0.94),
	Vector3(2245, 0, 0.95), Vector3(2435, 5, 0.95), Vector3(2565, 4, 0.88),
	Vector3(2820, 7, 0.92), Vector3(3015, 6, 0.90),
	Vector3(3400, 3, 0.9), Vector3(3690, 0, 1.02), Vector3(3915, 2, 0.96),
	Vector3(4105, 7, 0.98), Vector3(4365, 1, 1.02), Vector3(4510, 6, 0.95)
]
const LAMPS := [260.0, 690.0, 1055.0, 1535.0, 1750.0, 2155.0, 2515.0, 2905.0, 3375.0, 3715.0, 4160.0, 4560.0]
const ACT_STARTS := [0.0, 860.0, 2040.0, 3320.0]
# x, tipo, escala. Aderecos baixos em contraste, atras do plano jogavel.
const DRESSING := [
	Vector3(185, 0, 1.45), Vector3(355, 1, 1.08),
	Vector3(680, 4, 1.02), Vector3(1010, 0, 1.40),
	Vector3(1325, 3, 1.10), Vector3(1495, 4, 1.00),
	Vector3(2068, 0, 1.35), Vector3(2418, 2, 1.03),
	Vector3(2598, 3, 1.12), Vector3(2840, 0, 1.40),
	Vector3(3355, 4, 1.08), Vector3(3668, 1, 1.10),
	Vector3(4050, 0, 1.35), Vector3(4580, 3, 1.10)
]

static func act_at(x: float) -> int:
	var index := 0
	for i in range(ACT_STARTS.size()):
		if x >= float(ACT_STARTS[i]):
			index = i
	return index

static func tile_source(index: int, width: float, floor_tile: bool) -> Rect2:
	return Rect2(float(clampi(index, 0, 3)) * TILE_WIDTH, 0.0, clampf(width, 0.0, TILE_WIDTH), 60.0 if floor_tile else 18.0)

static func draw_surface(canvas: CanvasItem, surface: Rect2, floor_tile: bool, camera_x: float, view_width: float) -> void:
	var tex: Texture2D = FLOOR_VARIANTS if floor_tile else DECK_VARIANTS
	var left: float = maxf(surface.position.x, camera_x - 240.0)
	var right: float = minf(surface.end.x, camera_x + view_width + 240.0)
	if right <= left:
		return
	var offset: float = floorf((left - surface.position.x) / TILE_WIDTH) * TILE_WIDTH
	while surface.position.x + offset < right:
		var width: float = minf(TILE_WIDTH, surface.size.x - offset)
		var x: float = surface.position.x + offset
		var source: Rect2 = variant_source(act_at(x + width * 0.5), floori(x / TILE_WIDTH), width, floor_tile)
		var dest := Rect2(x, surface.position.y, width, surface.size.y)
		canvas.draw_texture_rect_region(tex, dest, source, Color.WHITE, false, true)
		offset += TILE_WIDTH
	# Topo continuo exatamente no limite de colisao; nada cobre o vao.
	canvas.draw_line(Vector2(left, surface.position.y), Vector2(right, surface.position.y), Color("#e1c19a"), 1.0)

static func draw_dressing(canvas: CanvasItem, camera_x: float, view_width: float) -> void:
	for prop in DRESSING:
		var scale_factor: float = prop.z
		var size := Vector2(48.0, 64.0) * scale_factor
		if prop.x + size.x < camera_x - 240.0 or prop.x - size.x > camera_x + view_width + 240.0:
			continue
		var dest := Rect2(roundf(prop.x - size.x * 0.5), roundf(300.0 - size.y), size.x, size.y)
		var src := Rect2(prop.y * 48.0, 0.0, 48.0, 64.0)
		canvas.draw_texture_rect_region(PROPS, dest, src, Color(0.79, 0.77, 0.83, 0.78), false, true)

static func draw_crate(canvas: CanvasItem, block: Rect2) -> void:
	canvas.draw_texture_rect(CRATE, block, false)

static func draw_fragile(canvas: CanvasItem, wall: Rect2) -> void:
	canvas.draw_texture_rect(FRAGILE, wall, false)

# Three variants per act, deterministic in world coordinates (no frame flicker).
static func variant_source(act: int, tile_index: int, width: float, floor_tile: bool) -> Rect2:
	var variant: int = posmod(tile_index * 7 + floori(float(tile_index) / 3.0), 3)
	return Rect2(float(clampi(act, 0, 3) * 3 + variant) * TILE_WIDTH, 0.0, clampf(width, 0.0, TILE_WIDTH), 60.0 if floor_tile else 18.0)

static func draw_architecture(canvas: CanvasItem, camera_x: float, view_width: float) -> void:
	for item in ARCHITECTURE:
		var size := Vector2(64.0, 96.0) * float(item.z)
		if item.x + size.x < camera_x - 240.0 or item.x - size.x > camera_x + view_width + 240.0:
			continue
		var dest := Rect2(Vector2(roundf(item.x - size.x * 0.5), roundf(300.0 - size.y)), size)
		var src := Rect2(item.y * 64.0, 0.0, 64.0, 96.0)
		canvas.draw_texture_rect_region(DRESSING_V2, dest, src, Color(0.81, 0.79, 0.86, 0.76), false, true)

static func draw_lighting(canvas: CanvasItem, camera_x: float, view_width: float, elapsed: float) -> void:
	for x_value in LAMPS:
		var x: float = float(x_value)
		if x + 144.0 < camera_x - 240.0 or x - 144.0 > camera_x + view_width + 240.0:
			continue
		var pulse: float = 0.91 + 0.06 * sin(elapsed * 0.7 + x * 0.009)
		var tint := Color(1.0, 0.91, 0.81, pulse)
		if act_at(x) == 2:
			tint = Color(0.66, 0.86, 1.0, pulse * 0.83)
		canvas.draw_texture_rect(GLOW, Rect2(x - 92.0, 36.0, 184.0, 238.0), false, tint)

static func draw_contact(canvas: CanvasItem, feet: Vector2, width: float, opacity: float = 1.0) -> void:
	canvas.draw_texture_rect(CONTACT_SHADOW, Rect2(feet.x - width * 0.5, feet.y - 2.0, width, 8.0), false, Color(1.0, 1.0, 1.0, opacity))

static func draw_exit(canvas: CanvasItem, door: Rect2, ready: bool) -> void:
	var src := Rect2(65.0 if ready else 0.0, 0.0, 65.0, 100.0)
	canvas.draw_texture_rect_region(EXIT, door, src, Color.WHITE, false, true)

static func draw_edge_warning(canvas: CanvasItem, edge: float, left_edge: bool, floor_y: float) -> void:
	# All marks are within the solid floor side, never a false bridge.
	var x: float = edge if left_edge else edge - 18.0
	canvas.draw_rect(Rect2(x, floor_y + 4.0, 18.0, 9.0), Color("#46383a"))
	for i in range(3):
		var px: float = x + float(i) * 6.0
		canvas.draw_colored_polygon(PackedVector2Array([Vector2(px, floor_y + 4.0), Vector2(px + 4.0, floor_y + 4.0), Vector2(px + 6.0, floor_y + 13.0), Vector2(px + 2.0, floor_y + 13.0)]), Color("#c69b65"))

static func draw_metal_rim(canvas: CanvasItem, bounds: Rect2) -> void:
	# Contact edge stays exactly at the original collision rectangle.
	canvas.draw_line(bounds.position + Vector2(1.0, 1.0), Vector2(bounds.end.x - 1.0, bounds.position.y + 1.0), Color("#e1c29b"), 1.0)
	for x in [bounds.position.x + 3.0, bounds.end.x - 4.0]:
		canvas.draw_rect(Rect2(float(x), bounds.position.y + 4.0, 2.0, 2.0), Color("#54444a"))

