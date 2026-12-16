extends SceneTree
const Details = preload("res://scripts/f02_details.gd")
const Stage = preload("res://scripts/stage_f02.gd")
const Art = preload("res://scripts/f02_art.gd")
var failed := false
func check(value: bool,label: String) -> void:
	if not value:
		failed=true
		push_error("DETAILS: "+label)
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	var floors: Array[Rect2] = [Rect2(0,300,100,60),Rect2(150,540,100,60)]
	var decks: Array[Rect2] = [Rect2(10,230,40,18)]
	check(Details.shadow_surface(Vector2(25,210),[floors,decks])==decks[0],"nearest real surface")
	check(Details.shadow_surface(Vector2(125,280),[floors,decks])==Rect2(),"no shadow over pit")
	check(Details.shadow_surface(Vector2(180,300),[floors,decks])==Rect2(),"no remote shadow")
	check(Details.shadow_surface(Vector2(180,520),[floors,decks])==floors[1],"lower floor shadow")
	var edge: Rect2 = Details.shadow_rect(Vector2(12,220),decks[0],48.0)
	check(edge.position.x>=decks[0].position.x and edge.end.x<=decks[0].end.x and edge.position.y==230.0,"shadow clipped at edge")
	check(Details.shadow_rect(Vector2(25,0),decks[0],48.0)==Rect2(),"height cap")
	var edge_feet:=Vector2(12,230)
	for band in range(4):
		var shadow: Rect2=Details.shadow_band(edge_feet,decks[0],48.0,band)
		check(shadow.has_area() and decks[0].encloses(shadow) and edge_feet.x>=shadow.position.x and edge_feet.x<=shadow.end.x,"shadow anchored and clipped at edge")
	check(Details.shadow_band(Vector2(125,280),floors[0],48.0,0)==Rect2(),"no shadow spanning pit")
	var pad:=Rect2(50,264,40,16)
	check(Details.shadow_with_pads(Vector2(75,260),[floors],[{"rect":pad}])==pad,"impulse pad receives nearer contact")
	check(Details.shadow_with_pads(Vector2(105,260),[floors],[{"rect":pad}])==Rect2(),"pad does not bridge pit")
	check(Details.sector(749)==0 and Details.sector(750)==1 and Details.sector(3800)==4,"sector palette")
	check(not Details.visible(Rect2(20,540,40,30),0,-360),"vertical culling")
	check(Stage.platforms().size()==30 and Stage.ground().size()==7 and Stage.checkpoints().size()==1,"approved geometry counts")
	set_meta("ca_start_test_stage",2)
	var packed := load("res://scenes/main.tscn") as PackedScene
	var game = packed.instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game._finish_story()
	# Exercise draw paths with fallback and synthetic assets; not visual certification.
	for pos in [Vector2(440,300),Vector2(1900,-56),Vector2(1450,540),Vector2(3075,600),Vector2(4900,300)]:
		game.hero_pos=pos
		game.queue_redraw()
		await process_frame
		await process_frame
	var img := Image.create(64,64,false,Image.FORMAT_RGBA8)
	img.fill(Color(0.5,0.4,0.3,1))
	var tex := ImageTexture.create_from_image(img)
	for key in Art.CIN_KEYS:
		if not game.f02_art.has(key):
			game.f02_art.textures[key]=tex
	game.f02_art.cinematic_ready=true
	for pos in [Vector2(750,160),Vector2(1450,540),Vector2(3075,600),Vector2(5050,40)]:
		game.hero_pos=pos
		game.queue_redraw()
		await process_frame
		await process_frame
	game.queue_free()
	await process_frame
	print("CA-F02-CINEMATIC-003: ","FALHA" if failed else "OK")
	quit(1 if failed else 0)
