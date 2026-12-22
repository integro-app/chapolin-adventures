extends SceneTree
# Prepared station; real keyboard/touch, physics and compositor thereafter.
func _initialize()->void: call_deferred("_run")
func _run()->void:
	if DisplayServer.get_name()=="headless": quit(2);return
	var path:=OS.get_environment("CA_BUTTON_CAPTURE")
	DirAccess.make_dir_recursive_absolute(path)
	for stage in [6,8]:
		set_meta("ca_start_test_stage",stage)
		var game=load("res://scenes/main.tscn").instantiate()
		root.add_child(game)
		game.set_physics_process(false)
		game.set_process(false)
		game._finish_story()
		var p:Vector3=game.lever_points[0]
		game.hero_pos=Vector2(p.x+(40.0 if stage==6 else -35.0),p.y)
		game.grounded=true
		game.hurt_grace=0.0
		game.horizontal_velocity=0.0
		game.camera_x=game.hero_pos.x-320
		game.camera_y=game._test_layout().camera_y(game.hero_pos.y)
		game._pointer_pressed(game.HUD_V3_USE_RECT.get_center(),7)
		for i in range(6):
			if i>0:
				for j in range(6):game._physics_process(1.0/60.0)
			game.queue_redraw()
			await process_frame
			await RenderingServer.frame_post_draw
			var image:=root.get_texture().get_image()
			if image.get_size()!=Vector2i(640,360) or image.save_png(path.path_join("f%d_%d.png"%[stage,i]))!=OK:
				quit(1);return
		game.queue_free()
		await process_frame
	print("CA16 BUTTON CAPTURE OK")
	quit()
