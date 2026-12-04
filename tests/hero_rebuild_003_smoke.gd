extends SceneTree
const Run = preload("res://scripts/hero_rebuild_003.gd")
var failed := false
func check(ok: bool,msg: String) -> void:
	if not ok:
		failed=true
		push_error("RUN003: "+msg)
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	for i in range(Run.COUNT):
		check(Run.frame_at((float(i)+0.5)/Run.COUNT)==i,"frame order "+str(i))
	check(Run.frame_at(1.0)==0,"loop")
	check(is_equal_approx(Run.advance(0.25,0.0),0.25),"blocked gait")
	check(is_equal_approx(Run.advance(0.25,-58.0),0.5),"left travel")
	check(is_equal_approx(Run.advance(0.25,232.0),0.25),"one cycle")
	var pack=Run.new()
	pack.load_all()
	if FileAccess.file_exists(Run.PATH):
		check(pack.ready,"external atlas")
	else:
		check(not pack.ready,"fallback")
	set_meta("ca_start_test_stage",2)
	var game=load("res://scenes/main.tscn").instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game._finish_story()
	if not game.hero_run.ready:
		var img:=Image.create(Run.CELL*Run.COUNT,Run.CELL,false,Image.FORMAT_RGBA8)
		img.fill(Color(0.8,0.2,0.2,0.5))
		game.hero_run.texture=ImageTexture.create_from_image(img)
		game.hero_run.ready=true
	game.grounded=true
	game.hurt_grace=0.0
	game.current_animation="run"
	for side in [-1,1]:
		game.facing=side
		game.hero_gait_travel=float(side)*4.0
		for i in range(Run.COUNT):
			game.hero_gait_phase=(float(i)+0.5)/Run.COUNT
			game.queue_redraw()
			await process_frame
	game.current_animation="idle"
	game.queue_redraw()
	await process_frame
	game.queue_free()
	await process_frame
	print("CA-HERO-REBUILD-003: ","FALHA" if failed else "OK")
	quit(1 if failed else 0)
