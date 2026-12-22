extends SceneTree
const ContextDriver=preload("res://tests/ca16_context_test_driver.gd")

const Stage = preload("res://scripts/stage_f06.gd")
const Hazards = preload("res://scripts/f06_workshop_hazards.gd")
const DT := 1.0/60.0
var game
var ticks := 0
var crawled := false
var rode_lift := false
var rode_tray := false
var bought_time := false
var attack_at := -100

func _initialize() -> void:
	call_deferred("_run")

func tick() -> void:
	game._physics_process(DT)
	ticks += 1

func axis(which: int,value: float) -> void:
	var event := InputEventJoypadMotion.new()
	event.axis=which
	event.axis_value=value
	game._input(event)

func button(which: int,pressed:=true) -> void:
	var event := InputEventJoypadButton.new()
	event.button_index=which
	event.pressed=pressed
	game._input(event)

func move(x: float,y:=0.0) -> void:
	axis(JOY_AXIS_LEFT_X,x)
	axis(JOY_AXIS_LEFT_Y,y)

func combat(direction: float) -> void:
	if not game.grounded or ticks-attack_at<16 or game._nearby_lever_index()>=0:
		return
	for i in range(game.enemy_positions.size()):
		if not game.enemy_active[i]:
			continue
		var delta: Vector2=game.enemy_positions[i]-game.hero_pos
		if delta.x*direction>=0 and delta.x*float(game.facing)>0 and absf(delta.y)<15.0 and absf(delta.x)<65.0:
			button(JOY_BUTTON_X)
			button(JOY_BUTTON_X,false)
			attack_at=ticks
			return

func walk_to(x: float, y: float, is_goal := false, crawl := false) -> bool:
	for _frame in range(1800):
		if is_goal and game.stage_complete:
			return true
		var gap: float = x - game.hero_pos.x
		if absf(gap)<=9.0 and game.grounded and absf(game.hero_pos.y-y)<2.0:
			move(0.0)
			return true
		var direction := clampf(gap/24.0,-1.0,1.0) if absf(gap)>4.1 else 0.0
		move(direction,1.0 if game.ledge_hanging or crawl else 0.0)
		if not crawl and direction!=0.0:
			combat(signf(direction))
		tick()
		if crawl and game.crawling:
			crawled=true
		if game.game_over:
			break
	print("F06RUN: could not walk to ",Vector2(x,y), " from ",game.hero_pos)
	return false

func climb_to(y: float, up: bool) -> bool:
	move(0.0,-1.0 if up else 1.0)
	for _frame in range(450):
		tick()
		if not game.climbing and game.grounded and absf(game.hero_pos.y-y)<2.0:
			move(0.0)
			return true
	print("F06RUN: could not climb to ",y," from ",game.hero_pos)
	return false

func use_station() -> void:
	var index:int=game._nearby_lever_index()
	if index<0 or not ContextDriver.position_for(game,index,tick,1.0 if game.stage_data.number==6 and index==0 else -1.0):
		return
	var event := InputEventKey.new()
	event.keycode = KEY_E
	event.pressed = true
	game._input(event)
	for frame in range(150):
		if not game._context_action_active():break
		tick()

func cross_when_clear(kind: String, spec: Dictionary, y: float) -> bool:
	var x: float=spec.x
	var approach := 66.0 if kind=="door" else 43.0
	if not walk_to(x-approach,y):
		return false
	move(0.0)
	for _frame in range(480):
		var phase := fposmod(game.hazard_clock+float(spec.offset),float(spec.period))
		var clear := false
		match kind:
			"door":
				clear = phase<1.4
			"oil":
				clear = phase>Hazards.OIL_END
			"spark":
				clear = phase>Hazards.SPARK_OFF
		if clear:
			return walk_to(x+approach,y)
		tick()
	print("F06RUN: hazard never became safe: ",kind," at ",x)
	return false

func bounce_to_alignment() -> bool:
	var hood := Stage.hood_rect(Stage.PARKED_CARS[4])
	if not walk_to(hood.get_center().x,300.0):
		return false
	move(0.0)
	button(JOY_BUTTON_A)
	var bounced := false
	for _frame in range(300):
		tick()
		bounced=bounced or (game.impulse_visual_index==4 and game.vertical_speed<0.0)
		if game.grounded and absf(game.hero_pos.y-115.0)<1.0:
			return bounced
	print("F06RUN: hood missed alignment deck from ",game.hero_pos)
	return false

func coast_to_dock(index: int,point: Vector2,arrive: float,horizontal: bool) -> bool:
	# Normal boarding by movement while the platform rests at the start.
	var spec: Dictionary=Stage.moving_platforms()[index]
	move(0.0)
	var docked := false
	for _frame in range(700):
		var r: Rect2=game.moving_platform_rects[index]
		if (not horizontal and absf(r.position.y-point.y)<1.0) or (horizontal and absf(r.position.x-float(spec.min_x))<1.0):
			docked=true
			break
		tick()
	if not docked or not walk_to(point.x,point.y):
		return false
	var origin: Vector2=game.hero_pos
	for _frame in range(680):
		tick()
		if game.grounded and absf(game.hero_pos.y-(point.y if horizontal else arrive))<2.0:
			if horizontal and game.hero_pos.x>origin.x+75.0 and game.moving_platform_rects[index].position.x>=float(spec.max_x)-0.5:
				return true
			if not horizontal and game.hero_pos.y<origin.y-170.0:
				return true
	print("F06RUN: failed route over powered workshop machine ",index," actor=",game.hero_pos," from ",origin)
	return false

func optional_horn() -> bool:
	if not walk_to(1740.0,300.0) or not game.horn_unlocked:
		return false
	var charges: int=game.horn_charges
	button(JOY_BUTTON_B)
	move(0.0)
	for _frame in range(90):
		tick()
		if game.horn_charges<charges:
			bought_time=game.enemy_stun[0]>0.0 and game.enemy_active[0]
			return bought_time
	return false

func route() -> bool:
	var stations: Array[Vector3] = Stage.levers()
	if not walk_to(1169.0,300.0) or not climb_to(500.0,false) or not walk_to(stations[0].x,stations[0].y,false,true) or not crawled:
		return false
	use_station()
	if not game.lever_states[0]:
		return false
	if not walk_to(1455.0,500.0) or not climb_to(300.0,true):
		return false
	if not optional_horn() or not walk_to(2005.0,300.0) or not coast_to_dock(0,Vector2(2084,300),100.0,false):
		return false
	rode_lift=true
	if not walk_to(stations[1].x,stations[1].y) or not game.hammer_unlocked:
		return false
	use_station()
	if not game.lever_states[1]:
		return false
	if not walk_to(2790.0,100.0) or not climb_to(300.0,false):
		return false
	if not walk_to(3099.0,300.0) or not climb_to(158.0,true) or not walk_to(3209.0,158.0):
		return false
	if not coast_to_dock(1,Vector2(3268,158),0,true) or not walk_to(3507.0,158.0) or not climb_to(300.0,false):
		return false
	rode_tray=true
	if not walk_to(Stage.MAIN_CHECKPOINT.x,Stage.MAIN_CHECKPOINT.y) or not game.checkpoint_active:
		return false
	if not walk_to(3778.0,500.0) or not walk_to(3872.0,500.0) or not climb_to(300.0,true):
		return false
	if not cross_when_clear("oil",Hazards.OIL[1],300.0):
		return false
	if not cross_when_clear("door",Hazards.DOORS[1],300.0):
		return false
	if not bounce_to_alignment() or not walk_to(stations[3].x,stations[3].y):
		return false
	use_station()
	if not game.lever_states[3]:
		return false
	if not walk_to(stations[2].x,stations[2].y):
		return false
	use_station()
	if not game.lever_states[2]:
		return false
	for _frame in range(ceili(Stage.TEST_DURATION/DT)+5):
		tick()
	if not game._tutorial_exit_ready():
		return false
	var goal: Rect2 = Stage.exit_door()
	return walk_to(goal.get_center().x,goal.end.y,true) and game.stage_complete

func _run() -> void:
	game = (load("res://scenes/main.tscn") as PackedScene).instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game.sound_enabled=false
	game._pointer_pressed(game.CAST_PREVIEW_RECT.get_center(),1)
	game._pointer_pressed(game.phase_selector.stage_rect(5).get_center(),1)
	var ok: bool = game.stage_data.number==6 and game.test_run and route() and game.lives==5 and game.health==3 and game.checkpoint_active
	game.queue_redraw()
	await process_frame
	print("CA-F06-RUN: ","OK" if ok else "FALHA"," pos=",game.hero_pos," checkpoint=",game.checkpoint_active," lives=",game.lives," hearts=",game.health," crawl=",crawled," hoist=",rode_lift," tray=",rode_tray," horn=",bought_time," CH=",game.medal_count," ticks=",ticks)
	game.queue_free()
	await process_frame
	quit(0 if ok else 1)
