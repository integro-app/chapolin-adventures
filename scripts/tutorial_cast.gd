extends RefCounted
const BootTexture = preload("res://scripts/safe_texture.gd")
# Primeiro conjunto de sprites CA-16 extraidos da prancha de elenco aprovada.
# Nao altera sprites oficiais do heroi, geometria, camera ou save.
static var CHECKPOINT_RED: Texture2D = BootTexture.load_or_placeholder("res://assets/cast/checkpoint_red.png",Vector2i(72,116))
static var CHECKPOINT_PURPLE: Texture2D = BootTexture.load_or_placeholder("res://assets/cast/checkpoint_purple.png",Vector2i(72,116))
static var KISS_RED: Texture2D = BootTexture.load_or_placeholder("res://assets/cast/checkpoint_kiss_red.webp",Vector2i(864,128))
static var KISS_PURPLE: Texture2D = BootTexture.load_or_placeholder("res://assets/cast/checkpoint_kiss_purple.webp",Vector2i(864,128))
const Kiss = preload("res://scripts/checkpoint_love.gd")
static var ENEMY_LIGHT: Texture2D = BootTexture.load_or_placeholder("res://assets/cast/enemy_light.png",Vector2i(72,100))
static var ENEMY_MEDIUM: Texture2D = BootTexture.load_or_placeholder("res://assets/cast/enemy_medium.png",Vector2i(72,100))
static var WORKER: Texture2D = BootTexture.load_or_placeholder("res://assets/cast/npc_worker.png",Vector2i(72,116))
const REACTION_DURATION := 1.05
static var checkpoint_mirrors: Dictionary = {}
static var f02_frames: Dictionary = {}

static func extras() -> Array[Vector2]:
	return [Vector2(365.0, 300.0), Vector2(1225.0, 300.0), Vector2(4075.0, 300.0)]

static func checkpoint_texture(index: int) -> Texture2D:
	return CHECKPOINT_RED if index % 2 == 0 else CHECKPOINT_PURPLE

static func enemy_texture(kind: String) -> Texture2D:
	return ENEMY_LIGHT if kind == "capanga_leve" else ENEMY_MEDIUM

static func draw_actor(canvas: CanvasItem, tex: Texture2D, feet: Vector2, height: float, direction: float = 1.0, bob: float = 0.0, tint: Color = Color.WHITE) -> void:
	var width: float = float(tex.get_width()) * height / float(tex.get_height())
	var source := Rect2(0.0, 0.0, float(tex.get_width()), float(tex.get_height()))
	if direction < 0.0:
		source.position.x += source.size.x
		source.size.x = -source.size.x
	var dest := Rect2(roundf(feet.x - width * 0.5), roundf(feet.y - height - bob), width, height)
	canvas.draw_texture_rect_region(tex, dest, source, tint, false)

static func kiss_texture(index: int) -> Texture2D:
	return KISS_RED if index % 2 == 0 else KISS_PURPLE

# Texturas espelhadas uma unica vez no carregamento; nenhum retangulo
# negativo ou compensacao horizontal no renderer Android.
static func prepare_checkpoint_textures() -> void:
	prepare_f02_frames()
	for tex in [CHECKPOINT_RED, CHECKPOINT_PURPLE, KISS_RED, KISS_PURPLE, WORKER]:
		var source: Texture2D = tex
		if checkpoint_mirrors.has(source):
			continue
		var pixels: Image = source.get_image()
		if pixels == null or pixels.is_empty():
			push_error("CHECKPOINT: textura sem pixels")
			continue
		if pixels.is_compressed() and pixels.decompress() != OK:
			push_error("CHECKPOINT: falha ao descomprimir textura")
			continue
		pixels.flip_x()
		checkpoint_mirrors[source] = ImageTexture.create_from_image(pixels)

static func checkpoint_facing_texture(tex: Texture2D, direction: float) -> Texture2D:
	if direction >= 0.0:
		return tex
	return checkpoint_mirrors.get(tex, tex) as Texture2D

# Ambient worker faces the hero using the once-cached mirrored texture.
# Feet stay fixed; no negative source rectangle or additional gameplay actor.
static func draw_ambient_worker(canvas: CanvasItem, feet: Vector2, height: float, direction: float, tint: Color) -> void:
	var tex: Texture2D = checkpoint_facing_texture(WORKER, direction)
	var width: float = float(tex.get_width()) * height / float(tex.get_height())
	canvas.draw_texture_rect(tex, Rect2(roundf(feet.x-width*0.5), roundf(feet.y-height), width, height), false, tint)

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

static func prepare_f02_frames() -> void:
	for texture in [CHECKPOINT_RED,CHECKPOINT_PURPLE,ENEMY_LIGHT,ENEMY_MEDIUM]:
		if f02_frames.has(texture):
			continue
		var image: Image = texture.get_image()
		if image==null or image.is_empty():
			continue
		if image.is_compressed() and image.decompress()!=OK:
			continue
		var rect: Rect2i = image.get_used_rect()
		if rect.size.x<=0 or rect.size.y<=0:
			continue
		var clean: Image = image.get_region(rect)
		var normal := ImageTexture.create_from_image(clean)
		clean.flip_x()
		f02_frames[texture]=[normal,ImageTexture.create_from_image(clean)]

static func draw_f02_actor(canvas: CanvasItem,texture: Texture2D,feet: Vector2,height: float,direction: float,bob: float,tint: Color,state: String,age: float) -> void:
	var tex: Texture2D = texture
	if f02_frames.has(texture):
		var pair: Array = f02_frames[texture]
		tex=pair[0] if direction>=0.0 else pair[1]
	# Small pose movement of the existing art; no changing the approved face.
	var pulse: float = 0.0
	if state=="idle":
		pulse=roundf(sin(age*2.4))*0.6
	elif state=="attack":
		pulse=-2.0
	elif state=="stun":
		pulse=-3.0
	var h: float = maxf(1.0,height+pulse)
	var w: float = float(tex.get_width())*height/float(tex.get_height())
	canvas.draw_texture_rect(tex,Rect2(roundf(feet.x-w*0.5),roundf(feet.y-h-bob),w,h),false,tint)
