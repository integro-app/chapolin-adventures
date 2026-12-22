extends SceneTree
const SCENE = preload("res://scenes/main.tscn")
const VIEWS := [
	["01-rua",Vector2(285,300),0],["02-terraco",Vector2(717,142),0],["03-placa",Vector2(1320,300),0],
	["04-acesso",Vector2(1711,300),0],["05-galeria",Vector2(2216,506),0],["06-valvula",Vector2(2430,506),1],
	["07-checkpoint",Vector2(3100,300),1],["08-toldos",Vector2(3338,300),1],["09-telhados",Vector2(3778,118),1],
	["10-varanda",Vector2(4060,118),2],["11-portao",Vector2(4807,300),1],["12-fonte",Vector2(5248,300),3],["13-saida",Vector2(5520,300),3]
]
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	var out := OS.get_environment("CA_F08_CAPTURE_DIR")
	if out.is_empty() or DisplayServer.get_name()=="headless":
		push_error("Use renderização gráfica real e CA_F08_CAPTURE_DIR.")
		quit(2)
		return
	DirAccess.make_dir_recursive_absolute(out)
	set_meta("ca_start_test_stage",8)
	var g=SCENE.instantiate()
	root.add_child(g)
	g.set_physics_process(false)
	g.set_process(false)
	for v in VIEWS:
		g.hero_pos=v[1]
		g.grounded=true
		g.hurt_grace=0.0
		g.hazard_clock=1.85
		g.scene_ambience_clock=2.15
		for i in range(3):
			g.lever_states[i]=i<int(v[2])
		g.checkpoint_active=bool(int(v[2]) and g.hero_pos.x>=3060)
		g.tutorial_checkpoint_index=0 if g.checkpoint_active else -1
		g.queue_redraw()
		await process_frame
		await RenderingServer.frame_post_draw
		var img:=root.get_texture().get_image()
		assert(img.get_size()==Vector2i(640,360))
		assert(img.save_png(out.path_join("%s.png" % v[0]))==OK)
	print("F08 ART:",g.f08_art.textures.size(),"/",g.f08_art.KEYS.size())
	assert(g.f08_art.prepared)
	# Render the busier rooftops while the official physics keeps running.
	g.set_physics_process(true)
	g.set_process(true)
	g.hero_pos=Vector2(3780,118)
	Engine.max_fps=0
	var last:=Time.get_ticks_usec()
	var times:=PackedFloat64Array()
	for i in range(360):
		await process_frame
		await RenderingServer.frame_post_draw
		var now:=Time.get_ticks_usec()
		if i>=30:
			times.append(float(now-last)/1000.0)
		last=now
	times.sort()
	print("F08 DESKTOP GL: %d frames; median %.2fms, p95 %.2fms, peak %.2fms" % [times.size(),times[times.size()/2],times[int(times.size()*0.95)],times[times.size()-1]])
	g.queue_free()
	await process_frame
	quit()
