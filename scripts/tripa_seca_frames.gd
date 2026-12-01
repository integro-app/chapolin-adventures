extends RefCounted

# Os quadros sao extraidos uma unica vez. O espelhamento ocorre na imagem,
# nao no retangulo de origem, evitando regiao negativa no renderer Android.
const CELL := 160
const FOOT_Y := 151.0
const BODY_HEIGHT := 116.0

static func read_atlas(path: String) -> Image:
	# Preferir os bytes originais quando disponiveis; permite executar mesmo
	# se a importacao do editor Android ainda nao tiver sido concluida.
	if FileAccess.file_exists(path):
		var raw := Image.new()
		if raw.load_webp_from_buffer(FileAccess.get_file_as_bytes(path)) == OK and not raw.is_empty():
			return raw
	if ResourceLoader.exists(path):
		var tex := load(path) as Texture2D
		if tex != null:
			return tex.get_image()
	return null

static func split_atlas(atlas: Image, count: int) -> Dictionary:
	if atlas == null or atlas.is_empty() or count <= 0:
		return {}
	if atlas.get_width() != CELL * count or atlas.get_height() != CELL:
		return {}
	atlas.convert(Image.FORMAT_RGBA8)
	var right: Array[Image] = []
	var left: Array[Image] = []
	for i in range(count):
		var frame := atlas.get_region(Rect2i(i * CELL, 0, CELL, CELL))
		if frame.is_empty() or frame.get_used_rect().size.x <= 0 or frame.get_used_rect().size.y <= 0:
			return {}
		var mirrored := frame.duplicate() as Image
		mirrored.flip_x()
		right.append(frame)
		left.append(mirrored)
	return {"right": right, "left": left}

static func load_frames(path: String, count: int) -> Dictionary:
	var split: Dictionary = split_atlas(read_atlas(path), count)
	if split.is_empty():
		return {}
	var right: Array[Texture2D] = []
	var left: Array[Texture2D] = []
	for image in split["right"]:
		right.append(ImageTexture.create_from_image(image))
	for image in split["left"]:
		left.append(ImageTexture.create_from_image(image))
	return {"right": right, "left": left}
