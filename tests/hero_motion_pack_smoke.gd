extends SceneTree
const Walk=preload("res://scripts/hero_rebuild_004.gd")
const Run=preload("res://scripts/hero_rebuild_006.gd")
const Jump=preload("res://scripts/hero_rebuild_005.gd")
const Start=preload("res://scripts/hero_rebuild_007.gd")
const Stop=preload("res://scripts/hero_rebuild_009.gd")
const Alert=preload("res://scripts/hero_rebuild_011.gd")
const Scale=preload("res://scripts/character_scale.gd")
var failed:=false
func check(ok: bool,msg: String) -> void:
	if not ok:
		failed=true
		push_error("MOTIONPACK: "+msg)
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	# Source art is preserved; the draw rectangle alone changes. All poses share one factor.
	var target := Scale.calibrated_pixels_for_actor("chapolin",101.0)
	check(is_equal_approx(Scale.meters("chapolin"),1.55),"official stature")
	for atlas in [Walk,Run,Jump,Start,Stop,Alert]:
		var dest: Rect2 = atlas.destination(101.0)
		var factor: float = dest.size.y / 192.0
		check(factor>0.80 and factor<1.0,"scaled atlas")
		check(is_equal_approx(atlas.SOURCE_BODY_PX*factor,target),"body height normalization")
		# Rect2/Vector2 components are single precision on standard Godot builds.
		check((dest.position+Vector2(96,176)*factor).length()<=0.001,"fixed foot pivot")
		check(is_equal_approx(dest.size.x,dest.size.y),"no anatomical stretch")
		check(is_equal_approx(atlas.destination(50.5).size.y,dest.size.y*0.5),"proportional reference scaling")
	for path in [Walk.PATH,Run.PATH,Jump.PATH,Start.PATH,Stop.PATH,Alert.PATH]:
		var img:=Image.load_from_file(path)
		check(img!=null and not img.is_empty(),"real PNG "+path)
		if img==null or img.is_empty():
			continue
		check(img.get_size()==Vector2i(1536,192),"atlas geometry "+path)
		for i in range(8):
			var used:=img.get_region(Rect2i(i*192,0,192,192)).get_used_rect()
			check(used.size.x>10 and used.size.y>30 and used.size.x<192 and used.size.y<192,"isolated frame "+str(i)+" "+path)
	for i in range(8):
		check(Run.frame_at((float(i)+0.5)/8.0)==i,"run frame "+str(i))
	check(Run.frame_at(1.0)==0 and is_equal_approx(Run.advance(0.25,-40.0),0.5),"run loop/travel")
	check(Jump.frame_at("jump",0.01,-300.0,0.0,0.24)==0,"anticipation")
	check(Jump.frame_at("jump",0.05,-300.0,0.0,0.24)==1,"launch")
	check(Jump.frame_at("jump",0.15,-250.0,0.0,0.24)==2,"ascent")
	check(Jump.frame_at("jump",0.22,-100.0,0.0,0.24)==3,"rise")
	check(Jump.frame_at("jump",0.3,0.0,0.0,0.24)==4,"apex")
	check(Jump.frame_at("fall",0.4,200.0,0.0,0.24)==5,"descent")
	check(Jump.frame_at("land",0.0,0.0,0.23,0.24)==6 and Jump.frame_at("land",0.0,0.0,0.01,0.24)==7,"landing")
	for i in range(8):
		check(Start.frame_at(0.2*(1.0-(float(i)+0.5)/8.0),0.2)==i,"run start frame "+str(i))
	check(Start.frame_at(0.2,0.2)==0 and Start.frame_at(0.0,0.2)==7 and Start.frame_at(-1.0,0.2)==7,"non-looping start")
	for i in range(8):
		check(Stop.frame_at(0.24*(1.0-(float(i)+0.5)/8.0),0.24)==i,"run stop frame "+str(i))
	check(Stop.frame_at(0.24,0.24)==0 and Stop.frame_at(0.0,0.24)==7 and Stop.frame_at(-1.0,0.24)==7,"non-looping stop")
	for i in range(8):
		check(Alert.frame_at((float(i)+0.5)*Alert.FRAME_SECONDS)==i,"idle frame "+str(i))
	check(Alert.frame_at(Alert.CYCLE_SECONDS)==0,"idle loop")
	for stage in [1,2]:
		set_meta("ca_start_test_stage",stage)
		var game=load("res://scenes/main.tscn").instantiate()
		root.add_child(game)
		game.set_physics_process(false)
		game.set_process(false)
		game._finish_story()
		game.grounded=true
		game.hurt_grace=0.0
		check(game.hero_walk.ready and game.hero_run_006.ready and game.hero_jump_005.ready and game.hero_start_007.ready and game.hero_stop_009.ready and game.hero_alert_011.ready,"all real atlases load in stage "+str(stage))
		for state in ["idle","walk","run_start","run","run_stop","jump","fall","land"]:
			game.grounded=state in ["idle","walk","run_start","run","run_stop","land"]
			game.current_animation=state
			check(game._approved_motion_state(state)==("jump" if state in ["jump","fall","land"] else state),"active pose "+state)
			for side in [-1,1]:
				game.facing=side
				game.hero_gait_travel=float(side)*4.0
				game.queue_redraw()
				await process_frame
		game.grounded=true
		game.hero_alert_011.ready=false
		check(game._approved_motion_state("idle")=="","legacy idle fallback")
		game.hero_alert_011.ready=true
		game.hero_start_007.ready=false
		check(game._approved_motion_state("run_start")=="","legacy start fallback")
		game.hero_start_007.ready=true
		game.hero_stop_009.ready=false
		check(game._approved_motion_state("run_stop")=="","legacy stop fallback")
		game.hero_stop_009.ready=true
		game.hurt_animation_timer=0.1
		check(game._approved_motion_state("run_stop")=="","damage overrides stop")
		game.hurt_animation_timer=0.0
		game.art_reference_mode=true
		check(game._approved_motion_state("land")=="","reference mode preserved")
		game.queue_free()
		await process_frame
	print("CA-HERO-MOTION-PACK-001: ","FALHA" if failed else "OK")
	quit(1 if failed else 0)
