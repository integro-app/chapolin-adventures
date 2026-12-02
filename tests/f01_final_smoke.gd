extends SceneTree
const Guard = preload("res://scripts/f01_save_guard.gd")
const Stage = preload("res://scripts/stage_test.gd")
func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	# CI only: prevent accidental writes into a real player's profile.
	if OS.get_environment("CA_QA_ISOLATED")!="1":
		print("Set CA_QA_ISOLATED=1 only in an isolated test profile")
		quit(2)
		return
	var path := "user://ca_qa_save.json"
	var ok: bool = Guard.write(path,{"version":999,"value":1},999)
	ok = Guard.write(path,{"version":999,"value":2},999) and ok
	ok = int(Guard.read(path,999).get("value",-1))==2 and ok
	ok = Guard.write_file(path,"{invalid") and ok
	ok = int(Guard.read(path,999).get("value",-1))==1 and ok
	for suffix in ["",".bak",".tmp",".bak.tmp"]:
		DirAccess.remove_absolute(ProjectSettings.globalize_path(path+suffix))
	var scene := load("res://scenes/main.tscn") as PackedScene
	if scene == null:
		push_error("QA: scene failed to load")
		quit(1)
		return
	var game = scene.instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	await process_frame
	ok = game.title_active and ok
	ok = not game._tutorial_exit_ready() and ok
	ok = game._find_landing_surface(240.0,260.0,233.0)==250.0 and ok
	game.hero_pos = Vector2(233,250)
	game._launch_from_pad(0)
	ok = game.vertical_speed< -350.0 and not game.grounded and ok
	game.intro_seen = false
	game._begin_from_title(false)
	ok = game.story_active and game.story_scene_id=="intro" and ok
	await process_frame
	game._finish_story()
	ok = game.intro_seen and not game.story_active and ok
	game.puzzle_gate_open = true
	game.lever_states[0] = true
	game.lever_states[1] = true
	ok = game._tutorial_exit_ready() and ok
	game.stage_complete = true
	game.stage_elapsed = 123.0
	game.save_dirty = false
	game._physics_process(0.1)
	ok = is_equal_approx(game.stage_elapsed,123.0) and ok
	await process_frame
	game.save_dirty = false
	game.queue_free()
	await process_frame
	print("CA-F01-FINAL-001: ", "OK" if ok else "FALHA")
	quit(0 if ok else 1)
