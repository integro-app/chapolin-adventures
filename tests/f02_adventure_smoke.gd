extends SceneTree
const Stage = preload("res://scripts/stage_f02.gd")
const Motion = preload("res://scripts/f02_motion.gd")
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	var ok := true
	var specs := Stage.moving_platforms()
	ok=ok and specs.size()==10
	for spec in specs:
		var first: Rect2 = Motion.rect_at(spec,0.0)
		var vertical: bool = String(spec["axis"])=="y"
		var distance: float = absf(float(spec["max_y"])-float(spec["min_y"])) if vertical else float(spec["max_x"])-float(spec["min_x"])
		var top_time: float = float(spec["dwell"])+distance/float(spec["speed"])
		var last: Rect2 = Motion.rect_at(spec,top_time)
		if vertical:
			ok=ok and is_equal_approx(last.position.y,float(spec["min_y"]))
		else:
			ok=ok and is_equal_approx(last.position.x,float(spec["max_x"]))
		ok=ok and Motion.rect_at(spec,float(spec["dwell"])*0.5).position.is_equal_approx(first.position)
		ok=ok and Motion.rect_at(spec,2.0*top_time).position.is_equal_approx(first.position)
	if OS.get_environment("CA_QA_ISOLATED")=="1":
		set_meta("ca_start_test_stage",2)
		var scene := load("res://scenes/main.tscn") as PackedScene
		var game = scene.instantiate()
		root.add_child(game)
		game.set_physics_process(false)
		game.set_process(false)
		game._finish_story()
		game.hero_pos=Vector2(440,300)
		game.grounded=true
		game.hazard_clock=0.0
		game._setup_moving_platforms()
		for tick in range(240):
			game.hazard_clock=float(tick+1)/60.0
			game._advance_moving_platforms(1.0/60.0)
		ok=ok and absf(game.hero_pos.y-160.0)<1.0 and game._has_support(game.hero_pos.x,game.hero_pos.y)
		# Exercise actual jump physics over the elevated 70-unit gap.
		game._clear_gameplay_input()
		game.hero_pos=Vector2(620,160)
		game.grounded=true
		game.horizontal_velocity=190.0
		game.move_axis=1.0
		game.jump_requested=true
		game.hurt_grace=3.0
		for tick in range(42):
			game._physics_process(1.0/60.0)
		ok=ok and game.hero_pos.x>710.0 and game.hero_pos.y<=161.0
		game._clear_gameplay_input()
		game.hazard_clock=0.0
		game._setup_moving_platforms()
		game.hero_pos=Vector2(1410,230)
		game.grounded=true
		for tick in range(210):
			game.hazard_clock=float(tick+1)/60.0
			game._advance_moving_platforms(1.0/60.0)
		ok=ok and absf(game.hero_pos.x-1570.0)<1.0 and game._has_support(game.hero_pos.x,game.hero_pos.y)
		for i in range(2,5):
			var point: Vector3 = game.lever_points[i]
			game.hero_pos=Vector2(point.x,point.y)
			game.grounded=true
			game._update_level_progress()
		ok=ok and game.lever_states[2] and game.lever_states[3] and game.lever_states[4]
		game.hero_pos=Vector2(2460,300)
		game._activate_nearby_lever()
		game.hero_pos=Vector2(3075,600)
		game._activate_nearby_lever()
		for reel in Stage.REELS:
			game.hero_pos=reel+Vector2(0,32)
			game.grounded=true
			game._update_level_progress()
		ok=ok and game._tutorial_exit_ready()
		game.hero_pos=Vector2(5300,300)
		game.grounded=true
		game._update_level_progress()
		ok=ok and game.stage_complete and game.story_active
		game.queue_free()
		await process_frame
	print("CA-F02-ADVENTURE-001: ","OK" if ok else "FALHA")
	quit(0 if ok else 1)
