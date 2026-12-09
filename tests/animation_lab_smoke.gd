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
	check(Refined001.contact_pivot("crawl",0)==Vector2(111,176),"crawl centered with ground baseline")
	check(Refined001.contact_pivot("ledge",6)==Vector2(123,79),"ledge final grip")
	check(Refined001.contact_pivot("ladder",0)==Vector2(96,170),"ladder sole anchor")
	var prop := Rect2(100,50,40,50)
	check(Refined001.crawl_side_stop(50,80,100,64,prop)==56.0,"crawl right contact")
	check(Refined001.crawl_side_stop(190,155,100,64,prop)==184.0,"crawl left contact")
	check(Refined001.crawl_side_stop(75,80,100,64,prop)==75.0,"overlap no teleport")
	check(Refined001.crawl_side_stop(75,65,100,64,prop)==65.0,"overlap can retreat")
	check(Refined001.crawl_side_stop(50,80,50,64,prop)==80.0,"top support remains free")
	check(Refined001.crawl_side_stop(50,80,200,64,prop)==80.0,"below solid remains free")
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
	# Exercise the exclusive render path without requiring the Android-only ZIP.
	# Synthetic textures prove routing/size safety, not visual fidelity.
	for action in Refined001.SPECS.keys():
		var rs: Dictionary = Refined001.spec(action)
		var sample := Image.create(192*int(rs["frames"]),int(rs["height"]),false,Image.FORMAT_RGBA8)
		sample.fill(Color(0.7,0.3,0.2,0.8))
		game.hero_refined.textures[action]=ImageTexture.create_from_image(sample)
	game.hero_refined.exclusive=true
	check(game._hero_pack_status()=="REF PRIORITY | SEM POSE FIXA","exclusive status")
	game.title_active=false
	game.phase_selector_open=false
	game.story_active=false
	game.grounded=true
	game.climbing=false
	game.swinging=false
	game.ledge_hanging=false
	game.ledge_climbing=false
	game.hammer_swing_time=0.0
	game.hurt_animation_timer=0.0
	game.current_animation="idle"
	check(game._refined_only_action()=="idle","refined idle mapping")
	game.animation_time=0.0
	check(game._refined_frame("idle")==0,"idle first frame")
	game.animation_time=0.51
	check(game._refined_frame("idle")>=2,"idle progresses")
	game.animation_time=0.3
	check(game._refined_frame("ledge")>0 and game._refined_frame("ledge")<6,"ledge grab progresses")
	game.queue_redraw()
	await process_frame
	game.current_animation="walk"
	check(game._refined_only_action().is_empty(),"missing walk delegates to working renderer")
	check(game._refined_frame("")==-1,"missing action has no frozen replacement")
	check(game._approved_motion_state("walk")=="walk","walk retains calibrated CA16 atlas")
	check(game._approved_motion_state("run")=="run","run retains calibrated CA16 atlas")
	game.grounded=false
	check(game._approved_motion_state("jump")=="jump","jump retains calibrated CA16 atlas")
	game.grounded=true
	game.queue_redraw()
	await process_frame
	game.current_animation="crouch"
	check(game._refined_only_action()=="crouch","exclusive crouch mapping")
	game.queue_redraw()
	await process_frame
	game.current_animation="crawl"
	check(game._refined_only_action()=="crawl","refined crawl mapping")
	game.crawl_distance=0.0
	check(game._refined_frame("crawl")==0,"crawl first")
	game.crawl_distance=24.0
	check(game._refined_frame("crawl")==4,"crawl advances with travel")
	game.queue_redraw()
	await process_frame
	game.queue_free()
	await process_frame
	print("CA-ANIMATION-LAB-001: ","FALHA" if failed else "OK")
	quit(1 if failed else 0)
