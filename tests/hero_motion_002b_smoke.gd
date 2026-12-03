extends SceneTree
const Acting = preload("res://scripts/hero_motion_002b.gd")
var failed := false
func check(ok: bool,msg: String) -> void:
	if not ok:
		failed=true
		push_error("HERO002B: "+msg)
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	var total: int = 0
	for state in Acting.COUNTS:
		total+=int(Acting.COUNTS[state])
	check(total==48,"48 source poses")
	check(Acting.frame_for("walk",0.0,0,0)==1 and Acting.frame_for("walk",0.99,0,0)==10,"loop excludes transitions")
	check(Acting.frame_for("run_start",0,0,1)==5 and Acting.frame_for("run_stop",0,0,0)==0,"transition bounds")
	check(Acting.idle_frame(0.0)==0 and Acting.idle_frame(0.6)==1,"expressive idle timing")
	check(is_equal_approx(Acting.advance(0.25,0,"walk"),0.25) and is_equal_approx(Acting.advance(0.25,-40,"walk"),0.5),"distance gait")
	var pack=Acting.new()
	pack.load_all()
	if FileAccess.file_exists(Acting.path_for("idle")):
		check(pack.ready,"real pack complete")
	else:
		check(not pack.ready,"external pack absent fallback")
	set_meta("ca_start_test_stage",2)
	var game=load("res://scenes/main.tscn").instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game._finish_story()
	for state in Acting.COUNTS:
		if not game.hero_acting.textures.has(state):
			var img := Image.create(Acting.CELL*int(Acting.COUNTS[state]),Acting.CELL,false,Image.FORMAT_RGBA8)
			img.fill(Color(0.8,0.2,0.2,0.5))
			game.hero_acting.textures[state]=ImageTexture.create_from_image(img)
	game.hero_acting.ready=true
	game.grounded=true
	game.hurt_grace=0.0
	for state in Acting.COUNTS:
		game.current_animation=state
		for side in [-1,1]:
			game.facing=side
			game.hero_gait_travel=float(side)*4
			game.queue_redraw()
			await process_frame
	game.queue_free()
	await process_frame
	print("CA-HERO-MOTION-002B: ","FALHA" if failed else "OK")
	quit(1 if failed else 0)
