extends SceneTree
const Walk=preload("res://scripts/hero_rebuild_004.gd")
var failed:=false
func check(ok: bool,msg: String) -> void:
	if not ok:
		failed=true
		push_error("WALK004: "+msg)
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	for i in range(Walk.COUNT):
		check(Walk.frame_at((float(i)+0.5)/Walk.COUNT)==i,"frame order "+str(i))
	check(Walk.frame_at(1.0)==0,"loop")
	check(is_equal_approx(Walk.advance(0.25,0.0),0.25),"blocked gait")
	check(is_equal_approx(Walk.advance(0.25,-38.0),0.5),"left travel")
	check(is_equal_approx(Walk.advance(0.25,152.0),0.25),"one cycle")
	var pack=Walk.new()
	pack.load_all()
	if FileAccess.file_exists(Walk.PATH):
		check(pack.ready,"real atlas loads")
	else:
		check(not pack.ready,"fallback without atlas")
		print("WALK004 ASSET AUSENTE: teste de integracao sintetico")
	set_meta("ca_start_test_stage",2)
	var game=load("res://scenes/main.tscn").instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game._finish_story()
	if not game.hero_walk.ready:
		var img:=Image.create(Walk.CELL*Walk.COUNT,Walk.CELL,false,Image.FORMAT_RGBA8)
		img.fill(Color(0.8,0.2,0.2,0.5))
		game.hero_walk.texture=ImageTexture.create_from_image(img)
		game.hero_walk.ready=true
	game.grounded=true
	game.hurt_grace=0.0
	game.current_animation="walk"
	for side in [-1,1]:
		game.facing=side
		game.hero_gait_travel=float(side)*4.0
		for i in range(Walk.COUNT):
			game.hero_gait_phase=(float(i)+0.5)/Walk.COUNT
			game.queue_redraw()
			await process_frame
	game.current_animation="idle"
	game.queue_redraw()
	await process_frame
	game.queue_free()
	await process_frame
	print("CA-HERO-REBUILD-004: ","FALHA" if failed else "OK")
	quit(1 if failed else 0)
