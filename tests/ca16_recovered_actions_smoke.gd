extends SceneTree
const A=preload("res://scripts/hero_recovered_actions.gd")
const Catalog=preload("res://scripts/animation_catalog.gd")
var failed:=false
var checks:=0
func _initialize()->void:call_deferred("_run")
func check(ok:bool,label:String)->void:
	checks+=1
	if not ok:
		failed=true
		push_error("CA16-RECOVERED: "+label)
func axis(g, x:float, y:float)->void:
	for pair in [[JOY_AXIS_LEFT_X,x],[JOY_AXIS_LEFT_Y,y]]:
		var e:=InputEventJoypadMotion.new()
		e.axis=pair[0];e.axis_value=pair[1]
		g._input(e)
func jump(g)->void:
	var e:=InputEventJoypadButton.new()
	e.button_index=JOY_BUTTON_A;e.pressed=true;g._input(e)
func _run()->void:
	set_meta("ca_start_test_stage",1)
	var g=load("res://scenes/main.tscn").instantiate()
	root.add_child(g);g.set_process(false);g.set_physics_process(false);g.test_run=true;g.sound_enabled=false
	g._finish_story();g.title_active=false;g.enemy_active.fill(false)
	for state in ["fall_recovered","land_recovered","checkpoint_recovered","swim"]:
		var spec:=Catalog.chapolin_spec(state)
		check(g.hero_animation_textures.has(state) and g.hero_animation_textures[state].get_size()==Vector2(192*int(spec.atlas_frames),192),"loaded original atlas "+state)
		var img:=Image.load_from_file(spec.path)
		var hashes:Dictionary={}
		for j in range(int(spec.atlas_frames)):
			var f:=img.get_region(Rect2i(j*192,0,192,192))
			var b:=f.get_used_rect()
			check(b.size.x>0 and b.size.y>0 and b.position.x>0 and b.end.x<192,state+" full pose "+str(j))
			hashes[hash(f.get_data())]=true
		check(hashes.size()>=int(spec.atlas_frames)-1,state+" sequential distinct artwork")
	check(A.fall_frame(0,INF)==0 and A.fall_frame(.35,INF)==3 and A.fall_frame(2,INF)==3,"long fall holds instead of repeating")
	check(A.fall_frame(.3,25)==4 and A.fall_frame(.3,8)==5,"anticipation only near physical surface")
	for j in range(6):
		check(A.land_frame(.24*(1-(float(j)+0.5)/6.0),.24)==j+2,"six ground poses "+str(j))
	# Actual dry landing, not only formula.
	g.hero_pos=Vector2(165,240);g.grounded=false;g.vertical_speed=220
	var saw_fall:=false
	var saw_land:=false
	for i in range(35):
		g._physics_process(1.0/60.0)
		saw_fall=saw_fall or g.current_animation in ["fall","land_approach"]
		saw_land=saw_land or g.current_animation=="land"
	check(saw_fall and saw_land and g.grounded,"real fall and landing")
	# Optional pool under rope: the normal ground geometry is unchanged.
	check(g.stage_data.ground().size()==4,"original dry routes unchanged")
	g.hero_pos=Vector2(3108,288);g.grounded=false;g.vertical_speed=190
	g.swimming=false;g.swim_reentry=0
	axis(g,0,0)
	for i in range(45):
		g._physics_process(1.0/60.0)
		if g.swimming:break
	check(g.swimming and not g.grounded and g.current_animation=="swim","real entry from above water")
	check(g._hero_collision_height()==A.SWIM_HEIGHT,"horizontal swimmer collision")
	var start:Vector2=g.hero_pos
	axis(g,.8,1)
	var poses:Dictionary={}
	for i in range(50):
		g._physics_process(1.0/60.0)
		poses[A.swim_frame(g.swim_phase)]=true
	check(g.swimming and g.hero_pos.x>start.x+25.0 and g.hero_pos.y>start.y+15.0 and poses.size()>=5,"actual horizontal/vertical strokes")
	# rise near right side and jump to bank.
	axis(g,1,-1)
	for i in range(180):
		g._physics_process(1.0/60.0)
		if g.hero_pos.x>A.SWIM_RIGHT-A.SWIM_WIDTH-2 and A.can_surface_jump(g.hero_pos):break
	check(g.swimming and A.can_surface_jump(g.hero_pos),"reaches surface safely")
	var before:Vector2=g.hero_pos
	jump(g)
	g._physics_process(1.0/60.0)
	check(not g.swimming and g.vertical_speed<0.0 and g.hero_pos.distance_to(before)<10.0,"surface jump no teleport")
	axis(g,1,0)
	for i in range(180):
		g._physics_process(1.0/60.0)
		if g.grounded and g.hero_pos.x>A.SWIM_RIGHT+8:break
	check(g.grounded and g.hero_pos.x>A.SWIM_RIGHT and not g.swimming,"exit onto real right bank")
	# Mobile-style joystick and touch jump drive the same swim state.
	axis(g,0,0)
	g.hero_pos=Vector2(3140,333)
	g.grounded=false
	g.swimming=false
	g.swim_reentry=0.0
	g.vertical_speed=60.0
	g._physics_process(1.0/60.0)
	check(g.swimming,"touch setup enters tank")
	g._pointer_pressed(Vector2(120,215),12)
	g._pointer_moved(Vector2(156,246),12)
	var touch_start:Vector2=g.hero_pos
	for i in range(30):g._physics_process(1.0/60.0)
	check(g.hero_pos.x>touch_start.x+12 and g.hero_pos.y>touch_start.y+8,"touch joystick swims and dives")
	g._pointer_moved(Vector2(155,174),12)
	for i in range(160):
		g._physics_process(1.0/60.0)
		if A.can_surface_jump(g.hero_pos):break
	check(A.can_surface_jump(g.hero_pos),"touch joystick reaches surface")
	var jump_pos:Vector2=g.HUD_V3_JUMP_RECT.get_center() if g._hud_v3_ready() else Vector2(580,330)
	g._pointer_pressed(jump_pos,13)
	g._physics_process(1.0/60.0)
	check(not g.swimming and g.vertical_speed<0.0,"touch jump exits water")
	g._pointer_released(13)
	g._pointer_released(12)
	# Both F01 and F03 actual checkpoints play the original hearts on save.
	for stage in [1,3]:
		g._select_test_phase(stage);g._finish_story()
		g.title_active=false;g.enemy_active.fill(false)
		var mark:Vector2=g.stage_data.checkpoints()[0]
		g.hero_pos=mark;g.grounded=true;g.horizontal_velocity=35
		g.tutorial_checkpoint_index=-1;g.checkpoint_active=false
		g._update_level_progress()
		check(g.checkpoint_active and g.respawn_point==mark,"real checkpoint saves "+str(stage))
		check(g.checkpoint_auto_remaining>0.0 and g._checkpoint_love_visible(),"automatic hearts "+str(stage))
		var remaining:float=g.checkpoint_auto_remaining
		g._update_level_progress()
		check(g.checkpoint_auto_remaining==remaining,"one activation only "+str(stage))
		axis(g,0,0)
		for i in range(65):g._physics_process(1.0/60.0)
		check(g.checkpoint_auto_remaining==0.0,"reaction finishes "+str(stage))
	check(not g.swimming,"non-water stages unaffected")
	g.queue_free();await process_frame
	print("CA16-RECOVERED-ACTIONS: ","FALHA" if failed else "OK"," | checks=",checks)
	quit(1 if failed else 0)
