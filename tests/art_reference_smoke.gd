extends SceneTree
const Reference = preload("res://scripts/art_reference_001.gd")
const Selector = preload("res://scripts/stage_selector.gd")
var failures: Array[String] = []
func check(value: bool,label: String) -> void:
	if not value:
		failures.append(label)
		push_error("REFERENCE: "+label)
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	var art = Reference.new()
	art.load_all()
	check(art.ready and art.textures.size()==13,"all real PNGs decode")
	if not art.ready:
		print(art.missing)
		quit(1)
		return
	check(art.textures["ladder_unit"].get_image().get_pixel(10,0).a==0.0,"transparent ladder gap")
	check(art.textures["lift_cabin"].get_image().get_pixel(40,50).a==0.0,"transparent cabin")
	check(art.textures["studio_mid"].get_image().get_pixel(0,100).a==0.0,"transparent mid layer")
	for speed in [0.12,0.26,0.44]:
		var src: Rect2 = Reference.source_window(610,-350,speed,76)
		check(src.position.x>=0 and src.position.y>=0 and src.end.x<=1536 and src.end.y<=512 and src.size==Vector2(640,360),"native coverage")
	var selector = Selector.new()
	check(selector.handle(Vector2(315,330))==Selector.ART_REFERENCE,"touch entry")
	var packed := load("res://scenes/main.tscn") as PackedScene
	var game = packed.instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game._select_test_phase(Selector.ART_REFERENCE)
	for i in range(220):
		await process_frame
		if not game.stage_loading:
			break
	check(game.art_reference_mode and game.art_reference.ready and game.test_run and game.stage_data.number==2,"real entry and save guard")
	check(game.stage_data.WORLD_WIDTH==1250.0 and not game.story_active,"isolated bounded test")
	if game.art_reference.ready:
		for pos in [Vector2(120,300),Vector2(440,300),Vector2(550,-15),Vector2(870,300)]:
			game.hero_pos=pos
			game.queue_redraw()
			await process_frame
			await process_frame
	game.queue_free()
	await process_frame
	print("CA-ART-REFERENCE-001: ","OK" if failures.is_empty() else str(failures))
	quit(0 if failures.is_empty() else 1)
