extends RefCounted
# CA-ART-TILE-001: raster original recortado da prancha aprovada.
# Renderizacao independente de fisica, inputs e save.
const ATLAS = preload("res://assets/stage/ca_art_tile_001/atlas.webp")
const PANORAMA_PATH := "res://assets/stage/ca_art_tile_001/panorama.webp"
const REGIONS := {
	"floor_a": Rect2(2, 2, 78, 103),
	"floor_b": Rect2(84, 2, 74, 103),
	"floor_c": Rect2(162, 2, 73, 103),
	"floor_d": Rect2(239, 2, 37, 103),
	"floor_e": Rect2(280, 2, 45, 103),
	"floor_short_a": Rect2(329, 2, 72, 57),
	"floor_short_b": Rect2(405, 2, 70, 57),
	"floor_short_c": Rect2(479, 2, 49, 57),
	"deck_a": Rect2(532, 2, 127, 18),
	"deck_b": Rect2(663, 2, 108, 18),
	"deck_c": Rect2(775, 2, 138, 20),
	"deck_d": Rect2(917, 2, 101, 21),
	"support": Rect2(2, 109, 72, 172),
	"platform_full": Rect2(78, 109, 130, 57),
	"wall": Rect2(212, 109, 106, 123),
	"crate": Rect2(322, 109, 64, 61),
	"metal_case": Rect2(390, 109, 60, 54),
	"ch_box": Rect2(454, 109, 64, 54),
	"fragile": Rect2(522, 109, 57, 51),
	"facade_window": Rect2(583, 109, 139, 179),
	"facade_door": Rect2(726, 109, 103, 170),
	"facade_arch": Rect2(833, 109, 127, 178),
	"camera": Rect2(2, 292, 73, 115),
	"spotlight": Rect2(79, 292, 82, 109),
	"cases": Rect2(165, 292, 88, 83),
	"chair": Rect2(257, 292, 70, 98),
	"ladder": Rect2(331, 292, 47, 122),
	"barrel": Rect2(382, 292, 55, 62),
	"plant": Rect2(441, 292, 75, 90),
	"plant_small": Rect2(520, 292, 42, 81),
	"sign": Rect2(566, 292, 167, 120),
	"clothesline": Rect2(737, 292, 253, 129),
	"trash": Rect2(2, 425, 40, 44),
	"bucket": Rect2(46, 425, 31, 33),
	"window_blue": Rect2(81, 425, 73, 101),
	"window_green": Rect2(158, 425, 89, 90),
	"window_arch": Rect2(251, 425, 60, 91),
	"door": Rect2(315, 425, 96, 124),
	"wood_door": Rect2(415, 425, 79, 113),
	"rig": Rect2(498, 425, 198, 24),
	"suspended": Rect2(700, 425, 74, 40),
	"moving_deck": Rect2(778, 425, 193, 25),
	"pressure": Rect2(2, 553, 75, 45),
	"chain": Rect2(81, 553, 50, 120),
	"broken": Rect2(135, 553, 97, 62),
	"spikes": Rect2(236, 553, 131, 47),
	"saw": Rect2(371, 553, 131, 44),
	"floor_edge": Rect2(506, 553, 48, 57),
	"dust": Rect2(558, 553, 84, 47),
	"debris": Rect2(646, 553, 66, 68),
	"smoke": Rect2(716, 553, 65, 65),
	"spark": Rect2(785, 553, 75, 58),
	"heart": Rect2(864, 553, 71, 74),
}
const FLOORS := ["floor_a", "floor_b", "floor_c", "floor_d", "floor_e", "floor_short_a", "floor_short_b", "floor_short_c"]
const DECKS := ["deck_a", "deck_b", "deck_c", "deck_d"]
# x, base y, altura, sprite. Cenario no plano traseiro; nao cria colisao.
const SET_PIECES := [
	[95.0, 220.0, 106.0, "sign"], [285.0, 300.0, 180.0, "facade_window"],
	[425.0, 300.0, 155.0, "facade_door"], [692.0, 300.0, 169.0, "facade_arch"],
	[895.0, 300.0, 156.0, "wall"], [1145.0, 300.0, 180.0, "facade_window"],
	[1330.0, 300.0, 165.0, "facade_door"], [1600.0, 300.0, 162.0, "facade_arch"],
	[1740.0, 300.0, 134.0, "wall"], [2080.0, 300.0, 154.0, "facade_door"],
	[2300.0, 300.0, 180.0, "facade_window"], [2525.0, 300.0, 154.0, "wall"],
	[2730.0, 300.0, 175.0, "facade_arch"], [2910.0, 300.0, 158.0, "facade_door"],
	[3020.0, 300.0, 140.0, "wall"], [3390.0, 300.0, 175.0, "facade_window"],
	[3660.0, 300.0, 181.0, "facade_arch"], [3900.0, 300.0, 165.0, "facade_door"],
	[4100.0, 300.0, 181.0, "facade_window"], [4400.0, 300.0, 184.0, "facade_arch"],
	[4580.0, 300.0, 175.0, "wall"], [4755.0, 300.0, 180.0, "facade_window"],
	[893.0, 165.0, 51.0, "window_green"], [1500.0, 205.0, 65.0, "window_blue"],
	[2580.0, 180.0, 58.0, "window_arch"], [4150.0, 198.0, 62.0, "window_green"]
]
const PROPS := [
	[37.0, 300.0, 83.0, "camera"], [160.0, 300.0, 48.0, "chair"],
	[220.0, 300.0, 50.0, "cases"], [368.0, 300.0, 61.0, "plant"],
	[466.0, 300.0, 36.0, "barrel"], [675.0, 300.0, 36.0, "plant_small"],
	[856.0, 300.0, 64.0, "spotlight"], [1025.0, 180.0, 30.0, "plant_small"],
	[1110.0, 300.0, 50.0, "metal_case"], [1325.0, 300.0, 38.0, "barrel"],
	[1420.0, 300.0, 39.0, "cases"], [1585.0, 300.0, 34.0, "trash"],
	[1725.0, 300.0, 65.0, "camera"], [2190.0, 300.0, 50.0, "chair"],
	[2285.0, 300.0, 68.0, "spotlight"], [2400.0, 245.0, 28.0, "plant_small"],
	[2520.0, 300.0, 39.0, "barrel"], [2690.0, 300.0, 30.0, "bucket"],
	[2890.0, 300.0, 48.0, "cases"], [3025.0, 300.0, 35.0, "plant_small"],
	[3385.0, 300.0, 62.0, "camera"], [3525.0, 300.0, 42.0, "metal_case"],
	[3750.0, 200.0, 31.0, "plant_small"], [3860.0, 300.0, 39.0, "barrel"],
	[3970.0, 300.0, 63.0, "spotlight"], [4145.0, 300.0, 48.0, "cases"],
	[4220.0, 300.0, 43.0, "chair"], [4550.0, 300.0, 54.0, "plant"],
	[4775.0, 300.0, 50.0, "cases"],
	[400.0, 210.0, 82.0, "clothesline"], [1250.0, 210.0, 78.0, "clothesline"],
	[2670.0, 199.0, 70.0, "clothesline"], [4005.0, 190.0, 77.0, "clothesline"],
	[1620.0, 300.0, 84.0, "ladder"], [3000.0, 300.0, 84.0, "wood_door"]
]

# Runtime-only load: an unimported background must not prevent script parsing.
static func load_panorama(path: String = PANORAMA_PATH) -> Texture2D:
	# The Android editor may not have rebuilt its imported texture cache yet.
	# Decode the original file once when available, not once per draw call.
	if FileAccess.file_exists(path):
		var image := Image.new()
		if image.load(path)==OK and not image.is_empty():
			return ImageTexture.create_from_image(image)
	if ResourceLoader.exists(path,"Texture2D"):
		return ResourceLoader.load(path,"Texture2D") as Texture2D
	return null

static func region(key: String) -> Rect2:
	return REGIONS.get(key, Rect2())

static func draw_piece(canvas: CanvasItem, key: String, dest: Rect2, tint: Color = Color.WHITE) -> void:
	var src: Rect2 = region(key)
	if src.size.x > 0.0 and dest.size.x > 0.0 and dest.size.y > 0.0:
		canvas.draw_texture_rect_region(ATLAS, dest, src, tint, false, true)

static func surface_region(floor_tile: bool, tile_index: int, width: float, tile_width: float) -> Rect2:
	var names: Array = FLOORS if floor_tile else DECKS
	var index: int = posmod(tile_index * 5 + floori(float(tile_index) / 4.0), names.size())
	var src: Rect2 = region(String(names[index]))
	src.size.x *= clampf(width / tile_width, 0.0, 1.0)
	return src

static func draw_surface(canvas: CanvasItem, surface: Rect2, floor_tile: bool, camera_x: float, view_width: float) -> void:
	var tile_width: float = 48.0 if floor_tile else 96.0
	var left: float = maxf(surface.position.x, camera_x - 240.0)
	var right: float = minf(surface.end.x, camera_x + view_width + 240.0)
	if right <= left:
		return
	var offset: float = floorf((left - surface.position.x) / tile_width) * tile_width
	while surface.position.x + offset < right:
		var width: float = minf(tile_width, surface.size.x - offset)
		var x: float = surface.position.x + offset
		var src: Rect2 = surface_region(floor_tile, floori(x / tile_width), width, tile_width)
		canvas.draw_texture_rect_region(ATLAS, Rect2(x, surface.position.y, width, surface.size.y), src, Color.WHITE, false, true)
		offset += tile_width
	# A linha superior indica a superficie de colisao original, sem espessura falsa.
	canvas.draw_line(Vector2(left, surface.position.y), Vector2(right, surface.position.y), Color("#e9c28e"), 1.0)

static func draw_support(canvas: CanvasItem, surface: Rect2) -> void:
	var height: float = 300.0 - surface.end.y
	if height <= 0.0:
		return
	var tint := Color(0.72, 0.64, 0.66, 0.90)
	for x in [surface.position.x + 10.0, surface.end.x - 10.0]:
		draw_piece(canvas, "support", Rect2(float(x) - 9.0, surface.end.y, 18.0, height), tint)
	var width: float = minf(surface.size.x - 18.0, 96.0)
	if width > 0.0:
		var support_src: Rect2 = region("platform_full")
		# Somente a parte inferior da prancha, sem repetir um topo colidivel.
		support_src.position.y += 18.0
		support_src.size.y -= 18.0
		canvas.draw_texture_rect_region(ATLAS, Rect2(surface.get_center().x - width * 0.5, surface.end.y, width, minf(height, 28.0)), support_src, tint, false, true)

static func draw_placements(canvas: CanvasItem, items: Array, camera_x: float, view_width: float, tint: Color) -> void:
	for item in items:
		var x: float = float(item[0])
		var bottom: float = float(item[1])
		var height: float = float(item[2])
		var key: String = String(item[3])
		var src: Rect2 = region(key)
		if src.size.y <= 0.0:
			continue
		var width: float = roundf(height * src.size.x / src.size.y)
		if x + width * 0.5 < camera_x - 240.0 or x - width * 0.5 > camera_x + view_width + 240.0:
			continue
		draw_piece(canvas, key, Rect2(roundf(x - width * 0.5), bottom - height, width, height), tint)

static func draw_set(canvas: CanvasItem, camera_x: float, view_width: float) -> void:
	draw_placements(canvas, SET_PIECES, camera_x, view_width, Color(0.84, 0.78, 0.84, 1.0))
	draw_placements(canvas, PROPS, camera_x, view_width, Color(0.86, 0.83, 0.88, 0.94))

static func draw_rig(canvas: CanvasItem, camera_x: float, view_width: float) -> void:
	var first: int = floori((camera_x - 240.0) / 198.0)
	var last: int = ceili((camera_x + view_width + 240.0) / 198.0)
	for i in range(first, last + 1):
		draw_piece(canvas, "rig", Rect2(float(i) * 198.0, 15.0, 198.0, 24.0), Color(0.82, 0.78, 0.93, 1.0))

static func draw_pit(canvas: CanvasItem, left: float, right: float) -> void:
	# Decoracao abaixo do piso, dentro do vao mortal existente. Nao e nova armadilha.
	var x: float = left + 7.0
	while x < right - 7.0:
		var width: float = minf(64.0, right - 7.0 - x)
		var src: Rect2 = region("spikes")
		src.size.x *= width / 64.0
		canvas.draw_texture_rect_region(ATLAS, Rect2(x, 337.0, width, 23.0), src, Color(0.68, 0.64, 0.76, 0.82), false, true)
		x += width

static func draw_exit(canvas: CanvasItem, door: Rect2, ready: bool) -> void:
	draw_piece(canvas, "facade_arch" if ready else "door", door)

static func draw_moving_deck(canvas: CanvasItem, platform: Rect2) -> void:
	draw_piece(canvas, "moving_deck", platform)

static func draw_ladder(canvas: CanvasItem, ladder: Rect2, spacing: float) -> void:
	# Os apoios mantem o passo de subida existente; arte inclinada da prancha
	# continua como adereco de fundo. A escada funcional usa madeira da prancha.
	var wood_src := Rect2(538.0, 130.0, 27.0, 7.0)
	for x in [ladder.position.x, ladder.end.x - 4.0]:
		canvas.draw_texture_rect_region(ATLAS, Rect2(float(x), ladder.position.y, 4.0, ladder.size.y), Rect2(539.0, 130.0, 5.0, 7.0), Color(0.82, 0.70, 0.65), false, true)
	var offset: float = 0.0
	while offset < ladder.size.y:
		var rung_y: float = ladder.position.y + offset
		canvas.draw_texture_rect_region(ATLAS, Rect2(ladder.position.x + 3.0, rung_y, ladder.size.x - 6.0, minf(3.0, ladder.end.y - rung_y)), wood_src, Color.WHITE, false, true)
		offset += spacing
