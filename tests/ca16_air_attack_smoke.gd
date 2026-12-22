extends SceneTree
const Anim=preload("res://scripts/animation_catalog.gd")
const Scale=preload("res://scripts/character_scale.gd")
var failed:=false
var checks:=0
func check(ok:bool,what:String)->void:
	checks+=1
	if not ok:
		failed=true
		push_error("CA16 AIR ATTACK: "+what)
func _initialize()->void:call_deferred("_run")
func press(game)->void:
	var e:=InputEventJoypadButton.new()
	e.button_index=JOY_BUTTON_X
	e.pressed=true
	game._input(e)
	e=InputEventJoypadButton.new()
	e.button_index=JOY_BUTTON_X
	e.pressed=false
	game._input(e)
func prep(game,side:int)->void:
	game._clear_gameplay_input()
	game.title_active=false
	game.story_active=false
	game.pause_menu_open=false
	game.stage_complete=false
	game.game_over=false
	game.hammer_swing_time=0.0
	game.combat_hit_pending=false
	game.combat_input_lock=0.0
	game.hammer_tool_swinging=false
	game.hurt_animation_timer=0.0
	game.air_attack_used=false
	game.grounded=false
	game.hero_pos=Vector2(180,180)
	game.vertical_speed=55.0
	game.facing=side
	game.enemy_active.fill(false)
func _run()->void:
	var spec:=Anim.chapolin_spec("air_attack")
	var image:=Image.load_from_file("res://assets/chapolin/ca16_interactions/air_attack.png")
	check(image!=null and image.get_size()==Vector2i(1152,192),"six 192px transparent cells")
	var unique:Dictionary={}
	if image!=null:
		for index in range(6):
			var frame:=image.get_region(Rect2i(index*192,0,192,192))
			var box:=frame.get_used_rect()
			check(box.size.x>30 and box.size.y>70 and box.position.x>0 and box.end.x<192 and box.end.y<=176,"complete isolated pose "+str(index))
			unique[hash(frame.get_data())]=true
		check(unique.size()==6,"six distinct poses")
		var impact:=image.get_region(Rect2i(3*192,0,192,192)).get_used_rect()
		var reach:=float(impact.end.x-96)*Scale.hero_atlas_scale(100,101)
		check(reach>=55.0 and reach<=66.0,"kick reaches existing hitbox")
	for i in range(6):
		var elapsed:=.23*(float(i)+.5)/6.0
		check(Anim.air_attack_frame(.23-elapsed,.23)==i,"frame "+str(i))
	check(Anim.air_attack_frame(Anim.combo_hit_remaining("air_attack",.23),.23)==3,"full extension at existing contact")
	set_meta("ca_start_test_stage",1)
	var game=load("res://scenes/main.tscn").instantiate()
	root.add_child(game);game.set_physics_process(false);game.set_process(false);game.sound_enabled=false;game.test_run=true
	check(not game.hero_animation_textures.has("air_attack"),"archived sprite stays inactive")
	for side in [-1,1]:
		prep(game,side)
		game.enemy_positions[0]=game.hero_pos+Vector2(40*side,0)
		game.enemy_health[0]=4
		game.enemy_active[0]=true
		press(game);press(game);press(game)
		check(game.combat_attack_state=="air_attack" and game.combat_facing==side,"dedicated attack "+str(side))
		var observed_frames:Dictionary={}
		for tick in range(16):
			if game.hammer_swing_time>0:
				observed_frames[Anim.air_attack_frame(game.hammer_swing_time,.23)]=true
			game._tick_combat(1.0/60.0)
		check(observed_frames.size()==6,"all six frames shown within gameplay clock")
		check(game.enemy_health[0]==3 and game.vertical_speed<=-145.0,"one impact and existing bounce")
		press(game);game._tick_combat(.3)
		check(game.enemy_health[0]==3 and game.hammer_swing_time==0.0,"no second midair attack")
		prep(game,side)
		press(game)
		game._tick_combat(.3)
		check(game.vertical_speed==55.0 and not game.combat_hit_pending,"whiff no artificial bounce")
	game.queue_free();await process_frame
	print("CA16-AIR-ATTACK: ","FALHA" if failed else "OK"," | checks=",checks)
	quit(1 if failed else 0)
