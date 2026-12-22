extends SceneTree

const Stage = preload("res://scripts/stage_f06.gd")
const Hazards = preload("res://scripts/f06_workshop_hazards.gd")
const Selector = preload("res://scripts/stage_selector.gd")
const DT := 1.0 / 60.0
var failures: Array[String] = []

func _initialize() -> void:
	call_deferred("_run")

func check(condition: bool, label: String) -> void:
	if not condition:
		failures.append(label)
		print("F06LAYOUT: ",label)

func place(game, point: Vector2) -> void:
	game._clear_gameplay_input()
	game.hero_pos = point
	game.grounded = true
	game.vertical_speed = 0.0
	game.horizontal_velocity = 0.0

func use_station(game, station: Vector3, touch := false) -> void:
	var index:int=game.lever_points.find(station)
	place(game,Vector2(station.x+(40.0 if index==0 else -40.0),station.y))
	if touch:
		game._pointer_pressed(game.HUD_V3_USE_RECT.get_center(),7)
	else:
		var event := InputEventKey.new()
		event.keycode=KEY_E
		event.pressed=true
		game._input(event)
	for frame in range(150):
		if not game._context_action_active():break
		game._physics_process(1.0/60.0)

func verify_workshop_hazards(game) -> void:
	for spec in Hazards.OIL:
		var feet := Vector2(float(spec.x),float(spec.floor))
		place(game,feet)
		game.hazard_clock=1.2-float(spec.offset)
		game.hurt_grace=0.0
		check(not game._check_threat_collisions(feet.y,DT) and game.health==3,"oil warning is not damage")
		game.hazard_clock=2.1-float(spec.offset)
		check(game._check_threat_collisions(feet.y,DT) and game.health==2 and game.hurt_grace>0.0,"one-heart oil contact and damage grace")
		check(not game._check_threat_collisions(feet.y,DT) and game.health==2,"continuous oil contact respects existing grace")
		game._restart_stage()
	for spec in Hazards.DOORS:
		var feet := Vector2(float(spec.x),float(spec.floor))
		var door: Rect2=Hazards.door_state(spec,0.0).frame
		var start := Vector2(door.position.x-40,feet.y)
		place(game,start)
		game.hazard_clock=4.1-float(spec.offset)
		var stop: float=game._move_x_with_crates(175.0)
		check(is_equal_approx(stop,door.position.x-game._hero_collision_half_width()),"closed shutter stops a swept move on left edge")
		place(game,Vector2(door.end.x+40,feet.y))
		check(is_equal_approx(game._move_x_with_crates(-175.0),door.end.x+game._hero_collision_half_width()),"closed shutter stops a swept move on right edge")
		place(game,start)
		game.hazard_clock=1.3-float(spec.offset)
		check(game._move_x_with_crates(175.0)>door.end.x,"open shutter clears the exact same path")
		place(game,feet)
		game.hurt_grace=0.0
		game.hazard_clock=3.02-float(spec.offset)
		check(not game._check_threat_collisions(feet.y,DT) and game.health==3,"shutter warning does not damage")
		game.hazard_clock=3.58-float(spec.offset)
		check(game._check_threat_collisions(feet.y,DT) and game.health==2,"descending shutter costs one heart")
		check(not game._check_threat_collisions(feet.y,DT) and game.health==2,"descending shutter respects grace")
		game._restart_stage()
	var spark: Dictionary=Hazards.SPARKS[0]
	var feet := Vector2(float(spark.x),float(spark.floor))
	place(game,feet)
	game.hurt_grace=0.0
	game.hazard_clock=1.2-float(spark.offset)
	check(not game._check_threat_collisions(feet.y,DT) and game.health==3,"spark warning is harmless")
	game.hazard_clock=1.9-float(spark.offset)
	place(game,feet-Vector2(0,45))
	check(not game._check_threat_collisions(feet.y,DT) and game.health==3,"standing above spark field clears it")
	place(game,feet)
	check(game._check_threat_collisions(feet.y,DT) and game.health==2,"spark field costs one heart")
	game._restart_stage()

func verify_hood(game) -> void:
	var hood := Stage.hood_rect(Stage.PARKED_CARS[4])
	place(game,Vector2(hood.get_center().x,300))
	game.jump_requested=true
	var bounced := false
	var arrived := false
	for _tick in range(260):
		game._physics_process(DT)
		bounced=bounced or (game.impulse_visual_index==4 and game.vertical_speed<0.0)
		if game.grounded and absf(game.hero_pos.y-115.0)<1.0:
			arrived=true
			break
	check(bounced and arrived,"real jump from workshop floor bounces off car hood onto alignment deck")
	game._restart_stage()

func _run() -> void:
	var selector := Selector.new()
	check(selector.handle(selector.stage_rect(5).get_center())==6 and Selector.kind(7)=="play" and Selector.kind(8)=="play" and Selector.kind(9)=="play" and Selector.kind(10)=="planned","F06, F07, F08 and F09 available, F10 planned")
	var game = (load("res://scenes/main.tscn") as PackedScene).instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game.sound_enabled = false
	var save_path: String = game.SAVE_PATH
	var save_before := FileAccess.get_sha256(save_path) if FileAccess.file_exists(save_path) else ""
	check(game.title_active,"launch starts at main menu")
	game._pointer_pressed(game.CAST_PREVIEW_RECT.get_center(),1)
	check(game.phase_selector_open,"main menu opens phase selector")
	game._pointer_pressed(game.phase_selector.stage_rect(5).get_center(),1)
	check(game.stage_data.number==6 and game.test_run and not game.title_active,"menu enters F06 as test only")
	if game.stage_data.number!=6:
		game.queue_free()
		await process_frame
		quit(1)
		return
	check(game.hero_pos==Stage.RESPAWN,"initial position")
	check(game.f06_art.ready and game.f06_art.textures.size()==8,"all eight F06 textures load in the real scene")
	check(game._theatre_status().contains("ARTE 8/8"),"F06 artwork indicator")
	for key in ["ceu","rua","oficina","fosso","lajes","andaimes","paredes","oficina_props"]:
		var texture: Texture2D = game.f06_art.textures.get(key)
		check(texture!=null and texture.get_width()>0 and texture.get_height()>0,"ready texture: "+key)
	var geometry := {"lajes":Vector2(256,60),"andaimes":Vector2(256,18),"paredes":Vector2(256,64),"oficina_props":Vector2(512,384)}
	for name in geometry:
		var texture: Texture2D = game.f06_art.textures.get(name)
		if texture!=null:
			check(texture.get_size()==geometry[name],"native atlas dimensions: "+name)
	var prop_sheet: Texture2D = game.f06_art.textures.get("oficina_props")
	if prop_sheet!=null and prop_sheet.get_size()==geometry.oficina_props:
		var pixels := prop_sheet.get_image()
		for i in range(12):
			var cell := Rect2i((i%4)*128,floori(float(i)/4.0)*128,128,128)
			var region := pixels.get_region(cell)
			var bounds := region.get_used_rect()
			check(bounds.size.x>=10 and bounds.size.y>=8,"nonempty artwork in prop cell "+str(i))
			check(region.get_pixel(0,0).a<0.1 and region.get_pixel(127,127).a<0.1,"transparent padding in prop cell "+str(i))
	check(game._hud_v3_ready(),"existing HUD textures active")
	check(game.stage_data.checkpoints()==[Stage.MAIN_CHECKPOINT],"one checkpoint")
	check(game.enemy_positions.size()==2 and Stage.enemy_types()==["capanga_leve","capanga"],"two approved workshop combat roles")
	check(Stage.low_beams()==[Stage.COMPRESSOR_DUCT] and Stage.COMPRESSOR_DUCT.end.y==410.0,"duct at crawl height, not a decorative collision")
	check(Stage.combat_pickups()==[Stage.CORNETA,Stage.MARRETA],"real optional tools")
	check(Stage.ground().size()==5 and Stage.WORLD_WIDTH==7040.0 and not Stage.platforms().is_empty(),"two pits, extended workshop and upper traversal built")
	check(Stage.moving_platforms().size()==3,"functional lifts")
	check(Stage.impulse_pads().size()==6,"six parked cars with bounceable hoods")
	for coin in Stage.medals():
		check(game._has_support(coin.x,coin.y+62.0),"collectible has floor at chest height: "+str(coin))
	for ladder in Stage.ladders():
		var x := ladder.get_center().x
		check(game._has_support(x,ladder.position.y) and game._has_support(x,ladder.end.y),"both ladder ends connect: "+str(ladder))

	for viewport_probe in [Vector2(500,300),Vector2(1300,500),Vector2(2500,100),Vector2(3760,500),Vector2(4119,300),Vector2(5600,115),Vector2(6300,300)]:
		place(game,viewport_probe)
		game._update_camera(0.0)
		game.queue_redraw()
		await process_frame
	for prop in Stage.PROP_SUPPORTS:
		var top: Rect2 = prop.top
		place(game,Vector2(top.get_center().x,top.position.y-15.0))
		game.grounded = false
		game.vertical_speed = 100.0
		for _tick in range(12):
			game._physics_process(DT)
		check(game.grounded and absf(game.hero_pos.y-top.position.y)<1.0,"functional workshop prop: "+str(prop.kind))
	for car in Stage.PARKED_CARS:
		var roof: Rect2=Stage.roof_rect(car)
		var hood: Rect2=Stage.hood_rect(car)
		check(roof.end.x<=hood.position.x,"parked car roof and hood are distinct surfaces")
		place(game,Vector2(roof.get_center().x,roof.position.y-15.0))
		game.grounded=false
		game.vertical_speed=100.0
		for _tick in range(12):
			game._physics_process(DT)
		check(game.grounded and absf(game.hero_pos.y-roof.position.y)<1.0,"roof supports landing at "+str(roof.position.x))
	for i in range(Stage.moving_platforms().size()):
		game._restart_stage()
		var initial: Rect2 = game.moving_platform_rects[i]
		place(game,Vector2(initial.get_center().x,initial.position.y))
		for _tick in range(180):
			game._physics_process(DT)
		var deck: Rect2 = game.moving_platform_rects[i]
		var boarding_point := Vector2(deck.get_center().x,deck.position.y)
		check(initial.position.distance_to(deck.position)>10.0,"moving deck translates: "+str(i))
		check(game.hero_pos.distance_to(boarding_point)<1.0 and game.grounded,"moving deck carries Chapolin: "+str(i))
	verify_workshop_hazards(game)
	verify_hood(game)
	game._respawn()
	check(game.hero_pos==Stage.RESPAWN,"respawn before the checkpoint")
	var stations: Array[Vector3] = Stage.levers()
	var door: Rect2 = Stage.exit_door()
	var gate: Rect2 = Stage.lever_gate()
	place(game,Vector2(gate.position.x-35.0,gate.end.y))
	game.move_axis = 1.0
	for _tick in range(38):
		game._physics_process(DT)
	check(game.hero_pos.x<gate.position.x and not game._lever_gate_open(),"closed garage gate actually stops Chapolin")
	place(game,Vector2(door.get_center().x,door.end.y))
	game._update_level_progress()
	check(not game.stage_complete and not game._tutorial_exit_ready(),"cannot finish via the exit without repairs")
	use_station(game,stations[2])
	check(not game.lever_states[2] and is_zero_approx(game.f06_test_elapsed),"ignition blocked before repairs")
	use_station(game,stations[0],true)
	check(game.lever_states[0] and not game.lever_states[1],"first workshop station registers via the touch Use button")
	use_station(game,stations[2])
	check(not game.lever_states[2],"one repair is not enough to start car")
	place(game,Stage.MAIN_CHECKPOINT)
	game._update_level_progress()
	check(game.checkpoint_active and game.respawn_point==Stage.MAIN_CHECKPOINT,"checkpoint activated")
	game._respawn()
	check(game.hero_pos==Stage.MAIN_CHECKPOINT and game.lever_states[0],"checkpoint respawn keeps first repair")
	use_station(game,stations[1])
	check(game.lever_states[0] and game.lever_states[1] and not game.lever_states[2],"second repair registers separately")
	use_station(game,stations[2])
	check(not game.lever_states[2],"ignition waits for the added alignment station")
	use_station(game,stations[3])
	check(game.lever_states[3] and not game.lever_states[2],"upper alignment completes independently")
	use_station(game,stations[2])
	check(game.lever_states.count(true)==4 and game.f06_test_elapsed>=0.0,"ignition starts the car test")
	check(not game._tutorial_exit_ready() and not game.stage_complete,"ignition does not instantly finish")
	for _tick in range(ceili(Stage.TEST_DURATION/DT)+10):
		game._physics_process(DT)
	check(game._tutorial_exit_ready() and not game.stage_complete,"successful car test unlocks exit only")
	place(game,Vector2(door.get_center().x,door.end.y))
	game._update_level_progress()
	check(game.stage_complete and game.test_run,"normal exit completes test")

	game._restart_stage()
	check(not game.checkpoint_active and game.hero_pos==Stage.RESPAWN and game.lever_states.count(true)==0 and is_zero_approx(game.f06_test_elapsed),"manual restart clears only test attempt")
	game._select_test_phase(5)
	check(game.stage_data.number==5 and game.f05_art.ready and game.test_run,"F05 still launches with its art")
	game._select_test_phase(1)
	check(game.stage_data.number==1 and game.test_run,"F01 still launches")
	game.queue_free()
	await process_frame
	var save_after := FileAccess.get_sha256(save_path) if FileAccess.file_exists(save_path) else ""
	check(save_before==save_after,"test run does not change campaign save")
	print("CA-F06-LAYOUT-001: ","OK" if failures.is_empty() else "FALHA ("+str(failures.size())+")")
	quit(0 if failures.is_empty() else 1)
