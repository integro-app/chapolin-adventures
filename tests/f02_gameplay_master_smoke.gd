extends SceneTree
const Stage=preload("res://scripts/stage_f02.gd")
const Mission=preload("res://scripts/f02_mission.gd")
const Contact=preload("res://scripts/f02_collision_final.gd")
const Motion=preload("res://scripts/f02_motion.gd")
const LiveArt=preload("res://scripts/f02_live_art.gd")
var failed:=false
func check(ok: bool,label: String) -> void:
	if not ok:
		failed=true
		push_error("GAMEPLAYMASTER: "+label)
func _initialize() -> void:
	call_deferred("_run")
func jump_lane(game,start: Vector2,direction: float,destination: Rect2,brake:=Vector2.INF) -> bool:
	game._clear_gameplay_input()
	game.hero_pos=start
	game.grounded=true
	game.climbing=false
	game.swinging=false
	game.ledge_hanging=false
	game.ledge_climbing=false
	game.vertical_speed=0.0
	game.horizontal_velocity=190.0*direction
	game.move_axis=direction
	game.jump_requested=true
	game.hurt_grace=30.0
	for i in range(65):
		if brake!=Vector2.INF and (game.hero_pos.x-brake.x)*direction>=0.0:
			game.move_axis=-direction if (game.hero_pos.x-brake.y)*direction>0.0 else 0.0
		game._physics_process(1.0/60.0)
		if i>5 and game.grounded:
			return absf(game.hero_pos.y-destination.position.y)<1.1 and game.hero_pos.x>=destination.position.x and game.hero_pos.x<=destination.end.x
	return false
func _run() -> void:
	var solids: Array[Rect2]=[Rect2(100,30,40,25)]
	check(not Contact.body_path_clear(Vector2(120,170),Vector2(120,145),101,11,solids),"rider ceiling contact")
	check(Contact.body_path_clear(Vector2(120,170),Vector2(120,180),101,11,solids),"rider retreat")
	check(Contact.body_path_clear(Vector2(60,170),Vector2(60,145),101,11,solids),"clear lift lane")
	check(not Contact.body_path_clear(Vector2(80,110),Vector2(100,110),82,11,solids),"rope body cannot cross prop")
	var decks: Array[Rect2]=Stage.platforms()
	var ladder: Rect2=Stage.ladders()[15]
	check(decks.size()==30 and Stage.ladders().size()==17 and Stage.moving_platforms().size()==6,"unchanged structural counts")
	check(decks[16].position.x-decks[1].end.x==50.0,"first gap narrowed")
	check(decks[25].position.x-decks[24].end.x==50.0,"optional high gap narrowed")
	check(decks[4].position.x<1610.0 and decks[12].position.x<4260.0,"carrier landing overlaps")
	check(ladder.position.y==230.0 and ladder.end.y==540.0 and ladder.get_center().x<1350.0,"recovery ladder before closed gate")
	set_meta("ca_start_test_stage",2)
	var game=load("res://scenes/main.tscn").instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game._finish_story()
	# Isolate traversal from enemy contact; this is not a combat playthrough.
	game.enemy_active.fill(false)
	game.f02_falling_props.clear()
	game.moving_obstacles.clear()
	check(jump_lane(game,Vector2(625,160),1.0,decks[16]),"normal jump first gap right")
	check(jump_lane(game,Vector2(710,160),-1.0,decks[1],Vector2(636,621)),"normal jump first gap return")
	check(jump_lane(game,Vector2(625,-15),1.0,decks[25]),"normal jump optional high route")
	game._clear_gameplay_input()
	game.hero_pos=Vector2(ladder.get_center().x,540)
	game.grounded=true
	game.climbing=false
	game.ledge_hanging=false
	game.ledge_climbing=false
	game.swinging=false
	game.film_reels.fill(false)
	game.gamepad_vertical_axis=-1.0
	check(game._tutorial_hint().contains("Escada de retorno") or Mission.route_hint(game.film_reels,game.lever_states,game.hero_pos).contains("escada de retorno"),"recovery sign")
	for i in range(420):
		game._handle_ladder(1.0/60.0)
		if game.grounded and not game.climbing and game.hero_pos.y<=231.0:
			break
	check(game.grounded and absf(game.hero_pos.y-230.0)<1.1 and game.hero_pos.x<1350.0 and not game.film_reels[0],"real ladder escape before first film")
	check(game._has_support(game.hero_pos.x,game.hero_pos.y),"recovery ends on support")
	check(game._move_x_with_crates(150.0)<1350.0,"mission gate still closed")
	check(Stage.golden_hearts().size()==143 and Stage.medals().size()==11 and Stage.checkpoints().size()==1,"preserve rewards and save")
	# Controlled real-machine fixture: advance a loaded lift into a solid ceiling.
	game._clear_gameplay_input()
	game._setup_moving_platforms()
	game.hazard_clock=1.3
	game.moving_platform_rects[0]=Motion.rect_at(game.moving_platform_specs[0],game.hazard_clock)
	var lift: Rect2=game.moving_platform_rects[0]
	game.hero_pos=Vector2(lift.get_center().x,lift.position.y)
	game.grounded=true
	game.climbing=false
	game.swinging=false
	game.ledge_hanging=false
	game.ledge_climbing=false
	game.crates.append(Rect2(game.hero_pos.x-15,game.hero_pos.y-game.STAND_HEIGHT-24,30,22))
	var previous_feet: Vector2=game.hero_pos
	game.hazard_clock+=0.1
	game._advance_f02_machines(0.1)
	check(game.moving_platform_rects[0]==lift and game.hero_pos==previous_feet,"loaded lift holds before crushing")
	check(is_equal_approx(game.f02_machine_delay[0],0.1),"blocked phase clock held")
	check(game.f02_machine_held[0],"safety hold visible state")
	check(LiveArt.machine_tint(true,true)==LiveArt.machine_tint(false,true) and LiveArt.machine_tint(true,true)!=LiveArt.machine_tint(false,false),"hold lamp overrides movement")
	game.crates.pop_back()
	game.hazard_clock+=0.1
	game._advance_f02_machines(0.1)
	check(is_equal_approx(game.hero_pos.y,game.moving_platform_rects[0].position.y),"rider and deck resume together")
	check(not game.f02_machine_held[0],"hold lamp clears on resume")
	check(game.hero_pos.y<previous_feet.y and previous_feet.y-game.hero_pos.y<7.0,"resume no clock catchup jump")
	game.queue_free()
	await process_frame
	print("CA-F02-GAMEPLAY-MASTER-001: ","FALHA" if failed else "OK")
	quit(1 if failed else 0)
