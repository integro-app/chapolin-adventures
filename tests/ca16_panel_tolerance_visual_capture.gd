extends SceneTree
func _initialize()->void:call_deferred("_run")
func _run()->void:
	if DisplayServer.get_name()=="headless":quit(2);return
	var path:=OS.get_environment("CA_PANEL_CAPTURE")
	DirAccess.make_dir_recursive_absolute(path)
	set_meta("ca_start_test_stage",6)
	var g=load("res://scenes/main.tscn").instantiate()
	root.add_child(g);g.set_physics_process(false);g.set_process(false);g._finish_story()
	for side in [-1.0,1.0]:
		for d in [31.0,46.0]:
			g._restart_stage();g._finish_story()
			var p:Vector3=g.lever_points[0]
			g.hero_pos=Vector2(p.x+side*d,p.y)
			g.horizontal_velocity=100.0*side
			g.grounded=true
			g.hurt_grace=0.0
			g.camera_x=p.x-320
			g.camera_y=g._test_layout().camera_y(g.hero_pos.y)
			var label:="%s_%d"%["esquerda" if side<0 else "direita",int(d)]
			if not g._context_action_available():quit(1);return
			g.queue_redraw()
			await process_frame
			await RenderingServer.frame_post_draw
			root.get_texture().get_image().save_png(path.path_join(label+"_ready.png"))
			g._pointer_pressed(g.HUD_V3_USE_RECT.get_center(),7)
			var steps:=13 if d<38.0 else 19
			for i in range(steps):g._physics_process(1.0/60.0)
			if not g.lever_states[0]:quit(1);return
			g.queue_redraw()
			await process_frame
			await RenderingServer.frame_post_draw
			root.get_texture().get_image().save_png(path.path_join(label+"_contact.png"))
	print("CA16 PANEL TOLERANCE CAPTURE OK")
	quit()
