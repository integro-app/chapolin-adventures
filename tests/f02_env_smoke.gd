extends SceneTree
const Art = preload("res://scripts/f02_art.gd")
const Runtime = preload("res://scripts/stage_runtime.gd")
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	var art = Art.new()
	art.begin_load()
	for _i in range(Art.total_keys()):
		art.load_next()
	var ok: bool = Art.total_keys()==137 and art.attempted==137 and art.textures.size()+art.missing.size()==137
	ok=ok and not art.load_next()
	if OS.get_environment("CA_QA_ISOLATED")=="1":
		var packed := load("res://scenes/main.tscn") as PackedScene
		var game = packed.instantiate()
		root.add_child(game)
		game.set_physics_process(false)
		game.set_process(false)
		var old_save: String = FileAccess.get_file_as_string(game.SAVE_PATH) if FileAccess.file_exists(game.SAVE_PATH) else ""
		game._select_test_phase(2)
		for _i in range(Art.total_keys()+32):
			await process_frame
			if not game.stage_loading:
				break
		ok=ok and not game.stage_loading and game.stage_data.number==2 and game.test_run and game.story_active
		ok=ok and game.lever_states.size()==5 and game.medal_collected.size()==11 and game.golden_heart_collected.size()==143 and game.enemy_active.size()==12
		game._finish_story()
		game._physics_process(1.0/60.0)
		await process_frame
		game._save_game()
		var new_save: String = FileAccess.get_file_as_string(game.SAVE_PATH) if FileAccess.file_exists(game.SAVE_PATH) else ""
		ok=ok and old_save==new_save
		game.queue_free()
		await process_frame
	print("CA-F02-ENV-001: ","OK" if ok else "FALHA")
	quit(0 if ok else 1)
