extends SceneTree
const Motion = preload("res://scripts/hero_motion_002.gd")
const Catalog = preload("res://scripts/animation_catalog.gd")
var failed := false
func check(ok: bool,description: String) -> void:
	if not ok:
		failed=true
		push_error("HEROMOTION: "+description)
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	check(not Motion.enabled(1,false) and Motion.enabled(2,false) and not Motion.enabled(2,true),"F01 and art lab unchanged")
	check(is_equal_approx(Motion.advance(0.25,0,"walk"),0.25),"blocked phase")
	check(Motion.stopped_pose("walk",0)=="idle" and Motion.stopped_pose("run",0)=="idle" and Motion.stopped_pose("attack",0)=="attack","blocked pose only gait")
	check(is_equal_approx(Motion.advance(0.25,128,"walk"),0.25),"full walk cycle")
	check(is_equal_approx(Motion.advance(0.25,-40,"run"),0.5),"run retains phase on reversal")
	check(is_equal_approx(Motion.advance(0.25,16,"walk",0.5),0.5),"scaled stride")
	check(Motion.frame(0.5)==4 and Motion.travel_facing(-2,1)==-1,"frame and visual reversal")
	check(is_equal_approx(Motion.preview_fps("walk",8.3),11.875) and is_equal_approx(Motion.preview_fps("run",11.8),14.5),"nominal cadence")
	for state in ["idle","walk","run"]:
		var spec: Dictionary = Catalog.chapolin_spec(state)
		var img := Image.load_from_file(String(spec["path"]))
		check(img!=null and not img.is_empty(),"original PNG "+state)
		if img==null or img.is_empty():
			continue
		var cell: Vector2 = Motion.CELLS[state]
		check(img.get_size()==Vector2i(cell.x*8,cell.y),"original dimensions "+state)
		for i in range(8):
			var lowest: int = -1
			for y in range(int(cell.y)):
				for x in range(int(cell.x)):
					if img.get_pixel(x+i*int(cell.x),y).a>=0.5:
						lowest=y
			check(lowest==Motion.SOLE_Y[state][i],"measured sole "+state+str(i))
			var correction: Vector2 = Motion.offset(state,i,cell,101.0)
			check(absf(-101.0+(lowest+1)*101.0/cell.y+correction.y)<0.01,"sole plane "+state+str(i))
			check(absf(correction.x)<=5.0,"bounded root")
	set_meta("ca_start_test_stage",2)
	var game=load("res://scenes/main.tscn").instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game._finish_story()
	check(game.stage_data.number==2 and game.test_run,"F02 entry isolated")
	game.hero_gait_phase=0.5
	game.hurt_grace=0.0
	for state in ["idle","walk","run"]:
		game.current_animation=state
		for side in [1,-1]:
			game.facing=side
			game.hero_gait_travel=float(side)*4.0
			game.queue_redraw()
			await process_frame
	game._respawn()
	check(game.hero_gait_phase==0.0 and game.hero_gait_travel==0.0,"respawn resets gait")
	game.queue_free()
	await process_frame
	print("CA-HERO-MOTION-002: ","FALHA" if failed else "OK")
	quit(1 if failed else 0)
