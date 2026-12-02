extends SceneTree
const Audio = preload("res://scripts/f01_audio.gd")
func _initialize() -> void:
	var ok := true
	for name in Audio.TRACKS:
		var stream := Audio.read_stream(Audio.ROOT+String(Audio.TRACKS[name]),name!="victory")
		ok = ok and stream != null
		if stream != null:
			ok = ok and stream.get_length()>1.0
	ok = ok and is_equal_approx(Audio.db(1.0),0.0) and Audio.db(0.0)==-80.0
	print("CA-F01-AUDIO-001: ", "OK" if ok else "FALHA")
	quit(0 if ok else 1)
