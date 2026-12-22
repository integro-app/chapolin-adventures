extends SceneTree
const ContextDriver=preload("res://tests/ca16_context_test_driver.gd")

const Stage = preload("res://scripts/stage_f07.gd")
const Setpieces = preload("res://scripts/f07_setpieces.gd")
const DT := 1.0/60.0
var game
var ticks := 0
var crossed_roof := false
var jumped_roof_gap := false
var new_roof_jumps := 0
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
	var index:int=game._nearby_lever_index()
	if index<0 or not ContextDriver.position_for(game,index,tick,1.0 if game.stage_data.number==6 and index==0 else -1.0):
		return
	var event := InputEventKey.new()
	event.keycode = KEY_E
	event.pressed = true
	game._input(event)


func cross_vase(spec: Dictionary, approach := 57.0) -> bool:
	var x := float(spec.x)
	var floor_y := float(spec.floor)
	if not walk_to(x-approach,floor_y):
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

func jump_roof_gap(left := 3600.0,right := 3704.0) -> bool:
	game.desktop_run_held=true
	var issued := false
	var rose := false
	for _tick in range(400):
		game.move_axis=1.0
		if not issued and game.grounded and game.hero_pos.x>=left-12.0 and game.hero_pos.x<left+3.0:
			game.jump_requested=true
			issued=true
		elif issued and game.ledge_hanging:
			game.jump_requested=true
		tick()
		rose=rose or (issued and game.hero_pos.y<95.0)
		if game.grounded and game.hero_pos.x>right+5.0 and absf(game.hero_pos.y-100.0)<1.0:
			game.desktop_run_held=false
			game.move_axis=0.0
			jumped_roof_gap=issued and rose
			return jumped_roof_gap
		if issued and game.hero_pos.y>105.0:
			break
	game.desktop_run_held=false
	print("F07RUN: failed running jump across physical roof gap from ",game.hero_pos," jump=",issued," rose=",rose)
	return false

func route() -> bool:
	for x in range(3210,6208,5):
		var hold_x := Stage.villain_position(Stage.chase_limit(Vector2(x,100))).x
		if hold_x-float(x)>302.0:
			print("F07RUN: a waiting beat can leave frame at ",x)
			return false
	var markers: Array[Vector3] = Stage.levers()
	if game._tutorial_exit_ready() or game.stage_data.checkpoints().size()!=1:
		return false
	if not cross_vase(Setpieces.VASES[0]) or not walk_to(markers[0].x,markers[0].y):
		return false
	if not game.f07_has_key or not game.lever_states[0] or not game._lever_gate_open():
		print("F07RUN: no combined cellar-key pickup")
		return false
	if not walk_to(Stage.FORWARD_HATCH.x,500.0) or not climb_to(300.0,true):
		return false
	if not cross_vase(Setpieces.VASES[1]):
		return false
	if not walk_to(markers[1].x,markers[1].y):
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
	game.move_axis=0.0
	for _beat in range(ceili(2*Stage.CHASE_DURATION/DT)):
		tick()
	if game._tutorial_exit_ready() or game.stage_complete or game.f07_chase_clock>0.61:
		print("F07RUN: villain left before the hero pursued")
		return false
	# No bridge spans the opening; cross by an actual player-input running jump.
	if not jump_roof_gap():
		return false
	crossed_roof=true
	# The left waiting spot must be beyond the first breakaway section ending
	# at x3808, otherwise waiting for the vase would drop Chapolin to the balcony.
	if not cross_vase(Setpieces.VASES[2],30.0):
		return false
	for gap in Stage.NEW_GAPS:
		if not walk_to(gap.x-67,Stage.ROOF_Y) or not jump_roof_gap(gap.x,gap.y):
			print("F07RUN: failed extension gap ",gap)
			return false
		new_roof_jumps+=1
	var exit_rect := Stage.exit_door()
	if not walk_to(exit_rect.get_center().x,exit_rect.end.y,true):
		return false
	game.move_axis=0.0
	# A fast jump can reach the beiral before the villain's escape concludes.
	for _tick in range(ceili(Stage.CHASE_DURATION/DT)+10):
		if game.stage_complete:
			return crossed_roof
		tick()
	return false


func _run() -> void:
	game = (load("res://scenes/main.tscn") as PackedScene).instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game.sound_enabled=false
	game._pointer_pressed(game.CAST_PREVIEW_RECT.get_center(),1)
	game._pointer_pressed(game.phase_selector.stage_rect(6).get_center(),1)
	var ok: bool = game.stage_data.number==7 and game.test_run and route() and game.lives==5 and game.health==3 and game.damage_taken_count==0 and game.f07_has_key and new_roof_jumps==Stage.NEW_GAPS.size() and avoided_vases==3 and game.checkpoint_active and is_equal_approx(game.f07_chase_clock,Stage.CHASE_DURATION)
	var result := "%s flags=%s checkpoint=%s lives=%d hearts=%d damage=%d key=%s vases=%d/3 roof_jump=%s extra_jumps=%d ticks=%d" % [game.hero_pos,game.lever_states,game.checkpoint_active,game.lives,game.health,game.damage_taken_count,game.f07_has_key,avoided_vases,jumped_roof_gap,new_roof_jumps,ticks]
	game.queue_redraw()
	await process_frame
	if ok:
		# Real results-screen action opens the continuation on mobile/desktop.
		game.finish_clock=0.46
		game._pointer_pressed(game.F07_NEXT_TEST_RECT.get_center(),1)
		ok=game.stage_data.number==8 and game.test_run and not game.stage_complete
		game._select_test_phase(7)
	game._restart_stage()
	ok=ok and not game.f07_has_key and game.lever_states.count(true)==0 and game.f07_chase_clock==0.0 and game.hero_pos==Stage.RESPAWN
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
