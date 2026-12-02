extends SceneTree
# Regressao visual do Ato II: atravessa o limite de visibilidade da grade,
# com a cena principal e o mesmo _draw usado no celular.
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
	for x in [860.0, 1000.0, 1070.0, 1080.0, 1090.0, 1100.0, 1150.0, 1200.0, 1380.0, 1440.0, 1650.0, 1910.0, 3000.0]:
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
		print("PASS DRAW x=", x)
	game.queue_free()
	quit(0)
