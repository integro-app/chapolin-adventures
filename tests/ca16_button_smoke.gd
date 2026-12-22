extends SceneTree
const Anim=preload("res://scripts/animation_catalog.gd")
const Lab=preload("res://scripts/animation_lab_001.gd")
var failed:=false
func check(ok:bool,msg:String)->void:
	if not ok:
		failed=true
		push_error("CA16-BUTTON: "+msg)
func _initialize()->void: call_deferred("_run")
func place(game,index:int,side:float)->void:
	var p:Vector3=game.lever_points[index]
	game.hero_pos=Vector2(p.x+side,p.y)
	game.grounded=true
	game.horizontal_velocity=0.0
	game.hurt_grace=30.0
	game.move_axis=0.0
	game.gamepad_move_axis=0.0
func press(game)->void:
	var event:=InputEventKey.new()
	event.keycode=KEY_E
	event.pressed=true
	game._input(event)
func tick(game,n:int)->void:
	for i in range(n): game._physics_process(1.0/60.0)
func _run()->void:
	set_meta("ca_start_test_stage",6)
	var game=load("res://scenes/main.tscn").instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game._finish_story()
	var tex:Texture2D=game.hero_animation_textures.get("button_press")
	check(tex!=null and tex.get_size()==Vector2(1152,192),"six native frames")
	check(Lab.gameplay_spec("button_press").frames==6,"lab exposes new atlas")
	check(Anim.button_press_frame(0.60)==0 and Anim.button_press_frame(0.30)==3 and Anim.button_press_frame(0.0)==5,"contact frame timing")
	place(game,0,40)
	var initial:Vector2=game.hero_pos
	press(game)
	check(game.ability_animation_state=="button_press" and not game.lever_states[0] and game.facing==-1,"keyboard anticipation")
	tick(game,12)
	check(not game.lever_states[0],"before contact")
	press(game)
	check(not game.lever_states[0],"repeat cannot activate early")
	tick(game,10)
	check(game.lever_states[0] and game.pending_lever_index==-1,"at contact activation once")
	tick(game,20)
	check(game.ability_animation_state=="" and game.hero_pos.distance_to(initial)<1.0,"recovery and fixed feet")
	game._restart_stage()
	game._finish_story()
	place(game,1,-40)
	press(game)
	check(game.ability_animation_state=="button_press" and game.facing==1,"mirror left approach")
	game.hurt_grace=0.0
	game._take_damage(game.hero_pos.x+80,false)
	check(not game.lever_states[1] and game.pending_lever_index==-1,"damage cancels pending")
	game._restart_stage()
	game._finish_story()
	place(game,2,-40)
	press(game)
	check(not game.lever_states[2] and game.ability_animation_state!="button_press","ignition prerequisites intact")
	game.lever_states[0]=true
	game.lever_states[1]=true
	game.lever_states[3]=true
	place(game,2,-40)
	press(game)
	check(not game.lever_states[2] and game.ability_animation_state=="button_press","correct ignition anticipation")
	tick(game,42)
	check(game.lever_states[2] and game.f06_test_elapsed>0.0,"ignition starts only after contact")
	game._select_test_phase(8)
	game._finish_story()
	place(game,1,-35)
	press(game)
	check(not game.lever_states[1] and game.ability_animation_state!="button_press","market needs beco")
	place(game,0,-35)
	game._pointer_pressed(game.HUD_V3_ATTACK_RECT.get_center(),8)
	check(not game.lever_states[0] and game.combat_attack_state=="attack_1","attack remains separate in range")
	tick(game,45)
	place(game,0,-35)
	game._pointer_pressed(game.HUD_V3_USE_RECT.get_center(),7)
	check(game.ability_animation_state=="button_press" and not game.lever_states[0],"dedicated touch action")
	tick(game,42)
	check(game.lever_states[0] and game.ability_animation_state=="","touch activates beco")
	place(game,1,-35)
	var joy:=InputEventJoypadButton.new()
	joy.button_index=JOY_BUTTON_RIGHT_STICK
	joy.pressed=true
	game._input(joy)
	check(game.ability_animation_state=="button_press","R3 starts market panel")
	tick(game,42)
	check(game.lever_states[1],"market pressed")
	game.queue_free()
	await process_frame
	print("CA16-BUTTON-001: ","FALHA" if failed else "OK")
	quit(1 if failed else 0)
