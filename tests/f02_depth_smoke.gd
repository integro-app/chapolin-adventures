extends SceneTree
const Art = preload("res://scripts/f02_art.gd")
const Depth = preload("res://scripts/f02_depth.gd")
const Stage = preload("res://scripts/stage_f02.gd")
var failed := false
func check(value: bool,label: String) -> void:
	if not value:
		failed=true
		push_error("DEPTH: "+label)
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	check(Art.DEPTH_KEYS.size()==24 and Art.total_keys()==137,"catalog")
	check(Depth.FAR_SPEED<Depth.MID_SPEED and Depth.MID_SPEED<Depth.NEAR_SPEED and Depth.NEAR_SPEED<0.5,"three ordered rates")
	check(is_equal_approx(Depth.offset(100,0,Depth.MID_SPEED)-100,-26.0),"world-to-screen motion")
	var room := Rect2(3800,15,1600,285)
	for camera in range(3160,5400,20):
		var window: Dictionary = Depth.far_window(room,Vector2(1067,134),float(camera))
		if window.is_empty():
			continue
		var src: Rect2 = window["src"]
		var dst: Rect2 = window["dest"]
		check(src.position.x>=0 and src.end.x<=1067.01 and dst.position.x>=room.position.x and dst.end.x<=room.end.x,"source and room clipping")
		check(float(window["scale"])<=1.25 and is_equal_approx(src.size.x/src.size.y,dst.size.x/dst.size.y),"proportional panorama")
	check(Depth.clipped_source(Rect2(0,0,100,50),Rect2(25,0,50,50),Vector2(200,100))==Rect2(50,0,100,100),"transparent layer crop")
	check(Stage.platforms().size()==30 and Stage.checkpoints().size()==1,"geometry unchanged")
	set_meta("ca_start_test_stage",2)
	var packed := load("res://scenes/main.tscn") as PackedScene
	var game = packed.instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game._finish_story()
	# Actual PNGs when present; synthetic textures otherwise, to exercise draw code.
	var img := Image.create(1067,134,false,Image.FORMAT_RGBA8)
	img.fill(Color(0.5,0.4,0.3,1))
	var tex := ImageTexture.create_from_image(img)
	var prop_img := Image.create(120,90,false,Image.FORMAT_RGBA8)
	prop_img.fill(Color(0.6,0.5,0.4,0.5))
	var prop_tex := ImageTexture.create_from_image(prop_img)
	for key in Art.DEPTH_KEYS:
		if not game.f02_art.has(key):
			game.f02_art.textures[key]=tex if key.begins_with("far_") else prop_tex
	game.f02_art.depth_ready=true
	for pos in [Vector2(120,300),Vector2(800,160),Vector2(1450,540),Vector2(1900,-56),Vector2(3075,600),Vector2(3850,235),Vector2(5050,40)]:
		game.hero_pos=pos
		game.queue_redraw()
		await process_frame
		await process_frame
	game.queue_free()
	await process_frame
	print("CA-F02-PARALLAX-006: ","FALHA" if failed else "OK")
	quit(1 if failed else 0)
