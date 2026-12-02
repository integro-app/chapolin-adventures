extends RefCounted
# CA-ART-ENEMY-001: arte raster dos dois capangas corpo-a-corpo.
# A selecao de quadros somente le estado do combate; nao altera IA ou dano.
const ATLAS = preload("res://assets/enemies/ca_art_enemy_001/capangas.webp")
const SafeTexture = preload("res://scripts/safe_texture.gd")
const CELL := Vector2(192.0, 160.0)
const ANCHOR := Vector2(96.0, 146.0)
const COLS := 15
const ROWS := 2
# Altura de referencia em pose ereta, com a mesma escala em todos os quadros.
const BODY_HEIGHT := 121.0
const WALK := [1, 2, 3, 4, 5]
const FALL := [11, 12, 13, 14]

static func costume(index: int, kind: String) -> int:
	if kind == "capanga_leve":
		return 0
	return 1 if posmod(index, 2) == 1 else 0

static func region(row: int, frame: int, mirrored: bool = false) -> Rect2:
	var column: int = clampi(frame, 0, COLS - 1)
	if mirrored:
		column = COLS - 1 - column
	return Rect2(Vector2(float(column) * CELL.x, float(clampi(row, 0, ROWS - 1)) * CELL.y), CELL)

static func frame_at(state: String, age: float, windup: float, windup_total: float, death_left: float, death_duration: float) -> int:
	match state:
		"walk", "run":
			return int(WALK[posmod(floori(maxf(age, 0.0) * (12.0 if state == "run" else 8.0)), WALK.size())])
		"alert":
			return 6
		"attack":
			var remaining: float = windup / maxf(0.001, windup_total)
			return 7 if remaining > 0.16 else 8
		"hurt":
			return 9 if age < 0.12 else 11
		"stun":
			return 10
		"death":
			var progress: float = 1.0 - clampf(death_left / maxf(0.001, death_duration), 0.0, 1.0)
			return int(FALL[clampi(floori(progress * float(FALL.size())), 0, FALL.size() - 1)])
	return 0

static func make_mirror() -> Texture2D:
	return SafeTexture.mirrored("res://assets/enemies/ca_art_enemy_001/capangas.webp")

static func destination(feet: Vector2, body_height: float) -> Rect2:
	var scale_factor: float = body_height / BODY_HEIGHT
	return Rect2(feet - ANCHOR * scale_factor, CELL * scale_factor)

static func draw_actor(canvas: CanvasItem, feet: Vector2, body_height: float, row: int, frame: int, mirror: Texture2D, tint: Color = Color.WHITE) -> void:
	var tex: Texture2D = ATLAS if mirror == null else mirror
	canvas.draw_texture_rect_region(tex, destination(feet, body_height), region(row, frame, mirror != null), tint, false, true)
