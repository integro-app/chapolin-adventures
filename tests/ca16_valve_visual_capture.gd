extends SceneTree
# Prepared position and mission prerequisites, actual input/physics/rendering thereafter.
func _initialize()->void: call_deferred("_run")
func _run()->void:
	if DisplayServer.get_name()=="headless": quit(2); return
	var path:=OS.get_environment("CA_VALVE_CAPTURE")
	DirAccess.make_dir_recursive_absolute(path)
	set_meta("ca_start_test_stage",9)
	var game=load("res://scenes/main.tscn").instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game._finish_story()
	game.puzzle_gate_open=true
	var p:Vector3=game.lever_points[0]
	game.hero_pos=Vector2(p.x-29,p.y)
	game.grounded=true
	game.hurt_grace=0.0
	game.horizontal_velocity=0.0
	game.camera_x=game.hero_pos.x-320
	game.camera_y=game._test_layout().camera_y(game.hero_pos.y)
	var key:=InputEventKey.new()
	key.keycode=KEY_E
	key.pressed=true
	game._input(key)
	for i in range(8):
		if i>0:
			for j in range(6): game._physics_process(1.0/60.0)
		game.queue_redraw()
		await process_frame
		await RenderingServer.frame_post_draw
		var img:=root.get_texture().get_image()
		if img.get_size()!=Vector2i(640,360) or img.save_png(path.path_join("valve_%d.png"%i))!=OK:
			quit(1); return
	print("CA16 VALVE CAPTURE OK")
	quit()
