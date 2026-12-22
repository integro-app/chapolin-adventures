extends SceneTree
const Driver=preload("res://tests/ca16_context_test_driver.gd")
func _initialize()->void:call_deferred("_run")
func _run()->void:
	if DisplayServer.get_name()=="headless":quit(2);return
	var path:=OS.get_environment("CA_ALIGN_CAPTURE")
	DirAccess.make_dir_recursive_absolute(path)
	for stage in [5,6]:
		set_meta("ca_start_test_stage",stage)
		var game=load("res://scenes/main.tscn").instantiate()
		root.add_child(game)
		game.set_physics_process(false)
		game.set_process(false)
		game._finish_story()
		var p:Vector3=game.lever_points[0]
		# Deliberately too close, as in user report: no prepared contact pose.
		game.hero_pos=Vector2(p.x,p.y)
		game.grounded=true
		game.hurt_grace=0.0
		game.horizontal_velocity=0.0
		game.camera_x=game.hero_pos.x-320.0
		game.camera_y=game._test_layout().camera_y(game.hero_pos.y)
		# Capture the hidden action at wrong position first.
		game.queue_redraw()
		await process_frame
		await RenderingServer.frame_post_draw
		root.get_texture().get_image().save_png(path.path_join("f%d_wrong.png"%stage))
		if game._context_action_available():quit(1);return
		if not Driver.position_for(game,0,func():game._physics_process(1.0/60.0),1.0 if stage==6 else -1.0):
			quit(1);return
		game.queue_redraw()
		await process_frame
		await RenderingServer.frame_post_draw
		root.get_texture().get_image().save_png(path.path_join("f%d_ready.png"%stage))
		game._pointer_pressed(game.HUD_V3_USE_RECT.get_center(),7)
		for i in range(8):
			if i>0:
				for j in range(6):game._physics_process(1.0/60.0)
			game.queue_redraw()
			await process_frame
			await RenderingServer.frame_post_draw
			var img:=root.get_texture().get_image()
			if img.get_size()!=Vector2i(640,360) or img.save_png(path.path_join("f%d_%02d.png"%[stage,i]))!=OK:
				quit(1);return
		if not game.lever_states[0]:
			push_error("CA16 ALIGN CAPTURE did not activate");quit(1);return
		game.queue_free()
		await process_frame
	print("CA16 ALIGN CAPTURE OK")
	quit()
