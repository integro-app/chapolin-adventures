extends SceneTree
const Polish = preload("res://scripts/f02_polish.gd")
const Stage = preload("res://scripts/stage_f02.gd")
const Combat = preload("res://scripts/combat_profiles.gd")
var failed := false
func check(value: bool,label: String) -> void:
	if not value:
		failed=true
		push_error("POLISH: "+label)
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	check(Polish.WALL_SPEED<0.3,"slow wall parallax")
	var deck := Rect2(400,300,80,14)
	var cage: Rect2 = Polish.lift_cabin(deck)
	check(cage.position.y<=deck.position.y-125.0 and cage.end==deck.end,"full hero clearance at same dock")
	var points := Stage.ledge_grab_points()
	for platform in Stage.platforms():
		check(points.has(Vector3(platform.position.x,platform.position.y,1)) and points.has(Vector3(platform.end.x,platform.position.y,-1)),"all fixed decks registered")
	var light: Dictionary = Polish.profile(Combat.enemy("capanga_leve"),"capanga_leve",0)
	var medium: Dictionary = Polish.profile(Combat.enemy("capanga"),"capanga",3)
	check(light["max_health"]==1 and medium["max_health"]==2 and light["chase_speed"]>medium["chase_speed"] and light["attack_windup"]<medium["attack_windup"],"distinct combat")
	check(not Polish.same_lane(Vector2(100,230),Vector2(100,300)),"different floor not targeted")
	set_meta("ca_start_test_stage",2)
	var packed := load("res://scenes/main.tscn") as PackedScene
	var game = packed.instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game._finish_story()
	game.hurt_grace=30.0
	game.hero_pos=Vector2(800,365)
	game.grounded=false
	game.vertical_speed=120.0
	check(game._try_grab_ledge(Vector2(790,355),1),"ground edge recovery")
	game.ledge_hanging=false
	game.ledge_climbing=false
	game.ledge_cooldown=0.0
	game.hazard_clock=0.0
	game._setup_moving_platforms()
	# A moving deck's edge is registered at its current position, not its old dock.
	var carrier: Rect2 = game.moving_platform_rects[1]
	check(Polish.lift_grip_index(carrier.position,1,game.moving_platform_rects)==1,"moving edge owner")
	game.hero_pos=Vector2(4006,295)
	game.grounded=false
	game.vertical_speed=120.0
	game.facing=-1
	check(game._try_grab_ledge(Vector2(4016,285),-1) and game.f02_ledge_machine==3,"actual moving edge capture")
	var old_edge: Vector2 = game.ledge_edge
	game.hazard_clock=2.0
	game._advance_f02_machines()
	check(game.ledge_hanging and game.ledge_edge.x>old_edge.x and is_equal_approx(game.hero_pos.x,game.ledge_edge.x+14.0),"moving edge carries hero")
	game.queue_free()
	await process_frame
	print("CA-F02-POLISH-005: ","FALHA" if failed else "OK")
	quit(1 if failed else 0)
