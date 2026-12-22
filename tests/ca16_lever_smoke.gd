extends SceneTree
const Anim=preload("res://scripts/animation_catalog.gd")
const Lab=preload("res://scripts/animation_lab_001.gd")
var failed:=false
func check(ok:bool,label:String)->void:
	if not ok:
		failed=true
		push_error("CA16-LEVER: "+label)
func _initialize()->void:
	call_deferred("_run")
func _place(game,side:float)->void:
	var p:Vector3=game.lever_points[0]
	game.hero_pos=Vector2(p.x+side,p.y)
	game.grounded=true
	game.horizontal_velocity=0.0
	game.hurt_grace=30.0
	game.move_axis=0.0
	game.gamepad_move_axis=0.0
func _key(game)->void:
	var e:=InputEventKey.new()
	e.keycode=KEY_E
	e.pressed=true
	game._input(e)
func _run()->void:
	set_meta("ca_start_test_stage",4)
	var game=load("res://scenes/main.tscn").instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game._finish_story()
	var tex:Texture2D=game.hero_animation_textures.get("lever_pull")
	check(tex!=null and tex.get_size()==Vector2(1152,192),"valid six-frame atlas")
	check(Lab.gameplay_spec("lever_pull").frames==6 and Lab.gameplay_spec("lever_push").frames==6,"laboratory exposes both atlases")
	var push:Texture2D=game.hero_animation_textures.get("lever_push")
	check(push!=null and push.get_size()==Vector2(1152,192),"push atlas")
	for rect in [game.HUD_V3_ATTACK_RECT,game.HUD_V3_JUMP_RECT,game.HUD_V3_RUN_RECT,game.HUD_V3_NANO_RECT,game.HUD_V3_HORN_RECT,game.HUD_V3_HAMMER_RECT]:
		check(not game.HUD_V3_USE_RECT.intersects(rect),"context touch area independent")
	check(game.HUD_V3_USE_RECT.position.x>320,"context outside joystick")
	check(Anim.lever_pull_frame(0.6)==0 and Anim.lever_pull_frame(0.3)==3 and Anim.lever_pull_frame(0.0)==5,"frame timing")
	_place(game,25)
	var initial:Vector2=game.hero_pos
	_key(game)
	check(game.ability_animation_state=="lever_pull" and not game.lever_states[0],"keyboard starts anticipation")
	for i in range(12):
		game._physics_process(1.0/60.0)
	check(not game.lever_states[0],"no activation before contact")
	_key(game)
	check(not game.lever_states[0],"second press does not bypass contact")
	for i in range(10):
		game._physics_process(1.0/60.0)
	check(game.lever_states[0] and game.pending_lever_index==-1,"activation at contact")
	for i in range(20):
		game._physics_process(1.0/60.0)
	check(game.ability_animation_state=="" and game.hero_pos.distance_to(initial)<1.0,"recovery, no foot displacement")
	game._restart_stage()
	game._finish_story()
	_place(game,25)
	_key(game)
	game.hurt_grace=0.0
	game._take_damage(game.hero_pos.x-100.0,false)
	check(game.pending_lever_index==-1 and not game.lever_states[0] and game.ability_animation_state=="","damage cancels before contact")
	game._restart_stage()
	game._finish_story()
	_place(game,-25)
	_key(game)
	check(game.ability_animation_state=="lever_push" and not game.lever_states[0] and game.facing==1,"left approach pushes toward right")
	for i in range(42):
		game._physics_process(1.0/60.0)
	check(game.lever_states[0],"push completes contact")
	game._restart_stage()
	game._finish_story()
	_place(game,-10)
	check(not game._context_action_available(),"button hidden too close")
	_key(game)
	check(not game._context_action_active() and not game.lever_states[0],"wrong position cannot activate or move")
	game._select_test_phase(5)
	game._finish_story()
	_place(game,-25)
	check(game._context_action_available(),"button shows near mechanism")
	game._pointer_pressed(game.HUD_V3_ATTACK_RECT.get_center(),8)
	check(not game.lever_states[0] and game.combat_attack_state=="attack_1","touch attack remains combat near lever")
	for i in range(45):
		game._physics_process(1.0/60.0)
	_place(game,-25)
	game._pointer_pressed(game.HUD_V3_USE_RECT.get_center(),7)
	check(game.ability_animation_state=="lever_push" and not game.lever_states[0],"dedicated touch starts push")
	for i in range(42):
		game._physics_process(1.0/60.0)
	check(game.lever_states[0] and game.ability_animation_state=="","touch completes action")
	check(not game._context_action_available(),"button hides after use")
	game._restart_stage()
	game._finish_story()
	_place(game,-25)
	var joy := InputEventJoypadButton.new()
	joy.button_index=JOY_BUTTON_RIGHT_STICK
	joy.pressed=true
	game._input(joy)
	check(game.ability_animation_state=="lever_push","gamepad action R3")
	for i in range(42):game._physics_process(1.0/60.0)
	check(game.lever_states[0],"R3 completes")
	game.queue_free()
	await process_frame
	print("CA16-LEVER-001: ","FALHA" if failed else "OK")
	quit(1 if failed else 0)
