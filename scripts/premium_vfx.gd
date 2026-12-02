extends RefCounted
# CA-ART-VFX-001: raster recortado das duas pranchas aprovadas.
# Efeitos decorativos; nenhum colisor, dano, input ou regra.
const ATLAS = preload("res://assets/stage/ca_art_vfx_001/effects.webp")
const CELL := 96
const COLUMNS := 8
const ROWS := 6
const FRAME_NAMES := ["punch_0", "punch_1", "punch_2", "punch_3", "kick_0", "kick_1", "kick_2", "hammer_0", "hammer_1", "hammer_2", "dust_0", "dust_1", "dust_2", "dust_3", "run_0", "run_1", "run_2", "paper_0", "paper_1", "paper_2", "wood_0", "wood_1", "smoke_0", "smoke_1", "smoke_2", "smoke_3", "muzzle", "ricochet", "hurt", "stun_0", "stun_1", "summon", "horn_0", "horn_1", "nano_0", "nano_1", "grow_0", "grow_1", "love_0", "love_1", "heart", "medal", "heal", "activate", "transition", "spark", "defeat", "heavy_land"]
# frames, duracao, tamanho em coordenadas logicas, deslocamento Y relativo.
const SPECS := {
	"punch": {"frames": [0, 1, 2, 3], "duration": 0.24, "size": 44.0, "y": 0.0},
	"kick": {"frames": [4, 5, 6], "duration": 0.26, "size": 56.0, "y": 0.0},
	"hammer": {"frames": [7, 8, 9], "duration": 0.36, "size": 98.0, "y": -0.16},
	"land": {"frames": [10, 11, 12, 13], "duration": 0.32, "size": 48.0, "y": -0.2},
	"run": {"frames": [14, 15, 16], "duration": 0.24, "size": 35.0, "y": -0.18},
	"paper": {"frames": [18, 19, 21], "duration": 0.48, "size": 67.0, "y": 0.0},
	"smoke": {"frames": [22, 23, 24, 25], "duration": 0.45, "size": 58.0, "y": 0.0},
	"muzzle": {"frames": [26], "duration": 0.105, "size": 43.0, "y": 0.0},
	"ricochet": {"frames": [27], "duration": 0.18, "size": 34.0, "y": 0.0},
	"hurt": {"frames": [0, 2, 45], "duration": 0.2, "size": 46.0, "y": 0.0},
	"summon": {"frames": [31, 45], "duration": 0.37, "size": 61.0, "y": 0.0},
	"horn": {"frames": [32, 33], "duration": 0.26, "size": 62.0, "y": 0.0},
	"nano": {"frames": [34, 35, 36], "duration": 0.42, "size": 69.0, "y": 0.0},
	"grow": {"frames": [36, 37], "duration": 0.46, "size": 69.0, "y": 0.0},
	"love": {"frames": [38, 39], "duration": 0.3, "size": 43.0, "y": 0.0},
	"heart": {"frames": [40, 45], "duration": 0.3, "size": 40.0, "y": 0.0},
	"medal": {"frames": [41, 45], "duration": 0.32, "size": 42.0, "y": 0.0},
	"heal": {"frames": [42, 37], "duration": 0.45, "size": 62.0, "y": 0.0},
	"activate": {"frames": [43, 45], "duration": 0.35, "size": 44.0, "y": 0.0},
	"defeat": {"frames": [23, 24, 46], "duration": 0.4, "size": 49.0, "y": 0.0},
	"transition": {"frames": [44, 46], "duration": 0.4, "size": 48.0, "y": 0.0},
	"heavy_land": {"frames": [47, 12, 13], "duration": 0.34, "size": 70.0, "y": -0.18},
	"spark": {"frames": [45], "duration": 0.18, "size": 28.0, "y": 0.0},
}

static func region(index: int, mirrored: bool = false) -> Rect2:
	var frame: int = clampi(index, 0, FRAME_NAMES.size() - 1)
	var col: int = posmod(frame, COLUMNS)
	if mirrored:
		col = COLUMNS - 1 - col
	return Rect2(float(col * CELL), float(floori(float(frame) / float(COLUMNS)) * CELL), float(CELL), float(CELL))

static func spec(kind: String) -> Dictionary:
	return SPECS.get(kind, {})

static func frame_at(kind: String, progress: float) -> int:
	var data: Dictionary = spec(kind)
	if data.is_empty():
		return -1
	var frames: Array = data["frames"]
	return int(frames[clampi(floori(clampf(progress, 0.0, 1.0) * float(frames.size())), 0, frames.size() - 1)])

static func make_mirror() -> Texture2D:
	var raster: Image = ATLAS.get_image()
	if raster == null or raster.is_empty():
		return null
	raster.flip_x()
	return ImageTexture.create_from_image(raster)

static func draw_frame(canvas: CanvasItem, index: int, center: Vector2, size: float, opacity: float = 1.0, mirror: Texture2D = null) -> void:
	if index < 0 or index >= FRAME_NAMES.size() or size <= 0.0 or opacity <= 0.0:
		return
	var tex: Texture2D = ATLAS if mirror == null else mirror
	var dest := Rect2(center - Vector2.ONE * size * 0.5, Vector2.ONE * size)
	canvas.draw_texture_rect_region(tex, dest, region(index, mirror != null), Color(1.0, 1.0, 1.0, clampf(opacity, 0.0, 1.0)), false, true)

static func draw_effect(canvas: CanvasItem, kind: String, center: Vector2, progress: float, size_multiplier: float = 1.0, mirror: Texture2D = null) -> void:
	var data: Dictionary = spec(kind)
	if data.is_empty():
		return
	var t: float = clampf(progress, 0.0, 1.0)
	var size: float = float(data["size"]) * size_multiplier * (0.87 + t * 0.20)
	var alpha: float = clampf((1.0 - t) * 2.2, 0.0, 0.92)
	draw_frame(canvas, frame_at(kind, t), center + Vector2(0.0, float(data["y"]) * size), size, alpha, mirror)
