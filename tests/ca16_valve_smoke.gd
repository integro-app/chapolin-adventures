extends SceneTree
const Anim = preload("res://scripts/animation_catalog.gd")
const Lab = preload("res://scripts/animation_lab_001.gd")
var failed := false
func check(ok:bool,message:String)->void:
	if not ok:
		failed=true
		push_error("CA16-VALVE: "+message)
func _initialize()->void: call_deferred("_run")
func place(game,index:int,side:float)->void:
	var p:Vector3=game.lever_points[index]
	game.hero_pos=Vector2(p.x+side,p.y)
	game.grounded=true
	game.horizontal_velocity=0.0
	game.hurt_grace=30.0
	game.gamepad_move_axis=0.0
	game.move_axis=0.0
func press(game)->void:
	var e:=InputEventKey.new()
	e.keycode=KEY_E
	e.pressed=true
	game._input(e)
func tick(game,n:int)->void:
	for j in range(n): game._physics_process(1.0/60.0)
func _run()->void:
	set_meta("ca_start_test_stage",8)
	var game=load("res://scenes/main.tscn").instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game._finish_story()
	var tex:Texture2D=game.hero_animation_textures.get("valve_turn")
	check(tex!=null and tex.get_size()==Vector2(1536,192),"valid eight-frame atlas")
	check(Lab.gameplay_spec("valve_turn").frames==8,"lab catalog")
	check(Anim.valve_turn_frame(0.8)==0 and Anim.valve_turn_frame(0.0)==7,"frame timing")
	check(is_zero_approx(Anim.valve_turn_angle(0.8)) and is_equal_approx(Anim.valve_turn_angle(0.3),PI/2),"wheel rotation")
	place(game,2,-29)
	press(game)
	check(not game.lever_states[2] and game.ability_animation_state!="valve_turn","incomplete mission denies action")
	game.lever_states[0]=true
	game.lever_states[1]=true
	var initial:Vector2=game.hero_pos
	press(game)
	check(game.ability_animation_state=="valve_turn" and not game.lever_states[2] and game.facing==1,"keyboard left approach")
	tick(game,20)
	check(not game.lever_states[2] and game.valve_turn_index==2,"still turning before contact")
	press(game)
	check(not game.lever_states[2],"repeat does not skip timing")
	tick(game,12)
	check(game.lever_states[2] and game.pending_lever_index==-1,"commits once after quarter rotation")
	tick(game,20)
	check(game.ability_animation_state=="" and game.valve_turn_index==-1 and game.hero_pos.distance_to(initial)<1.0,"recovery and fixed player root")
	game._restart_stage()
	game._finish_story()
	game.lever_states[0]=true
	game.lever_states[1]=true
	place(game,2,29)
	press(game)
	check(game.ability_animation_state=="valve_turn" and game.facing==-1,"right approach is mirrored")
	game.hurt_grace=0.0
	game._take_damage(game.hero_pos.x+100,false)
	check(game.pending_lever_index==-1 and game.valve_turn_index==-1 and not game.lever_states[2],"damage interrupts without mission activation")
	game._select_test_phase(9)
	game._finish_story()
	place(game,0,-29)
	press(game)
	check(not game.lever_states[0] and game.ability_animation_state!="valve_turn","F09 crate plate required")
	# Prepare a valid test state by moving the actual crate on its pressure plate.
	var plate:Rect2=game.pressure_plates[0]
	var block:Rect2=game.crates[0]
	game.crates[0]=Rect2(Vector2(plate.get_center().x-block.size.x/2.0,plate.position.y-block.size.y),block.size)
	# Use the same game gate state as the normal puzzle path (controlled test).
	game.puzzle_gate_open=true
	place(game,0,-29)
	game._pointer_pressed(game.HUD_V3_USE_RECT.get_center(),9)
	check(game.ability_animation_state=="valve_turn" and not game.lever_states[0],"F09 mobile touch starts valve")
	tick(game,52)
	check(game.lever_states[0] and game.ability_animation_state=="","F09 valve completes")
	place(game,1,-29)
	press(game)
	check(game.ability_animation_state=="valve_turn","roof valve uses same atlas")
	tick(game,52)
	check(game.lever_states[1],"roof valve closes after animation")
	game.queue_free()
	await process_frame
	print("CA16-VALVE-001: ","FALHA" if failed else "OK")
	quit(1 if failed else 0)
