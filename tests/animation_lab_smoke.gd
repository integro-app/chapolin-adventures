extends SceneTree
const Lab = preload("res://scripts/animation_lab_001.gd")
const Selector = preload("res://scripts/stage_selector.gd")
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
