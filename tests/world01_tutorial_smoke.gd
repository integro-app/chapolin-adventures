extends SceneTree
# godot --headless --path . --script res://tests/world01_tutorial_smoke.gd
const Stage = preload("res://scripts/stage_test.gd")
const Env = preload("res://scripts/world01_environment.gd")

func _initialize() -> void:
	var errors: Array[String] = []
	if Stage.metadata().get("boss_required", true):
		errors.append("Tutorial exige chefe")
	if Stage.enemy_types().has("tripa_seca"):
		errors.append("Tripa Seca deve ficar reservado para fase 08")
	if Stage.enemy_patrols().size() != Stage.enemy_types().size():
		errors.append("Patrulhas e tipos divergentes")
	if Stage.lessons().size() != 16 or Stage.checkpoints().size() != 1:
		errors.append("Tutorial perdeu licoes/checkpoint")
	if Stage.ground().size() != 4 or Stage.platforms().size() != 6:
		errors.append("Geometria original alterada")
	if Stage.golden_hearts().size() != 39 or Stage.medals().size() != 6:
		errors.append("Coletaveis alterados")
	for key in Env.REGIONS:
		var bounds: Rect2 = Env.scaled_source(Env.ATLAS, Env.region(String(key)), Vector2(256, 160))
		if not Rect2(Vector2.ZERO, Env.ATLAS.get_size()).encloses(bounds):
			errors.append("Atlas fora dos limites: " + String(key))
	for layer in Env.LAYERS:
		var bounds: Rect2 = Env.scaled_source(Env.PARALLAX, layer, Vector2(256, 112))
		if not Rect2(Vector2.ZERO, Env.PARALLAX.get_size()).encloses(bounds):
			errors.append("Parallax fora dos limites")
	# Carrega o script principal sem instanciar a cena ou alterar o save.
	if load("res://scripts/main.gd") == null:
		errors.append("Script principal nao carregou")
	for error in errors:
		push_error(error)
	print("CA-W01-ENV-001 smoke: ", "OK" if errors.is_empty() else "FALHA")
	quit(0 if errors.is_empty() else 1)
