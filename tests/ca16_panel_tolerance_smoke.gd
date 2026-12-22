extends SceneTree
const Anim=preload("res://scripts/animation_catalog.gd")
var failed:=false
var cases:=0
func check(ok:bool,label:String)->void:
	if not ok:
		failed=true
		push_error("CA16-TOLERANCE: "+label)
func _initialize()->void:call_deferred("_run")
func _place(g,index:int,offset:float,velocity:float=0.0)->void:
	var point:Vector3=g.lever_points[index]
	g.hero_pos=Vector2(point.x+offset,point.y)
	g.grounded=true
	g.is_crouching=false
	g.crawling=false
	g.horizontal_velocity=velocity
	g.hurt_grace=30.0
	g.move_axis=0.0
	g.gamepad_move_axis=0.0
func _press(g,mode:int)->void:
	match mode:
		0:
			g._pointer_pressed(g.HUD_V3_USE_RECT.get_center(),10)
		1:
			var key:=InputEventKey.new();key.keycode=KEY_E;key.pressed=true;g._input(key)
		2:
			var joy:=InputEventJoypadButton.new();joy.button_index=JOY_BUTTON_RIGHT_STICK;joy.pressed=true;g._input(joy)
func _tick(g,n:int)->void:
	for i in range(n):g._physics_process(1.0/60.0)
func _setup_prereqs(g,index:int)->void:
	if g.stage_data.number==6 and index==2:
		for i in [0,1,3]:g.lever_states[i]=true
	if g.stage_data.number==8 and index==1:g.lever_states[0]=true
func _case(g,index:int,side:float,d:float,mode:int)->void:
	g._restart_stage();g._finish_story();_setup_prereqs(g,index)
	_place(g,index,0.0)
	check(not g._context_action_available(),"button stays hidden at center")
	_press(g,mode)
	check(not g.lever_states[index] and not g._context_action_active(),"wrong position cannot activate")
	_place(g,index,side*d,100.0*side)
	var label:="F%d panel %d side %.0f distance %.0f"%[g.stage_data.number,index,side,d]
	check(g._has_support(g.hero_pos.x,g.hero_pos.y) and not g._under_low_beam(g.hero_pos.x,g.hero_pos.y),label+" stance unobstructed")
	check(g._context_action_index()==index,label+" visible while walking")
	var feet:Vector2=g.hero_pos
	_press(g,mode)
	var short_reach:=Anim.button_short_reach(d)
	check(g.ability_animation_state=="button_press" and g.button_press_short==short_reach and g.facing==int(-side),label+" correct mirrored press")
	check(not g.lever_states[index],label+" no instant activation")
	_tick(g,8)
	check(not g.lever_states[index],label+" before contact")
	_press(g,mode)
	_tick(g,16)
	check(g.lever_states[index] and g.pending_lever_index==-1,label+" synchronized activation")
	_tick(g,18)
	check(g.ability_animation_state=="" and g.hero_pos.distance_to(feet)<1.0,label+" fixed feet and recovery")
	check(not g._context_action_available(),label+" once only")
	cases+=1
func _run()->void:
	check(Anim.button_press_frame(0.30,true)==2 and Anim.button_press_frame(0.30,false)==3,"short/long contact frames")
	check(is_equal_approx(Anim.button_press_duration(true),0.50),"short recovery duration")
	set_meta("ca_start_test_stage",6)
	var g=load("res://scenes/main.tscn").instantiate()
	root.add_child(g);g.set_physics_process(false);g.set_process(false);g._finish_story()
	check(g._context_action_range(0)==Vector2(31,46),"broader F06 range")
	for index in [0,1,2,3]:
		for side in [-1.0,1.0]:
			for distance in [31.0,46.0]:
				_case(g,index,side,distance,cases%3)
	g._select_test_phase(8);g._finish_story()
	check(g._context_action_range(0)==Vector2(28,46),"broader F08 range")
	for index in [0,1]:
		for side in [-1.0,1.0]:
			for distance in [28.0,46.0]:
				_case(g,index,side,distance,cases%3)
	g._restart_stage();g._finish_story()
	_place(g,0,-47.0)
	check(not g._context_action_available(),"too far hidden")
	_place(g,0,-27.0)
	check(not g._context_action_available(),"too near hidden")
	_place(g,0,-35.0)
	g.grounded=false
	check(not g._context_action_available(),"airborne hidden")
	check(g._context_action_range(2)==Vector2(25,33),"valve unchanged")
	g._select_test_phase(5);g._finish_story()
	check(g._context_action_range(0)==Vector2(20,30),"lever unchanged")
	g.queue_free();await process_frame
	print("CA16-TOLERANCE-001: ","FALHA" if failed else "OK"," | cases=",cases)
	quit(1 if failed else 0)
