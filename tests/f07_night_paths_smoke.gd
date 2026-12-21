extends SceneTree

const Stage = preload("res://scripts/stage_f07.gd")
const Hazards = preload("res://scripts/f07_setpieces.gd")
const DT := 1.0/60.0

func _initialize() -> void:
	call_deferred("_run")

func climb(game,from: Vector2,to: float) -> bool:
	game.hero_pos=from
	game.vertical_speed=0.0
	game.horizontal_velocity=0.0
	game.grounded=true
	game.move_axis=0.0
	game.climb_up_held=to<from.y
	game.climb_down_held=to>from.y
	for _i in range(450):
		game._physics_process(DT)
		if game.grounded and not game.climbing and absf(game.hero_pos.y-to)<1.0:
			game.climb_up_held=false
			game.climb_down_held=false
			return true
	return false

func _run() -> void:
	set_meta("ca_start_test_stage",7)
	var game = (load("res://scenes/main.tscn") as PackedScene).instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game.sound_enabled=false
	var ok: bool=game.stage_data.number==7 and game.f07_art.ready
	ok=ok and climb(game,Vector2(2143,300),174.0)
	var x: float=Hazards.VASES[1].x
	var step := 0
	game.move_axis=1.0
	while game.hero_pos.x<x+85.0 and step<400:
		game._physics_process(DT)
		step+=1
	ok=ok and game.hero_pos.x>=x+85.0 and game.grounded and game.hero_pos.y==174.0 and game.health==3
	var phase := Hazards.VASE_FALL+0.15-float(Hazards.VASES[1].offset)
	var high := Vector2(x,174)
	ok=ok and Hazards.hit(Rect2(high-Vector2(11,101),Vector2(22,101)),high,phase)==Vector2.INF
	ok=ok and climb(game,Vector2(2405,174),300.0)
	game.hero_pos=Vector2(3691,139)
	game.grounded=false
	game.vertical_speed=70.0
	game.move_axis=0.0
	for _j in range(50):
		game._physics_process(DT)
	ok=ok and game.grounded and game.hero_pos.y==178.0
	ok=ok and climb(game,Vector2(3747,178),100.0)
	print("CA-F07-NIGHT-PATHS: ","OK" if ok else "FALHA")
	game.queue_free()
	await process_frame
	quit(0 if ok else 1)
