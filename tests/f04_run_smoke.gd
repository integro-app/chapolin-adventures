extends SceneTree

func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	set_meta("ca_start_test_stage",4)
	var game = (load("res://scenes/main.tscn") as PackedScene).instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game.sound_enabled=false
	var jumps := [755,1650,2610,2790,3505]
	for tick in range(1900):
		game.move_axis=1.0
		if game.swinging and game.hero_pos.x>=game.rope_anchor.x+24:
			game.jump_requested=true
		if game.ledge_hanging:
			game.jump_requested=true
		if not jumps.is_empty() and game.grounded and game.hero_pos.x>=jumps.front():
			game.jump_requested=true
			jumps.pop_front()
		game._physics_process(1.0/60.0)
		if tick%90==0:
			game.queue_redraw()
			await process_frame
		if game.stage_complete:
			break
	var ok: bool=game.stage_complete and game.checkpoint_active and game.test_run and game.lives==5
	print("CA-F04-RUN: ","OK" if ok else "FALHA", " ", game.hero_pos, " checkpoint=",game.checkpoint_active," lives=",game.lives)
	game.queue_free()
	await process_frame
	quit(0 if ok else 1)
