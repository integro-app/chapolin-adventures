extends SceneTree
# Exercita o ponto de travamento na mesma cena e com fisica real.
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
	game.stage_complete = false
	game.game_over = false
	game.sound_enabled = false
	game.puzzle_gate_open = false
	game.hero_pos = Vector2(1000.0, 300.0)
	game.grounded = true
	game.horizontal_velocity = 0.0
	game.vertical_speed = 0.0
	game.move_axis = 1.0
	for i in range(240):
		game._physics_process(1.0 / 60.0)
		await process_frame
		if i % 30 == 0:
			print("R1 WALK tick=", i, " x=", game.hero_pos.x)
		if game.hero_pos.x >= 1300.0:
			print("R1 PASS: atravessou x=1086, chegou a ", game.hero_pos.x)
			quit(0)
			return
	push_error("R1 FAIL: nao chegou a x=1300; posicao " + str(game.hero_pos))
	quit(1)
