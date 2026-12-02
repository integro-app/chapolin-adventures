extends SceneTree
# Testa o _draw real e os ticks de fisica no ponto da regressao.
const MainScene = preload("res://scenes/main.tscn")

func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	var game = MainScene.instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.title_active = false
	game.story_active = false
	game.pause_menu_open = false
	game.puzzle_gate_open = false
	game.sound_enabled = false
	game.stage_complete = false
	game.game_over = false
	for x in [860.0, 1000.0, 1070.0, 1080.0, 1085.0, 1086.0, 1087.0, 1090.0, 1100.0, 1150.0, 1200.0, 1320.0, 1380.0, 1440.0, 1650.0, 1910.0, 3000.0]:
		game.hero_pos = Vector2(x, 300.0)
		var completed: Array[bool] = [false]
		var on_draw := func() -> void: completed[0] = true
		game.draw.connect(on_draw, CONNECT_ONE_SHOT)
		game.queue_redraw()
		for i in range(60):
			await process_frame
			if completed[0]:
				break
		if not completed[0]:
			push_error("FREEZE: sem quadro em x=%s" % x)
			quit(1)
			return
		await process_frame
		print("PASS DRAW x=", x)
	# Nao basta teleportar: movimenta o personagem por fisica real.
	game.hero_pos = Vector2(1000.0, 300.0)
	game.grounded = true
	game.horizontal_velocity = 0.0
	game.vertical_speed = 0.0
	game.current_animation = "idle"
	game.move_axis = 1.0
	for i in range(180):
		game._physics_process(1.0 / 60.0)
		await process_frame
		if i % 30 == 0:
			print("PASS TICK ", i, " x=", game.hero_pos.x)
		if game.hero_pos.x >= 1300.0:
			break
	if game.hero_pos.x < 1300.0:
		push_error("FREEZE: personagem nao atravessou x=1300; x=%s" % game.hero_pos.x)
		quit(1)
		return
	print("PASS WALK x=1000 -> ", game.hero_pos.x)
	game.queue_free()
	quit(0)
