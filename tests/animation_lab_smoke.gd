extends SceneTree
const Lab = preload("res://scripts/animation_lab_001.gd")
const Selector = preload("res://scripts/stage_selector.gd")
const Refined001 = preload("res://scripts/hero_ca16_refined_001.gd")
var failed := false
func check(ok: bool,description: String) -> void:
	if not ok:
		failed=true
		push_error("ANIMLAB: "+description)
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	check(Lab.ACTORS.size()==7,"seven actors")
	for actor in Lab.ACTORS:
		var states: Array[String] = Lab.states_for(actor)
		check(states.size()>0 and states[0]=="idle","catalog "+actor)
		for state in states:
			var spec: Dictionary = Lab.spec_for(actor,state)
			check(Lab.Catalog.valid_spec(spec),"valid spec "+actor+"/"+state)
	var selector = Selector.new()
	check(selector.handle(Selector.LAB_BUTTON.get_center())==Selector.ANIMATION_LAB,"touch selector")
	var game=load("res://scenes/main.tscn").instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game.title_active=true
	game.phase_selector_open=true
	var before: bool = game.test_run
	game._select_test_phase(Selector.ANIMATION_LAB)
	check(game.animation_lab_open and game.title_active and game.test_run==before,"isolated entry")
	var lab=game.animation_lab
	check(lab.is_gameplay_pack() and lab.available() and lab.spec.get("label")=="IDLE 011","installed idle shown by default")
	check(game._hero_pack_status()=="CA16 6/6 | IDLE 011","runtime package status")
	for action in ["idle","walk","run","jump","fall","land_approach","land","run_start","run_stop"]:
		var current_spec: Dictionary = Lab.gameplay_spec(action)
		check(Lab.Catalog.valid_spec(current_spec),"gameplay spec "+action)
		check(FileAccess.file_exists(String(current_spec["path"])),"real gameplay atlas "+action)
		lab.state_index=lab.states.find(action)
		lab.load_state()
		check(lab.available() and lab.is_gameplay_pack(),"actual atlas selected "+action)
		check(lab.spec["path"]==current_spec["path"] and lab.count()==int(current_spec["frames"]),"matching frames "+action)
		game.queue_redraw()
		await process_frame
	lab.state_index=lab.states.find("idle")
	lab.load_state()
	lab.compare_mode()
	check(not lab.is_gameplay_pack() and lab.spec["path"]=="res://assets/chapolin_idle.png","legacy comparison")
	lab.compare_mode()
	check(lab.is_gameplay_pack() and lab.spec.get("label")=="IDLE 011","return to installed atlas")
	for action in Refined001.SPECS.keys():
		var key := "refined_"+String(action)
		check(lab.states.has(key),"refined state "+key)
		lab.state_index=lab.states.find(key)
		lab.load_state()
		check(lab.count()==int(Refined001.spec(action)["frames"]),"refined count "+key)
		if FileAccess.file_exists(String(lab.spec["path"])):
			check(lab.available(),"refined real texture "+key)
			game.queue_redraw()
			await process_frame
	check(Refined001.idle_frame(0.0)==0 and Refined001.idle_frame(2.05)==0,"idle loop")
	check(Refined001.crouch_frame(1.0,true,true)==4,"crouch stays down")
	check(Refined001.crouch_frame(0.0,false,true)==7,"crouch recovery")
	lab.change_actor(1)
	check(lab.actor()=="assistant","actor selection")
	lab.change_state(1)
	check(lab.state()=="walk" and lab.count()==8,"walk catalog")
	var img := Image.create(192*8,192,false,Image.FORMAT_RGBA8)
	img.fill(Color(0.8,0.5,0.3,0.8))
	lab.tex=ImageTexture.create_from_image(img)
	lab.cast.textures["assistant_walk"]=lab.tex
	lab.seek(0)
	lab.speed_index=1
	lab.toggle_play()
	lab.tick(0.21)
	check(lab.frame_index==1,"half-speed")
	lab.step(-1)
	check(lab.frame_index==0 and not lab.playing,"step pauses")
	lab.step(-1)
	check(lab.frame_index==7,"step wraps")
	lab.looping=false
	lab.toggle_play()
	lab.tick(5.0)
	check(lab.frame_index==7 and not lab.playing,"nonloop holds last frame")
	lab.direction=-1
	game.queue_redraw()
	await process_frame
	await process_frame
	lab.direction=1
	game.queue_redraw()
	await process_frame
	var event := InputEventKey.new()
	event.keycode=KEY_ESCAPE
	event.pressed=true
	game._input(event)
	check(not game.animation_lab_open and game.phase_selector_open and game.test_run==before,"returns without stage change")
	game.queue_free()
	await process_frame
	print("CA-ANIMATION-LAB-001: ","FALHA" if failed else "OK")
	quit(1 if failed else 0)
