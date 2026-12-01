extends RefCounted
# CA-FINAL-ENV-001: somente desenho. Sem colisores, input ou estado de jogo.
const FLOOR = preload("res://assets/stage/ca_final_env_001/floor_atlas.svg")
const DECK = preload("res://assets/stage/ca_final_env_001/deck_atlas.svg")
const PROPS = preload("res://assets/stage/ca_final_env_001/props_atlas.svg")
const CRATE = preload("res://assets/stage/ca_final_env_001/crate.svg")
const FRAGILE = preload("res://assets/stage/ca_final_env_001/fragile.svg")
const TILE_WIDTH := 96.0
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
	var tex: Texture2D = FLOOR if floor_tile else DECK
	var left: float = maxf(surface.position.x, camera_x - 240.0)
	var right: float = minf(surface.end.x, camera_x + view_width + 240.0)
	if right <= left:
		return
	var offset: float = floorf((left - surface.position.x) / TILE_WIDTH) * TILE_WIDTH
	while surface.position.x + offset < right:
		var width: float = minf(TILE_WIDTH, surface.size.x - offset)
		var x: float = surface.position.x + offset
		var source: Rect2 = tile_source(act_at(x + width * 0.5), width, floor_tile)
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
