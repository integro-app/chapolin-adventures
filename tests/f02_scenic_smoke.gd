extends SceneTree
const Art = preload("res://scripts/f02_art.gd")
const Scenic = preload("res://scripts/f02_scenic.gd")
var failed := false
func check(value: bool,label: String) -> void:
	if not value:
		failed=true
		push_error("SCENIC: "+label)
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	check(Art.SCENIC_KEYS.size()==29 and Art.total_keys()==113,"asset manifest")
	check(Scenic.floor_key(1600,540)=="sc_floor_brick","lower material")
	check(Scenic.deck_key(4900,160)=="sc_deck_stage","theater material")
	var before: float = 0.0
	for feature in Scenic.FEATURES:
		check(float(feature[0])>=before and float(feature[1])>float(feature[0]),"non-overlapping feature bays")
		before=float(feature[1])
	var fitted: Rect2 = Scenic.fit_source(Vector2(200,100),Vector2(100,200),1.0)
	check(fitted.end.x<=200.0 and fitted.end.y<=100.0 and is_equal_approx(fitted.size.x/fitted.size.y,0.5),"bounded proportional crop")
	set_meta("ca_start_test_stage",2)
	var packed := load("res://scenes/main.tscn") as PackedScene
	var game = packed.instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game._finish_story()
	var img := Image.create(80,64,false,Image.FORMAT_RGBA8)
	img.fill(Color(0.5,0.4,0.3,1))
	var tex := ImageTexture.create_from_image(img)
	for key in Art.SCENIC_KEYS:
		if not game.f02_art.has(key):
			game.f02_art.textures[key]=tex
	game.f02_art.scenic_ready=true
	for pos in [Vector2(60,300),Vector2(675,-15),Vector2(1450,540),Vector2(1900,-56),Vector2(3075,600),Vector2(5050,40)]:
		game.hero_pos=pos
		game.queue_redraw()
		await process_frame
		await process_frame
	game.queue_free()
	await process_frame
	print("CA-F02-CINEMATIC-004: ","FALHA" if failed else "OK")
	quit(1 if failed else 0)
