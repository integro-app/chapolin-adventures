extends SceneTree
const Bundled=preload("res://scripts/f02_bundled_scenery.gd")
const Stage=preload("res://scripts/stage_f02.gd")
const Routes=preload("res://scripts/f02_route_redesign.gd")
var failed:=false
func check(ok: bool,label: String) -> void:
	if not ok:
		failed=true
		push_error("BUNDLESCENERY: "+label)
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	var compositor=Bundled.new()
	compositor.prepare()
	check(compositor.ready and compositor.mid!=null,"real bundled native textures")
	check(compositor.active(false,false,false) and not compositor.active(true,false,false) and not compositor.active(false,true,false) and not compositor.active(false,false,true),"priority preserves external art and laboratory")
	for x in [-200.0,0.0,750.0,1900.0,5400.0]:
		for y in [-360.0,0.0,300.0]:
			var r: Rect2=Bundled.window(x,y,0.12)
			check(Rect2(0,0,1536,512).encloses(r),"native bounded view")
	check(Bundled.window(1000.0,-100.0,0.26).position.y<Bundled.window(1000.0,-100.0,0.12).position.y,"mid camera rises faster than far")
	check(Bundled.window(1000.0,100.0,0.26).position.y>Bundled.window(1000.0,100.0,0.12).position.y,"mid camera descends faster than far")
	for y in [-500.0,500.0]:
		check(Rect2(0,0,1536,512).encloses(Bundled.window(1400.0,y,0.26)),"mid source stays within PNG")
	check(Bundled.pilot_weight(400.0)==0.0 and Bundled.pilot_weight(1400.0)==1.0 and Bundled.pilot_weight(4500.0)==0.0,"one pilot, not repeated mural")
	set_meta("ca_start_test_stage",2)
	var game=load("res://scenes/main.tscn").instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game._finish_story()
	# Exercise the actual fallback even on a workstation that has the optional packs.
	var previous_master: bool=game.f02_master.ready
	game.f02_master.ready=false
	game.f02_art.ready=false
	game.f02_art.cinematic_ready=false
	game.f02_art.scenic_ready=false
	game.f02_art.depth_ready=false
	check(game._f02_bundled_active(),"playable fallback uses bundled art")
	for pos in [Vector2(120,300),Vector2(780,160),Vector2(1900,-56),Vector2(2510,300),Vector2(3075,600),Vector2(5050,40)]:
		game.hero_pos=pos
		game._update_camera(0.0)
		game.queue_redraw()
		await process_frame
		await process_frame
	check(game.raised_platforms==Stage.platforms()+Routes.surfaces() and game.ground_segments==Stage.ground(),"bundled art retains original geometry plus exact scenic-route contacts")
	game.f02_master.ready=previous_master
	game.queue_free()
	await process_frame
	print("CA-F02-BUNDLED-SCENERY-001: ","FALHA" if failed else "OK")
	quit(1 if failed else 0)
