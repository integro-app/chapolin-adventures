extends SceneTree
# Real controller traversal: no warps, no forced progress/exit, no enemy disabled.
const Stage = preload("res://scripts/stage_f03.gd")

func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	set_meta("ca_start_test_stage",3)
	var game = (load("res://scenes/main.tscn") as PackedScene).instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game.sound_enabled=false
	var jumps := [778,822,1771,2761,3749]
	var ropes_released := 0
	var attack_inputs := 0
	var hit_confirmed := false
	var before_lives: int=game.lives
	for tick in range(3000):
		game.move_axis=1.0
		if game.swinging and game.hero_pos.x>=game.rope_anchor.x+23:
			game.jump_requested=true
			ropes_released+=1
		if game.ledge_hanging:
			game.jump_requested=true
		if not jumps.is_empty() and game.grounded and game.hero_pos.x>=jumps.front():
			game.jump_requested=true
			jumps.pop_front()
		if game.grounded and game.hammer_swing_time<=0.0:
			for i in range(game.enemy_positions.size()):
				var target: Vector2=game.enemy_positions[i]
				var dx: float=target.x-game.hero_pos.x
				if game.enemy_active[i] and dx>0.0 and dx<48.0 and absf(target.y-game.hero_pos.y)<12.0:
					game.combat_input_buffer=0.14
					attack_inputs+=1
					break
		game._physics_process(1.0/60.0)
		hit_confirmed=hit_confirmed or game.combo_last_hit
		if tick%100==0:
			game.queue_redraw()
			await process_frame
		if game.stage_complete or game.game_over:
			break
	var ok: bool=game.stage_complete and game.checkpoint_active and game.test_run and game.lives==before_lives and attack_inputs>0 and hit_confirmed and ropes_released==4
	print("CA-F03-RUN: ","OK" if ok else "FALHA"," at ",game.hero_pos," CP=",game.checkpoint_active," vidas=",game.lives," ataques=",attack_inputs," golpe=",hit_confirmed," cordas=",ropes_released)
	game.queue_free()
	await process_frame
	quit(0 if ok else 1)
