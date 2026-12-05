extends RefCounted
# Decode original pixels in CPU memory. Never read a GPU texture inside _draw.
static func read_pixels(path: String) -> Image:
	var pixels := Image.new()
	if not FileAccess.file_exists(path):
		return null
	var data := FileAccess.get_file_as_bytes(path)
	var status: Error = ERR_FILE_UNRECOGNIZED
	if path.ends_with(".webp"):
		status = pixels.load_webp_from_buffer(data)
	elif path.ends_with(".png"):
		status = pixels.load_png_from_buffer(data)
	if status != OK or pixels.is_empty():
		return null
	pixels.convert(Image.FORMAT_RGBA8)
	return pixels

static func mirrored(path: String) -> Texture2D:
	var pixels := read_pixels(path)
	if pixels == null:
		push_warning("TEXTURA_ESPELHO_INVALIDA: " + path)
		return null
	pixels.flip_x()
	return ImageTexture.create_from_image(pixels)

# Runtime loading independent of the editor's texture-import database.
# Imported resources remain the fallback for exported PCKs without originals.
static var boot_cache: Dictionary = {}
static var boot_missing: Dictionary = {}

static func load_texture(path: String) -> Texture2D:
	if boot_cache.has(path):
		return boot_cache[path] as Texture2D
	var pixels: Image = null
	if FileAccess.file_exists(path):
		if path.ends_with(".svg"):
			var svg := Image.new()
			if svg.load_svg_from_buffer(FileAccess.get_file_as_bytes(path)) == OK and not svg.is_empty():
				pixels=svg
		else:
			pixels=read_pixels(path)
	if pixels != null:
		var decoded: Texture2D = ImageTexture.create_from_image(pixels)
		boot_cache[path]=decoded
		return decoded
	if ResourceLoader.exists(path,"Texture2D"):
		var imported := ResourceLoader.load(path,"Texture2D") as Texture2D
		if imported != null:
			boot_cache[path]=imported
			return imported
	if not boot_missing.has(path):
		boot_missing[path]=true
		push_warning("CA-ANDROID-BOOT-002: textura indisponivel: "+path)
	return null

static func load_or_placeholder(path: String, fallback_size: Vector2i) -> Texture2D:
	var tex: Texture2D = load_texture(path)
	if tex != null:
		return tex
	# Last-resort neutral texture: never pass null to drawing or dimension queries.
	# This does not certify the source art, and is not added to the success cache.
	var placeholder := Image.create(fallback_size.x,fallback_size.y,false,Image.FORMAT_RGBA8)
	placeholder.fill(Color("#66594f"))
	return ImageTexture.create_from_image(placeholder)
