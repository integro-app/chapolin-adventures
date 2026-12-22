extends SceneTree
const Stage = preload("res://scripts/stage_f02.gd")
const Premium = preload("res://scripts/f02_premium.gd")
const Routes = preload("res://scripts/f02_route_redesign.gd")
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	var ok := true
	var gates := Stage.route_gates()
	var films: Array[bool] = [false,false]
	var levers: Array[bool] = [false,false,false,false,false]
	ok=ok and gates.size()==2 and Stage.nano_tunnels().size()==1
	ok=ok and is_equal_approx(Premium.clamp_x(gates,films,levers,1320,1380,11),1339.0)
	ok=ok and is_equal_approx(Premium.clamp_x(gates,films,levers,1390,1320,11),1375.0)
	films[0]=true
	ok=ok and is_equal_approx(Premium.clamp_x(gates,films,levers,1320,1380,11),1380.0)
	ok=ok and is_equal_approx(Premium.clamp_x(gates,films,levers,2540,2610,11),2569.0)
	levers[1]=true
	ok=ok and is_equal_approx(Premium.clamp_x(gates,films,levers,2540,2610,11),2610.0)
	for i in range(Stage.moving_obstacles().size()):
		var spec: Vector3 = Stage.moving_obstacles()[i]
		for tick in range(120):
			var c: Vector2 = Premium.rolling_center(spec,i,float(tick)*0.1,14.0)
			ok=ok and c.x>=spec.x-0.01 and c.x<=spec.y+0.01 and is_equal_approx(c.y,spec.z-14.0)
	if OS.get_environment("CA_QA_ISOLATED")=="1":
		set_meta("ca_start_test_stage",2)
		var scene := load("res://scenes/main.tscn") as PackedScene
		var game = scene.instantiate()
		root.add_child(game)
		game.set_physics_process(false)
		game.set_process(false)
		game._finish_story()
		game.hero_pos=Vector2(1320,230)
		ok=ok and game._move_x_with_crates(80.0)<=1339.01
		game._break_f02_barrels(Rect2(Stage.REELS[0]+Vector2(-17,0),Vector2(34,32)))
		game.hero_pos=Stage.REELS[0]+Vector2(0,32)
		game.grounded=true
		game._update_level_progress()
		ok=ok and game.film_reels[0]
		game.hero_pos=Vector2(1320,230)
		ok=ok and game._move_x_with_crates(80.0)>1350.0
		game.hero_pos=Vector2(2540,300)
		ok=ok and game._move_x_with_crates(80.0)<=2569.01
		for i in range(2,5):
			var point: Vector3 = game.lever_points[i]
			game.hero_pos=Vector2(point.x,point.y)
			game.grounded=true
			game._update_level_progress()
		game.hero_pos=Vector2(2460,300)
		game._activate_nearby_lever()
		game.hero_pos=Vector2(2540,300)
		ok=ok and game._move_x_with_crates(80.0)>2580.0
		game.hero_pos=Vector2(4600,300)
		ok=ok and game._move_x_with_crates(140.0)<4625.0
		# Same upper bypass now traverses an intentional luggage challenge.
		# The cases are supported on the old platform, not a gate across the nano tunnel.
		game.hero_pos=Vector2(4597,238)
		var case_blocks: bool=game._move_x_with_crates(80.0)<Routes.CASES_REELS.position.x
		var case_supports: bool=game._has_support(4690.0,155.0)
		game.hero_pos=Vector2(4730,238)
		var gallery_open: bool=game._move_x_with_crates(29.0)>4750.0
		if not (case_blocks and case_supports and gallery_open):
			push_error("F02 PREMIUM: expected solid luggage, real case-top support and clear upper gallery after prop")
		ok=ok and case_blocks and case_supports and gallery_open
		game.hero_pos=Vector2(4600,300)
		game.nano_remaining=5.0
		game.nano_body_scale=0.34
		ok=ok and game._move_x_with_crates(140.0)>4737.0
		game.queue_free()
		await process_frame
	print("CA-F02-PREMIUM-001: ","OK" if ok else "FALHA")
	quit(0 if ok else 1)
