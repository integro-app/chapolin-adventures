extends SceneTree
const Stage = preload("res://scripts/stage_f03.gd")
const Selector = preload("res://scripts/stage_selector.gd")
const Motion = preload("res://scripts/f02_motion.gd")
var failures: Array[String] = []

func check(condition: bool,label: String) -> void:
	if not condition:
		failures.append(label)
		print("F03LAYOUT: ",label)

func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	check(Selector.kind(3)=="play" and Selector.kind(4)=="planned","selector")
	check(Stage.enemy_patrols().is_empty() and Stage.enemy_types().is_empty() and Stage.moving_obstacles().is_empty(),"no enemies or hazards")
	for ladder in Stage.ladders():
		var top := false
		var bottom := false
		for support in Stage.ground()+Stage.platforms():
			if ladder.get_center().x>support.position.x and ladder.get_center().x<support.end.x:
				top=top or is_equal_approx(ladder.position.y,support.position.y)
				bottom=bottom or is_equal_approx(ladder.end.y,support.position.y)
		check(top and bottom,"ladder endpoints: "+str(ladder))
	set_meta("ca_start_test_stage",3)
	var game = (load("res://scenes/main.tscn") as PackedScene).instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	check(game.stage_data.number==3 and game.test_run and not game.title_active,"direct launch")
	check(game.f03_art.ready and game.f03_art.textures.size()==32,"all artwork loaded")
	check(game.hero_pos==Stage.RESPAWN and game.enemy_positions.is_empty(),"start and no actors")
	var before_lives: int=game.lives
	# Walkable levels, full travel with the actual ladder controller.
	for ladder in Stage.ladders():
		game.hero_pos=Vector2(ladder.get_center().x,ladder.end.y)
		game.grounded=true
		game.climbing=false
		game.ladder_enter_elapsed=-1
		game.ladder_exit_elapsed=-1
		game.climb_up_held=true
		game.climb_down_held=false
		for tick in range(420):
			game._handle_ladder(1.0/60.0)
			if not game.climbing and absf(game.hero_pos.y-ladder.position.y)<1.0:
				break
		check(game.grounded and absf(game.hero_pos.y-ladder.position.y)<1.0,"ladder ascent "+str(ladder))
		game.hero_pos=Vector2(ladder.get_center().x,ladder.position.y)
		game.climbing=false
		game.grounded=true
		game.climb_up_held=false
		game.climb_down_held=true
		for tick in range(420):
			game._handle_ladder(1.0/60.0)
			if not game.climbing and absf(game.hero_pos.y-ladder.end.y)<1.0:
				break
		check(game.grounded and absf(game.hero_pos.y-ladder.end.y)<1.0,"ladder descent "+str(ladder))
	game._clear_gameplay_input()
	game._restart_stage()
	game.climbing=false
	# Drop through the central gap into the lower band: no old 435 death limit.
	game.hero_pos=Vector2(2885,365)
	game.grounded=false
	game.vertical_speed=0
	for tick in range(60):
		game._physics_process(1.0/60.0)
	check(absf(game.hero_pos.y-540)<1.0 and game.lives==before_lives and game.camera_y>200,"basement descent")
	# Each trampoline has a physically reachable landing deck and launch.
	for pad in Stage.impulse_pads():
		game._restart_stage()
		var rect: Rect2=pad.rect
		game.hero_pos=Vector2(rect.get_center().x,rect.position.y-14)
		game.grounded=false
		game.vertical_speed=150
		game.hurt_animation_timer=0
		game.ledge_hanging=false
		game.ledge_climbing=false
		var highest: float=game.hero_pos.y
		for tick in range(80):
			game._physics_process(1.0/60.0)
			highest=minf(highest,game.hero_pos.y)
		check(highest<rect.position.y-100,"trampoline "+str(rect))
	# Safe carriage on all moving decks; start with exact docking geometry.
	for i in range(Stage.moving_platforms().size()):
		game._restart_stage()
		var spec: Dictionary=Stage.moving_platforms()[i]
		var initial:=Motion.rect_at(spec,0)
		game.hero_pos=Vector2(initial.get_center().x,initial.position.y)
		game.grounded=true
		var travel: float = absf(float(spec.get("max_y",spec.max_x))-float(spec.get("min_y",spec.min_x)))/float(spec.speed)
		var time: float=float(spec.dwell)+travel+0.10
		for tick in range(ceili(time*60)):
			game.hazard_clock=float(tick+1)/60.0
			game._advance_moving_platforms(1.0/60.0)
		var deck: Rect2=game.moving_platform_rects[i]
		check(game.hero_pos.distance_to(Vector2(deck.get_center().x,deck.position.y))<1.0 and initial.position.distance_to(deck.position)>20,"moving deck "+str(i))
	game._restart_stage()
	game.hero_pos=Vector2(2040,60)
	game._update_camera(0)
	check(game.camera_y==-240.0,"upper camera")
	game.queue_redraw()
	await process_frame
	game.hero_pos=Vector2(2620,540)
	game._update_camera(0)
	check(game.camera_y==240.0,"lower camera")
	game.queue_redraw()
	await process_frame
	game.hero_pos=Stage.MAIN_CHECKPOINT
	game.grounded=true
	game._update_level_progress()
	check(game.checkpoint_active and game.respawn_point==Stage.MAIN_CHECKPOINT,"checkpoint")
	game.hero_pos=Vector2(Stage.exit_door().get_center().x,300)
	game._update_level_progress()
	check(game.stage_complete and game.test_run,"test exit")
	game._select_test_phase(1)
	check(game.stage_data.number==1 and game.test_run and not game.enemy_positions.is_empty(),"F01 selector regression")
	game._select_test_phase(3)
	check(game.stage_data.number==3 and game.test_run and game.enemy_positions.is_empty(),"F03 selector after F01")
	game.queue_free()
	await process_frame
	print("CA-F03-LAYOUT-001: ","OK" if failures.is_empty() else "FALHA")
	quit(0 if failures.is_empty() else 1)
