extends SceneTree
const SafeTexture = preload("res://scripts/safe_texture.gd")
var failed: int = 0
var checked: int = 0

func _initialize() -> void:
	_scan("res://assets")
	print("ASSET_AUDIT: ", checked, " decoded, ", failed, " invalid")
	quit(0 if failed == 0 else 1)

func _scan(path: String) -> void:
	var dir := DirAccess.open(path)
	if dir == null:
		failed += 1
		push_error("ASSET_DIR_INVALID: " + path)
		return
	for filename in dir.get_files():
		var full_path := path.path_join(filename)
		if not (filename.ends_with(".png") or filename.ends_with(".webp")):
			continue
		checked += 1
		var pixels := SafeTexture.read_pixels(full_path)
		if pixels == null:
			failed += 1
			push_error("ASSET_DECODE_FAILED: " + full_path)
		else:
			print("ASSET_OK: ", full_path, " ", pixels.get_size())
	for subdir in dir.get_directories():
		_scan(path.path_join(subdir))
