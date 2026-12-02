extends RefCounted
# Primeiro conjunto de sprites CA-16 extraidos da prancha de elenco aprovada.
# Nao altera sprites oficiais do heroi, geometria, camera ou save.
const CHECKPOINT_RED = preload("res://assets/cast/checkpoint_red.png")
const CHECKPOINT_PURPLE = preload("res://assets/cast/checkpoint_purple.png")
const KISS_RED = preload("res://assets/cast/checkpoint_kiss_red.webp")
const KISS_PURPLE = preload("res://assets/cast/checkpoint_kiss_purple.webp")
const Kiss = preload("res://scripts/checkpoint_love.gd")
const SafeTexture = preload("res://scripts/safe_texture.gd")
const ENEMY_LIGHT = preload("res://assets/cast/enemy_light.png")
const ENEMY_MEDIUM = preload("res://assets/cast/enemy_medium.png")
const WORKER = preload("res://assets/cast/npc_worker.png")
const REACTION_DURATION := 1.05
static var checkpoint_mirrors: Dictionary = {}

static func extras() -> Array[Vector2]:
	return [Vector2(300.0, 300.0), Vector2(1150.0, 300.0), Vector2(4115.0, 300.0)]

static func checkpoint_texture(index: int) -> Texture2D:
	return CHECKPOINT_RED if index % 2 == 0 else CHECKPOINT_PURPLE

static func enemy_texture(kind: String) -> Texture2D:
	return ENEMY_LIGHT if kind == "capanga_leve" else ENEMY_MEDIUM

static func draw_actor(canvas: CanvasItem, tex: Texture2D, feet: Vector2, height: float, direction: float = 1.0, bob: float = 0.0, tint: Color = Color.WHITE) -> void:
	if tex == null or tex.get_height() <= 0 or height <= 0.0:
		return
	var actor_tex := checkpoint_facing_texture(tex, direction)
	var width: float = float(actor_tex.get_width()) * height / float(actor_tex.get_height())
	var dest := Rect2(roundf(feet.x - width * 0.5), roundf(feet.y - height - bob), width, height)
	canvas.draw_texture_rect(actor_tex, dest, false, tint)

static func kiss_texture(index: int) -> Texture2D:
	return KISS_RED if index % 2 == 0 else KISS_PURPLE

# Texturas espelhadas uma unica vez no carregamento; nenhum retangulo
# negativo ou compensacao horizontal no renderer Android.
static func prepare_checkpoint_textures() -> void:
	# All mirrored portraits and workers are decoded before gameplay.
	var paths := {
		CHECKPOINT_RED: "res://assets/cast/checkpoint_red.png",
		CHECKPOINT_PURPLE: "res://assets/cast/checkpoint_purple.png",
		KISS_RED: "res://assets/cast/checkpoint_kiss_red.webp",
		KISS_PURPLE: "res://assets/cast/checkpoint_kiss_purple.webp",
		ENEMY_LIGHT: "res://assets/cast/enemy_light.png",
		ENEMY_MEDIUM: "res://assets/cast/enemy_medium.png",
		WORKER: "res://assets/cast/npc_worker.png"
	}
	for source in paths:
		if checkpoint_mirrors.has(source):
			continue
		var mirror := SafeTexture.mirrored(String(paths[source]))
		if mirror != null:
			checkpoint_mirrors[source] = mirror

static func checkpoint_facing_texture(tex: Texture2D, direction: float) -> Texture2D:
	if direction >= 0.0:
		return tex
	return checkpoint_mirrors.get(tex, tex) as Texture2D

static func draw_checkpoint_idle(canvas: CanvasItem, index: int, feet: Vector2, height: float, direction: float) -> void:
	var tex: Texture2D = checkpoint_facing_texture(checkpoint_texture(index), direction)
	var width: float = float(tex.get_width()) * height / float(tex.get_height())
	var dest := Rect2(feet.x - width * 0.5, feet.y - height, width, height)
	canvas.draw_texture_rect(tex, dest, false, Color.WHITE)

static func draw_kiss(canvas: CanvasItem, index: int, feet: Vector2, height: float, direction: float, time: float) -> void:
	var tex: Texture2D = checkpoint_facing_texture(kiss_texture(index), direction)
	# O atlas espelhado tambem tem a ordem dos quadros invertida.
	var atlas_direction: float = direction if checkpoint_mirrors.has(kiss_texture(index)) else 1.0
	canvas.draw_texture_rect_region(tex, Kiss.girl_rect(feet, height), Kiss.girl_source(time, atlas_direction), Color.WHITE, false, true)

# Coracao em pixels, sem depender de fonte/emoji do Android.
static func draw_heart(canvas: CanvasItem, pos: Vector2, unit: float, tint: Color) -> void:
	var rows := ["0110110", "1111111", "1111111", "0111110", "0011100", "0001000"]
	for y in range(rows.size()):
		var row: String = rows[y]
		for x in range(row.length()):
			if row.substr(x, 1) == "1":
				canvas.draw_rect(Rect2(pos + Vector2(float(x - 3), float(y - 3)) * unit, Vector2.ONE * unit), tint)
