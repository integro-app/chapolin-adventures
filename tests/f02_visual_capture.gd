extends SceneTree
# Real rendering (not headless/synthetic art). Run under Xvfb or a desktop.
const Master=preload("res://scripts/f02_master_art.gd")
const POSITIONS := [Vector2(120,300),Vector2(780,160),Vector2(1290,110),Vector2(1900,-56),Vector2(2510,300),Vector2(3075,600),Vector2(4050,235),Vector2(5050,40)]
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	var output: String=OS.get_environment("CA_CAPTURE_DIR")
	if output.is_empty():
		push_error("CA_CAPTURE_DIR required")
		quit(2)
		return
	DirAccess.make_dir_recursive_absolute(output)
	root.size=Vector2i(640,360)
	set_meta("ca_start_test_stage",2)
	var game=load("res://scenes/main.tscn").instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game._finish_story()
	game.hurt_grace=0.0
	var missing: Array[String]=[]
	for key in Master.KEYS:
		if not game.f02_master.textures.has(key):
			missing.append(key)
	var manifest: Dictionary={"master_ready":game.f02_master.ready,"master_missing":missing,"scenic_ready":game.f02_art.scenic_ready,"depth_ready":game.f02_art.depth_ready,"synthetic_textures":false,"bundled_active":game._f02_bundled_active(),"captures":[]}
	for i in range(POSITIONS.size()):
		game.hero_pos=POSITIONS[i]
		game.grounded=true
		# Staged inspection, not a continuous playthrough or a GOLD screenshot.
		game.film_reels[0]=i>=3
		game.film_reels[1]=false
		game.f02_barrels_broken[0]=i>=3
		game.lever_states[0]=i>=6
		for j in range(1,5):
			game.lever_states[j]=i>=4
		game.scene_ambience_clock=float(i)*1.7
		game._update_camera(0.0)
		game.queue_redraw()
		await process_frame
		await RenderingServer.frame_post_draw
		var img: Image=root.get_texture().get_image()
		var filename: String="f02_%02d.png" % i
		if img==null or img.is_empty() or img.save_png(output.path_join(filename))!=OK:
			push_error("Capture failed: "+filename)
			quit(1)
			return
		manifest["captures"].append({"file":filename,"x":POSITIONS[i].x,"y":POSITIONS[i].y,"size":[img.get_width(),img.get_height()],"films":game.film_reels.duplicate(),"levers":game.lever_states.duplicate()})
	var file:=FileAccess.open(output.path_join("manifest.json"),FileAccess.WRITE)
	if file==null:
		quit(1)
		return
	file.store_string(JSON.stringify(manifest,"  "))
	file.close()
	game.queue_free()
	await process_frame
	print("F02 REAL CAPTURE OK")
	quit(0)
