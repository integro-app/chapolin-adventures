extends SceneTree
# Actual controls/physics in isolated segments of F02. No Android certification.
const Stage=preload("res://scripts/stage_f02.gd")
const Routes=preload("res://scripts/f02_route_redesign.gd")
const Safe=preload("res://scripts/safe_texture.gd")
const Items=preload("res://scripts/f02_items.gd")
const DT:=1.0/60.0
var game
var failure:=false
var steps:=0
func _initialize() -> void:
	call_deferred("_run")
func expect(ok: bool,label: String) -> void:
	if not ok:
		failure=true
		push_error("F02ROUTE: %s, pés=%s" % [label,game.hero_pos if game else Vector2.ZERO])
func axis(control: int,value: float) -> void:
	var e:=InputEventJoypadMotion.new()
	e.axis=control
	e.axis_value=value
	game._input(e)
func press(control: int,pressed:=true) -> void:
	var e:=InputEventJoypadButton.new()
	e.button_index=control
	e.pressed=pressed
	game._input(e)
func frame() -> void:
	game._physics_process(DT)
	steps+=1
func place(feet: Vector2) -> void:
	game._clear_gameplay_input()
	game.hero_pos=feet
	game.grounded=true
	game.climbing=false
	game.swinging=false
	game.ledge_hanging=false
	game.ledge_climbing=false
	game.is_crouching=false
	game.hurt_grace=120.0
	game.vertical_speed=0.0
	game.horizontal_velocity=0.0
func jump_to(x: float,y: float,limit:=160,air_strike:=false) -> bool:
	var launch: Vector2=game.hero_pos
	var dir:=signf(x-launch.x)
	axis(JOY_AXIS_LEFT_Y,0.0)
	axis(JOY_AXIS_LEFT_X,dir)
	press(JOY_BUTTON_A)
	var airborne:=false
	var passed:=false
	for i in range(limit):
		if air_strike and i==11:
			press(JOY_BUTTON_X)
			press(JOY_BUTTON_X,false)
		if game.ledge_hanging:
			press(JOY_BUTTON_A)
		axis(JOY_AXIS_LEFT_X,dir if (x-game.hero_pos.x)*dir>3.0 else 0.0)
		frame()
		airborne=airborne or not game.grounded or game.hero_pos.y<launch.y-3.0
		if airborne and game.grounded:
			passed=absf(game.hero_pos.y-y)<1.1 and absf(game.hero_pos.x-x)<22.0
			break
	axis(JOY_AXIS_LEFT_X,0.0)
	press(JOY_BUTTON_A,false)
	frame() # process release before a second A press
	return passed
func expect_native_tops() -> void:
	for spec in [["bench",Routes.BENCH,[Routes.SEAT_CONTACT]],["cases",Routes.CASES_WING,Routes.CASE_CONTACTS]]:
		var img:=Safe.read_pixels(Routes.ART+String(spec[0])+".png")
		expect(img!=null and img.get_size()==Vector2i(spec[1].size),"original prop art at native resolution")
		if img==null:
			continue
		for boundary in spec[2]:
			for x in range(int(boundary.position.x),int(boundary.end.x)):
				var matched:=false
				for y in range(int(boundary.position.y)-1,int(boundary.position.y)+2):
					if y>=0 and img.get_pixel(x,y).a>0.75:
						matched=true
				expect(matched,"prop contact pixel %s at x%d" % [spec[0],x])
func _run() -> void:
	expect_native_tops()
	expect(Stage.checkpoints()==[Vector2(2510,300)] and Stage.CHECKPOINT_LAYOUT_VERSION==2,"one existing compatible checkpoint")
	expect(Stage.golden_hearts().size()==143 and Stage.medals().size()==11 and Items.BARRELS.size()==7,"same saved indices and counts")
	set_meta("ca_start_test_stage",2)
	game=load("res://scenes/main.tscn").instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game._finish_story()
	expect(game.raised_platforms.size()==Stage.platforms().size()+Routes.surfaces().size(),"F02 adds all physical scenic surfaces")
	expect(game._f02_fixed_collision_solids().has(Routes.fixed_props()[0]),"bench participates in solid physics")
	expect(game._f02_enemy_barriers().has(Routes.fixed_props()[0]),"bench also blocks same-lane enemy")
	game.enemy_active.fill(false)
	game.f02_falling_props.clear()
	game.moving_obstacles.clear()
	# Start on each safe physical plane; no resets between hops on a given route.
	place(Vector2(267,245))
	expect(jump_to(313,213),"sit-down prop landing via input")
	expect(game._has_support(game.hero_pos.x,game.hero_pos.y),"bench is a real stable walkable platform")
	expect(game.golden_heart_collected[3],"coin on top of bench uses its previous stable index")
	place(Vector2(490,160))
	expect(jump_to(504,117),"lowest flight case reached by regular jump")
	expect(jump_to(550,77),"tall flight case reached by regular jump")
	expect(game._has_support(game.hero_pos.x,game.hero_pos.y),"tall case has actual support")
	press(JOY_BUTTON_LEFT_SHOULDER)
	expect(jump_to(638,68,160,true) and game.fragile_broken[2],"air attack breaks original flat and reaches the wings catwalk")
	press(JOY_BUTTON_LEFT_SHOULDER,false)
	place(Vector2(731,-15))
	axis(JOY_AXIS_LEFT_X,1.0)
	for i in range(35):
		frame()
	expect(game.hero_pos.x<Routes.LOW_FLY_SYSTEM.position.x and game.grounded,"standing blocked at fly system")
	axis(JOY_AXIS_LEFT_Y,1.0)
	var crawled:=false
	for i in range(135):
		frame()
		crawled=crawled or game.crawling
		if game.hero_pos.x>788:
			axis(JOY_AXIS_LEFT_Y,0.0)
		if game.hero_pos.x>807:
			break
	expect(crawled and game.hero_pos.x>807 and is_equal_approx(game.hero_pos.y,-15.0),"crouch route crosses beam at real collider")
	place(Vector2(4730,238))
	expect(jump_to(4784,198),"projection catwalk reached from existing gallery")
	press(JOY_BUTTON_LEFT_SHOULDER)
	expect(jump_to(4872,160),"projection catwalk joins original projection deck")
	press(JOY_BUTTON_LEFT_SHOULDER,false)
	game.queue_free()
	await process_frame
	print("CA-F02-ROUTE-REDESIGN-001: %s | %d physics ticks" % ["FALHA" if failure else "OK",steps])
	quit(1 if failure else 0)
