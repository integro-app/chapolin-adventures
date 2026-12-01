extends SceneTree

const EXPECTED := {
	"sky": Vector2i(320, 30),
	"mountains": Vector2i(320, 27),
	"facades": Vector2i(384, 45),
	"rig": Vector2i(224, 26),
	"curtain": Vector2i(84, 28)
}

func _initialize() -> void:
	for asset in EXPECTED:
		var path: String = "res://assets/stage/ca_env_003/%s.png" % asset
		var texture: Texture2D = load(path) as Texture2D
		if texture == null or Vector2i(texture.get_size()) != EXPECTED[asset]:
			push_error("CA-ENV-003 invalid resource: " + path)
			quit(1)
			return
	print("CA-ENV-003 assets OK")
	quit(0)
