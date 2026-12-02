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
