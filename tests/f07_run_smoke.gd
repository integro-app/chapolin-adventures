extends SceneTree

const Stage = preload("res://scripts/stage_f07.gd")
const Setpieces = preload("res://scripts/f07_setpieces.gd")
const DT := 1.0/60.0
var game
var ticks := 0
var crossed_roof := false
var avoided_vases := 0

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
	print("F07RUN: could not walk to ",Vector2(x,y), " from ",game.hero_pos)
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
	print("F07RUN: could not climb to ",y," from ",game.hero_pos)
	return false

func use_station() -> void:
	var event := InputEventKey.new()
	event.keycode = KEY_E
	event.pressed = true
	game._input(event)


func cross_vase(spec: Dictionary) -> bool:
	var x := float(spec.x)
	var floor_y := float(spec.floor)
	if not walk_to(x-57.0,floor_y):
		return false
	game.move_axis=0.0
	for _frame in range(ceili(float(spec.period)/DT)+5):
		var vase := Setpieces.vase_state(spec,game.hazard_clock)
		# Cross once the vase has shattered, or very early while it is still
		# steady. Idle alone could mean it is about to enter its warning state.
		if vase.phase=="broken" or (vase.phase=="idle" and float(vase.age)<0.55):
			if walk_to(x+58.0,floor_y):
				avoided_vases+=1
				return true
			return false
		tick()
	print("F07RUN: no safe window at vase x=",x)
	return false

func route() -> bool:
	var markers: Array[Vector3] = Stage.levers()
	if game._tutorial_exit_ready() or game.stage_data.checkpoints().size()!=1:
		return false
	if not cross_vase(Setpieces.VASES[0]) or not walk_to(markers[0].x,markers[0].y):
		return false
	use_station()
	if not game.lever_states[0] or not game._lever_gate_open():
		return false
	if not walk_to(1284.0,500.0) or not climb_to(300.0,true):
		return false
	if not cross_vase(Setpieces.VASES[1]) or not walk_to(markers[1].x,markers[1].y):
		return false
	if game.checkpoint_active or game.respawn_point!=Stage.RESPAWN:
		return false
	use_station()
	if not game.lever_states[1] or game._tutorial_exit_ready() or game.checkpoint_active:
		return false
	if not walk_to(Stage.MAIN_CHECKPOINT.x,Stage.MAIN_CHECKPOINT.y) or not game.checkpoint_active or game.respawn_point!=Stage.MAIN_CHECKPOINT:
		return false
	if not walk_to(2950.0,300.0) or not climb_to(100.0,true):
		return false
	if not walk_to(markers[2].x,markers[2].y):
		return false
	use_station()
	if not game.lever_states[2] or game._tutorial_exit_ready():
		return false
	# Normal movement over the roof connector. Jump only if needed.
	for _frame in range(950):
		if game.stage_complete:
			return crossed_roof
		if game.hero_pos.x>=3760.0 and game.hero_pos.x<3793.0 and game.hero_pos.y<=101.0 and not crossed_roof:
			crossed_roof=true
			if not cross_vase(Setpieces.VASES[2]):
				return false
		game.move_axis=1.0
		if game.ledge_hanging or (game.grounded and game.hero_pos.x>3570.0 and game.hero_pos.x<3611.0):
			game.jump_requested=true
		tick()
		if absf(game.hero_pos.y-300.0)<1.0 and game.hero_pos.x>3970.0:
			if not walk_to(4140.0,300.0) or not climb_to(100.0,true):
				return false
	return false

func _run() -> void:
	game = (load("res://scenes/main.tscn") as PackedScene).instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game.sound_enabled=false
	game._pointer_pressed(game.CAST_PREVIEW_RECT.get_center(),1)
	game._pointer_pressed(game.phase_selector.stage_rect(6).get_center(),1)
	var ok: bool = game.stage_data.number==7 and game.test_run and route() and game.lives==5 and game.health==3 and game.damage_taken_count==0 and avoided_vases==3 and game.checkpoint_active and is_equal_approx(game.f07_chase_clock,Stage.CHASE_DURATION)
	var result := "%s flags=%s checkpoint=%s lives=%d hearts=%d damage=%d vases=%d/3 ticks=%d" % [game.hero_pos,game.lever_states,game.checkpoint_active,game.lives,game.health,game.damage_taken_count,avoided_vases,ticks]
	game.queue_redraw()
	await process_frame
	game._restart_stage()
	ok=ok and game.lever_states.count(true)==0 and game.f07_chase_clock==0.0 and game.hero_pos==Stage.RESPAWN
	var home: Vector3=Stage.levers()[1]
	game.hero_pos=Vector2(home.x,home.y)
	game.grounded=true
	use_station()
	var exit_rect := Stage.exit_door()
	game.hero_pos=Vector2(exit_rect.get_center().x,exit_rect.end.y)
	game._update_level_progress()
	ok=ok and not game.lever_states[1] and not game.stage_complete
	print("CA-F07-RUN: ","OK" if ok else "FALHA"," ",result)
	game.queue_free()
	await process_frame
	quit(0 if ok else 1)
