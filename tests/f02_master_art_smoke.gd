extends SceneTree
const Master = preload("res://scripts/f02_master_art.gd")
const Stage = preload("res://scripts/stage_f02.gd")
var failed := false
func check(value: bool,label: String) -> void:
	if not value:
		failed=true
		push_error("MASTER: "+label)
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	check(Master.KEYS.size()==54,"catalog")
	check(Master.valid_size("ladder_unit",Vector2(22,12)) and not Master.valid_size("ladder_unit",Vector2(22,13)),"native ladder module")
	check(not Master.valid_size("studio_far",Vector2(1000,134)),"reject undersized backdrop")
	for x in range(0,5401,60):
		var src: Rect2 = Master.source_window(Vector2(2172,724),float(x),-360)
		check(src.position.x>=0 and src.position.y>=0 and src.end.x<=2172 and src.end.y<=724 and src.size==Vector2(640,360),"native source bounds")
	var camera:=Vector2(783.5,-237.8)
	var mid: Vector2=Master.depth_origin(camera,Master.MID_SPEED)
	var near: Vector2=Master.depth_origin(camera,Master.NEAR_SPEED)
	check(mid==mid.round() and near==near.round(),"pixel-aligned parallax")
	check(absf(mid.y)>absf(near.y) and mid.x>near.x,"separate horizontal and vertical depth")
	check(Master.depth_origin(Vector2.ZERO,Master.MID_SPEED)==Vector2.ZERO,"stable origin")
	check(Stage.platforms().size()==30 and Stage.moving_platforms().size()==6 and Stage.ladders().size()==17 and Stage.fragile_walls().size()==3,"approved geometry")
	var art = Master.new()
	art.load_all()
	if FileAccess.file_exists(Master.ROOT+"studio_far.png"):
		check(art.ready,"real pack complete")
	else:
		check(not art.ready,"safe fallback without external PNGs")
		print("MASTER ASSETS: external ZIP absent; synthetic integration only")
	set_meta("ca_start_test_stage",2)
	var packed := load("res://scenes/main.tscn") as PackedScene
	var game = packed.instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game._finish_story()
	var img := Image.create(96,64,false,Image.FORMAT_RGBA8)
	img.fill(Color(0.5,0.4,0.3,1))
	var tex := ImageTexture.create_from_image(img)
	var far_img := Image.create(2172,724,false,Image.FORMAT_RGBA8)
	far_img.fill(Color("#30384d"))
	for key in Master.KEYS:
		if not game.f02_master.textures.has(key):
			game.f02_master.textures[key]=ImageTexture.create_from_image(far_img) if key=="studio_far" else tex
	game.f02_master.ready=true
	for pos in [Vector2(120,300),Vector2(550,-15),Vector2(1450,540),Vector2(1900,-56),Vector2(3075,600),Vector2(3750,235),Vector2(5050,40)]:
		game.hero_pos=pos
		game.queue_redraw()
		await process_frame
		await process_frame
	game.queue_free()
	await process_frame
	print("CA-F02-MASTER-ART-001: ","FALHA" if failed else "OK")
	quit(1 if failed else 0)
