extends RefCounted
# CA-ART-PARALLAX-001: camadas raster da prancha aprovada. Nenhuma colisao.
const ATLAS = preload("res://assets/stage/ca_art_parallax_001/layers.webp")
const Tiles = preload("res://scripts/premium_tiles.gd")
const CELL := Vector2(528.0, 164.0)
const PANEL_WIDTH := 1056.0
const PANEL_HEIGHT := 328.0
const FACTORS := [0.08, 0.12, 0.22, 0.34, 0.52, 0.75]
const NAMES := ["sky", "clouds", "far_mountains", "near_mountains", "city", "flats"]
const FOREGROUND_FACTOR := 1.12
# x, height, sprite; all items begin below the walkable floor, never inside a gap.
const FOREGROUND := [
	[105.0, 68.0, "camera"], [390.0, 45.0, "cases"],
	[805.0, 56.0, "spotlight"], [1240.0, 51.0, "chair"],
	[1605.0, 48.0, "metal_case"], [2190.0, 63.0, "camera"],
	[2570.0, 52.0, "cases"], [2880.0, 57.0, "spotlight"],
	[3465.0, 49.0, "chair"], [3715.0, 55.0, "metal_case"],
	[4100.0, 64.0, "camera"], [4480.0, 54.0, "spotlight"], [4725.0, 44.0, "cases"]
]
const FOREGROUND_TOP := 318.0

static func region(index: int) -> Rect2:
	return Rect2(0.0, float(clampi(index, 0, NAMES.size() - 1)) * CELL.y, CELL.x, CELL.y)

static func factor(index: int) -> float:
	return float(FACTORS[clampi(index, 0, FACTORS.size() - 1)])

static func cloud_drift(elapsed: float) -> float:
	# Mirror pattern repeats every two panels, so wrap is invisible.
	return fposmod(maxf(elapsed, 0.0) * 1.25, PANEL_WIDTH * 2.0)

static func view_offset(index: int, camera_x: float, elapsed: float) -> float:
	return camera_x * factor(index) + (cloud_drift(elapsed) if index == 1 else 0.0)

static func panel_range(view_x: float, screen_width: float) -> Vector2i:
	# Margin covers Nano pivot, shake, and camera motion.
	return Vector2i(floori((view_x - screen_width) / PANEL_WIDTH), ceili((view_x + screen_width * 2.0) / PANEL_WIDTH))

static func panel_mirrored(index: int) -> bool:
	return posmod(index, 2) == 1

static func panel_origin(index: int, view_x: float) -> float:
	return float(index) * PANEL_WIDTH - view_x + (PANEL_WIDTH if panel_mirrored(index) else 0.0)

static func draw_panel(canvas: CanvasItem, layer: int) -> void:
	# Sky spans above the playfield for the vertical camera. The other planes
	# retain the same original composition and ground baseline.
	var dest := Rect2(0.0, -28.0, PANEL_WIDTH, PANEL_HEIGHT)
	if layer == 0:
		dest = Rect2(0.0, -170.0, PANEL_WIDTH, 470.0)
	canvas.draw_texture_rect_region(ATLAS, dest, region(layer), Color.WHITE, false, true)

static func foreground_shift(x: float, camera_x: float, screen_width: float) -> float:
	# Anchor each prop locally instead of accumulating a huge world offset.
	return clampf((x - camera_x - screen_width * 0.5) * (FOREGROUND_FACTOR - 1.0), -40.0, 40.0)

static func draw_foreground(canvas: CanvasItem, camera_x: float, screen_width: float) -> void:
	for item in FOREGROUND:
		var x: float = float(item[0])
		var height: float = float(item[1])
		var key: String = String(item[2])
		var src: Rect2 = Tiles.region(key)
		if src.size.y <= 0.0:
			continue
		var width: float = height * src.size.x / src.size.y
		if x + width < camera_x - 100.0 or x - width > camera_x + screen_width + 100.0:
			continue
		var shifted: float = x + foreground_shift(x, camera_x, screen_width)
		Tiles.draw_piece(canvas, key, Rect2(roundf(shifted - width * 0.5), FOREGROUND_TOP, roundf(width), height), Color(0.43, 0.40, 0.51, 0.91))
