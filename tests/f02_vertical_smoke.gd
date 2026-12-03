extends SceneTree
const Stage = preload("res://scripts/stage_f02.gd")
const Vertical = preload("res://scripts/f02_vertical.gd")
const Motion = preload("res://scripts/f02_motion.gd")
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	var ok := true
	ok=ok and Vertical.fall_limit(3075)==735.0 and Vertical.fall_limit(650)==435.0
	ok=ok and Vertical.camera_offset(3075,600,0)==300.0
	ok=ok and Vertical.camera_offset(1900,-56,-291)==-291.0
	ok=ok and Stage.levers()[0].y==600.0 and Stage.levers()[2].y<0.0 and Stage.levers()[3].y<0.0
	if OS.get_environment("CA_QA_ISOLATED")=="1":
		set_meta("ca_start_test_stage",2)
		var scene := load("res://scenes/main.tscn") as PackedScene
		var game = scene.instantiate()
		root.add_child(game)
		game.set_physics_process(false)
		game.set_process(false)
		game._finish_story()
		# Exercise real falling collision and camera through the old death threshold.
		game.hero_pos=Vector2(3020,345)
		game.grounded=false
		game.vertical_speed=0.0
		game.hurt_grace=20.0
		var before_lives: int = game.lives
		for tick in range(60):
			game._physics_process(1.0/60.0)
		# First landing may be on the optional deck. Descend at clear x.
		ok=ok and game.hero_pos.y>=474.0 and game.lives==before_lives and game.camera_y>0.0
		game.hero_pos=Vector2(3075,385)
		game.grounded=false
		game.vertical_speed=0.0
		for tick in range(60):
			game._physics_process(1.0/60.0)
		ok=ok and is_equal_approx(game.hero_pos.y,600.0) and game.lives==before_lives and game.camera_y>290.0
		game._activate_nearby_lever()
		ok=ok and game.lever_states[0]
		# Real return lift transports feet from basement back to initial level.
		game._clear_gameplay_input()
		game.hazard_clock=0.0
		game._setup_moving_platforms()
		game.hero_pos=Vector2(3250,600)
		game.grounded=true
		for tick in range(285):
			game.hazard_clock=float(tick+1)/60.0
			game._advance_f02_machines(1.0/60.0)
		ok=ok and absf(game.hero_pos.y-300.0)<1.0
		game.hero_pos=Vector2(1900,-56)
		game.grounded=true
		game._update_camera(0.0)
		game._update_level_progress()
		ok=ok and game.camera_y < -250.0 and game.lever_states[2]
		game.queue_free()
		await process_frame
	print("CA-F02-VERTICAL-001: ","OK" if ok else "FALHA")
	quit(0 if ok else 1)
