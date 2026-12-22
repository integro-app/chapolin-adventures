extends SceneTree
const Driver=preload("res://tests/ca16_context_test_driver.gd")
var failed:=false
func check(ok:bool,msg:String)->void:
	if not ok:
		failed=true
		push_error("CA16-ALIGN: "+msg)
func _initialize()->void:call_deferred("_run")
func _place(game,index:int,offset:float)->void:
	var point:Vector3=game.lever_points[index]
	game.hero_pos=Vector2(point.x+offset,point.y)
	game.grounded=true
	game.hurt_grace=30.0
	game.horizontal_velocity=0.0
	game.move_axis=0.0
	game.gamepad_move_axis=0.0
func _press(game)->void:
	game._pointer_pressed(game.HUD_V3_USE_RECT.get_center(),10)
func _exercise(game,index:int,label:String,preferred_side:float=-1.0)->void:
	_place(game,index,0.0)
	var before:Vector2=game.hero_pos
	check(not game._context_action_available(),label+" hidden at center")
	_press(game)
	check(not game._context_action_active() and not game.lever_states[index] and game.hero_pos==before,label+" wrong spot cannot activate or auto-move")
	var ready:bool=Driver.position_for(game,index,func():game._physics_process(1.0/60.0),preferred_side)
	if not ready:print("STANCE DIAG ",label," pos=",game.hero_pos," hv=",game.horizontal_velocity," grounded=",game.grounded," crouch=",game.is_crouching," under=",game._under_low_beam(game.hero_pos.x,game.hero_pos.y)," raw=",game._nearby_lever_index()," flags=",game.lever_states)
	check(ready and game._context_action_index()==index,label+" button appears at correct stance")
	if not ready:return
	var pos:Vector2=game.hero_pos
	_press(game)
	check(game.ability_animation_state in ["lever_pull","lever_push","button_press","valve_turn"] and not game.lever_states[index],label+" no silent activation")
	for i in range(80):
		if not game._context_action_active():break
		game._physics_process(1.0/60.0)
	check(game.lever_states[index] and game.hero_pos.distance_to(pos)<1.0,label+" actual animation without foot displacement")
	check(not game._context_action_available(),label+" button hides after action")
func _run()->void:
	set_meta("ca_start_test_stage",1)
	var game=load("res://scenes/main.tscn").instantiate()
	root.add_child(game)
	game.set_physics_process(false);game.set_process(false);game._select_test_phase(1);game._finish_story()
	_exercise(game,0,"F01 lever")
	game._select_test_phase(4);game._finish_story()
	_exercise(game,0,"F04 lever")
	game._select_test_phase(5);game._finish_story()
	_exercise(game,0,"F05 lever")
	game._select_test_phase(6);game._finish_story()
	_exercise(game,0,"F06 compressor",1.0)
	game._select_test_phase(8);game._finish_story()
	_exercise(game,0,"F08 panel")
	_exercise(game,1,"F08 market")
	_exercise(game,2,"F08 valve")
	game._select_test_phase(9);game._finish_story()
	game.puzzle_gate_open=true
	_exercise(game,0,"F09 valve")
	_place(game,1,-29)
	game.grounded=false
	game.hero_pos.y-=30.0
	check(not game._context_action_available(),"airborne hides action")
	_press(game)
	check(not game.lever_states[1] and not game._context_action_active(),"airborne cannot activate")
	game.queue_free()
	await process_frame
	set_meta("ca_start_test_stage",2)
	var studio=load("res://scenes/main.tscn").instantiate()
	root.add_child(studio)
	studio.set_physics_process(false);studio.set_process(false);studio._finish_story()
	# Existing three reflectors are a prerequisite for the projector.
	studio.lever_states[2]=true
	studio.lever_states[3]=true
	studio.lever_states[4]=true
	_exercise(studio,1,"F02 projector",1.0)
	_exercise(studio,0,"F02 basement access")
	studio.queue_free()
	await process_frame
	print("CA16-ALIGN-001: ","FALHA" if failed else "OK")
	quit(1 if failed else 0)
