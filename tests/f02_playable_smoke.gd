extends SceneTree
const Stage = preload("res://scripts/stage_f02.gd")
const Runtime = preload("res://scripts/stage_runtime.gd")
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	var rt = Runtime.new()
	rt.select_stage(2)
	var ok: bool = rt.WORLD_WIDTH==5400.0 and rt.golden_hearts().size()==143 and rt.medals().size()==11 and rt.secret_rewards().size()==3 and rt.checkpoints().size()==1 and rt.levers().size()==5 and rt.enemy_types().size()==12
	ok = ok and Stage.REELS.size()==2 and Stage.ground().back().end.x==5400.0 and Stage.ground().size()==7
	for ladder in Stage.ladders():
		var supported := false
		for platform in Stage.platforms():
			if ladder.position.x>=platform.position.x and ladder.end.x<=platform.end.x and ladder.position.y==platform.position.y:
				supported=true
		var bottom_supported := false
		var surfaces: Array[Rect2] = Stage.ground()
		surfaces.append_array(Stage.platforms())
		for surface in surfaces:
			if ladder.position.x>=surface.position.x and ladder.end.x<=surface.end.x and is_equal_approx(ladder.end.y,surface.position.y):
				bottom_supported=true
		ok=ok and supported and bottom_supported
	rt.select_stage(1)
	ok=ok and rt.WORLD_WIDTH==4800.0 and rt.golden_hearts().size()==39 and rt.checkpoints().size()==1
	if OS.get_environment("CA_QA_ISOLATED")=="1":
		set_meta("ca_start_test_stage",2)
		var packed := load("res://scenes/main.tscn") as PackedScene
		var game = packed.instantiate()
		root.add_child(game)
		game.set_physics_process(false)
		game.set_process(false)
		ok=ok and game.audio_director.get_parent()==game and game.lever_states.size()==5 and game.enemy_types.size()==12
		ok=ok and game.test_run and game.stage_data.number==2 and game.story_active and not game._tutorial_exit_ready()
		game._finish_story()
		game._physics_process(1.0/60.0)
		await process_frame
		game.film_reels.fill(true)
		game.lever_states[0]=true
		game.lever_states[1]=true
		# The projector flag alone cannot bypass the three reflectors.
		ok=ok and not game._tutorial_exit_ready()
		for i in range(2,5):
			game.lever_states[i]=true
		ok=ok and game._tutorial_exit_ready()
		game.queue_free()
		await process_frame
	print("CA-F02-PLAYABLE-001: ","OK" if ok else "FALHA")
	quit(0 if ok else 1)
