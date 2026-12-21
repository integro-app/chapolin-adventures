extends SceneTree

const Stage = preload("res://scripts/stage_f06.gd")
const DT := 1.0/60.0
var game
var ticks := 0

func _initialize() -> void:
	call_deferred("_run")

func tick() -> void:
	game._physics_process(DT)
	ticks += 1

func walk_to(x: float, y: float, is_goal := false) -> bool:
	for _frame in range(1800):
		if is_goal and game.stage_complete:
			return true
		var gap: float = x - game.hero_pos.x
		if absf(gap)<=9.0 and game.grounded and absf(game.hero_pos.y-y)<2.0:
			game.move_axis=0.0
			return true
		game.move_axis=clampf(gap/24.0,-1.0,1.0) if absf(gap)>3 else 0.0
		# If Chapolin auto-grabs during the pit drop, simply let go.
		if game.ledge_hanging:
			game.climb_down_held=true
		else:
			game.climb_down_held=false
		tick()
		if game.game_over:
			break
	print("F06RUN: could not walk to ",Vector2(x,y), " from ",game.hero_pos)
	return false

func climb_to(y: float, up: bool) -> bool:
	game.move_axis = 0.0
	game.climb_up_held = up
	game.climb_down_held = not up
	for _frame in range(450):
		tick()
		if not game.climbing and game.grounded and absf(game.hero_pos.y-y)<2.0:
			game.climb_up_held = false
			game.climb_down_held = false
			return true
	print("F06RUN: could not climb to ",y," from ",game.hero_pos)
	return false

func use_station() -> void:
	var event := InputEventKey.new()
	event.keycode = KEY_E
	event.pressed = true
	game._input(event)

func route() -> bool:
	var stations: Array[Vector3] = Stage.levers()
	if not walk_to(stations[0].x,stations[0].y):
		return false
	use_station()
	if not game.lever_states[0]:
		return false
	if not walk_to(1455.0,500.0) or not climb_to(300.0,true):
		return false
	if not walk_to(Stage.MAIN_CHECKPOINT.x,Stage.MAIN_CHECKPOINT.y) or not game.checkpoint_active:
		return false
	if not walk_to(2220.0,300.0) or not climb_to(100.0,true):
		return false
	if not walk_to(stations[1].x,stations[1].y):
		return false
	use_station()
	if not game.lever_states[1]:
		return false
	if not walk_to(2790.0,100.0) or not climb_to(300.0,false):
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
	var ok: bool = game.stage_data.number==6 and game.test_run and route() and game.lives==5 and game.checkpoint_active
	game.queue_redraw()
	await process_frame
	print("CA-F06-RUN: ","OK" if ok else "FALHA"," pos=",game.hero_pos," checkpoint=",game.checkpoint_active," lives=",game.lives," ticks=",ticks)
	game.queue_free()
	await process_frame
	quit(0 if ok else 1)
