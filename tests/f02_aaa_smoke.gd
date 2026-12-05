extends SceneTree
const Stage = preload("res://scripts/stage_f02.gd")
const Vertical = preload("res://scripts/f02_vertical.gd")
const AAA = preload("res://scripts/f02_aaa.gd")
const Motion = preload("res://scripts/f02_motion.gd")
var failures: Array[String] = []
func check(value: bool,label: String) -> void:
	if not value:
		failures.append(label)
		push_error("AAA: "+label)
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	check(Stage.REELS[0].y==78.0 and Stage.REELS[1].y==8.0,"reels on upper decks")
	check(Vertical.fall_limit(1450)==675.0 and Vertical.fall_limit(3075)==735.0 and Vertical.fall_limit(650)==435.0,"local fall bounds")
	check(Vertical.clamp_lower_x(1450,540,1750,11)==1619.0,"basement wall")
	check(AAA.drop_y(300,0)==188.0 and is_equal_approx(AAA.drop_y(300,1.65),300.0),"drop cycle")
	check(AAA.ladder_for_direction(Stage.ladders(),836,160,-1).position.y==-15.0,"early upper ladder at shared landing")
	check(AAA.ladder_for_direction(Stage.ladders(),836,160,1).end.y==300.0,"early lower ladder at shared landing")
	check(AAA.ladder_for_direction(Stage.ladders(),5061,160,-1).position.y==40.0,"final upper ladder at shared landing")
	check(AAA.ladder_for_direction(Stage.ladders(),5061,160,1).end.y==230.0,"final lower ladder at shared landing")
	var scene := load("res://scenes/main.tscn") as PackedScene
	set_meta("ca_start_test_stage",2)
	var game = scene.instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game._finish_story()
	game.hurt_grace=30.0
	# Use real falling collision, rather than only assigning the basement floor.
	game.hero_pos=Vector2(1528,310)
	game.grounded=false
	game.vertical_speed=0.0
	for i in range(75):
		game._physics_process(1.0/60.0)
	check(is_equal_approx(game.hero_pos.y,540.0) and game.camera_y>200.0,"lower recovery and camera")
	# Push a real crate onto a plate and verify shutter state and exit independence.
	game.hero_pos=Vector2(1400,540)
	game.grounded=true
	check(game._try_push_crate(3,65.0) and game._is_plate_pressed() and game.puzzle_gate_open,"optional crate puzzle")
	# Verify the new lift's carry using actual runtime updates.
	game.hazard_clock=0.0
	game._setup_moving_platforms()
	game.hero_pos=Vector2(1590,540)
	game.grounded=true
	var arrival: float = 1.25+240.0/90.0
	for i in range(ceili((arrival+0.25)*60.0)):
		game.hazard_clock=float(i+1)/60.0
		game._advance_f02_machines()
	check(absf(game.hero_pos.y-300.0)<1.0 and game._has_support(game.hero_pos.x,game.hero_pos.y),"depot return lift")
	# Enemy warning does not damage; at end it returns to existing patrol logic.
	game.hero_pos=Vector2(930,250)
	game.f02_drop_elapsed[2]=-1.0
	game._tick_f02_drop(2,0.1)
	check(game._f02_drop_pending(2) and game.enemy_positions[2].y<250.0,"announced drop starts")
	for i in range(110):
		game._tick_f02_drop(2,1.0/60.0)
	check(not game._f02_drop_pending(2) and game.enemy_positions[2].y==250.0 and game.enemy_attack_cooldown[2]>0.0,"safe landing")
	# Both new reels use the real progression collision.
	for reel in Stage.REELS:
		game._break_f02_barrels(Rect2(reel+Vector2(-17,0),Vector2(34,32)))
		game.hero_pos=reel+Vector2(0,32)
		game.grounded=true
		game._update_level_progress()
	check(game.film_reels[0] and game.film_reels[1],"upper objectives")
	# Exercise the actual input path at a shared landing, not just the selector helper.
	game._clear_gameplay_input()
	game.hero_pos=Vector2(5061,160)
	game.grounded=true
	game.climb_up_held=true
	check(game._handle_ladder(1.0/60.0) and game.climbing and game.climb_ladder.position.y==40.0,"actual input selects upper ladder")
	game.climbing=false
	game._clear_gameplay_input()
	game.hero_pos=Vector2(5000,40)
	game._update_camera(0)
	check(game.camera_y< -150.0,"final upper camera")
	game.queue_free()
	await process_frame
	print("CA-F02-AAA-001: ","OK" if failures.is_empty() else str(failures))
	quit(0 if failures.is_empty() else 1)
