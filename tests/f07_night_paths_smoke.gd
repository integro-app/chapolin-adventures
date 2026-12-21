extends SceneTree

const Stage = preload("res://scripts/stage_f07.gd")
const Hazards = preload("res://scripts/f07_setpieces.gd")
const DT := 1.0/60.0
var failures: Array[String] = []

func _initialize() -> void:
	call_deferred("_run")

func check(ok: bool,label: String) -> void:
	if not ok:
		failures.append(label)
		print("F07PATH: ",label)

func place(game,point: Vector2) -> void:
	game._clear_gameplay_input()
	game.hero_pos=point
	game.vertical_speed=0.0
	game.horizontal_velocity=0.0
	game.grounded=true

func climb(game,start: Vector2,to: float) -> bool:
	place(game,start)
	game.climb_up_held=to<start.y
	game.climb_down_held=to>start.y
	for _i in range(450):
		game._physics_process(DT)
		if game.grounded and not game.climbing and absf(game.hero_pos.y-to)<1.0:
			game.climb_up_held=false
			game.climb_down_held=false
			return true
	return false

func walk_right(game,target: float,y: float) -> bool:
	game.move_axis=1.0
	for _i in range(400):
		game._physics_process(DT)
		if game.hero_pos.x>=target:
			game.move_axis=0.0
			return game.grounded and absf(game.hero_pos.y-y)<1.0
	return false

func verify_upper_bypass(game,vase_index: int,up_x: float,down_x: float,y: float) -> void:
	game._restart_stage()
	var spec: Dictionary=Hazards.VASES[vase_index]
	var x: float=spec.x
	check(climb(game,Vector2(up_x,300),y),"can reach real upper bypass above vase: "+str(x))
	check(walk_right(game,down_x-8.0,y) and game.health==3,"upper bypass stays traversable and safe over vase: "+str(x))
	var phase := Hazards.VASE_FALL+0.18-float(spec.offset)
	var high := Vector2(x,y)
	check(Hazards.hit(Rect2(high-Vector2(11,101),Vector2(22,101)),high,phase)==Vector2.INF,"falling vase stays below the upper floor: "+str(x))
	check(climb(game,Vector2(down_x,y),300.0),"upper bypass returns to house floor: "+str(x))

func verify_doors(game) -> void:
	game._restart_stage()
	for arch in [Stage.ENTRY_ARCH,Stage.RESCUE_ARCH]:
		var floor_y: float=arch.end.y
		check(floor_y==300.0 and game._has_support(arch.get_center().x,floor_y),"open arch is grounded in the house floor")
		place(game,Vector2(arch.position.x-20.0,floor_y))
		check(game._move_x_with_crates(arch.size.x+40.0)>arch.end.x,"anchored open arch connects rooms without invisible collision")
	var gate := Stage.lever_gate()
	var before := Vector2(gate.position.x-36.0,gate.end.y)
	place(game,before)
	check(not game._lever_gate_open() and is_equal_approx(game._move_x_with_crates(gate.size.x+72.0),gate.position.x-game._hero_collision_half_width()),"closed cellar-controlled door has real swept collision")
	var trigger: Vector3=Stage.levers()[0]
	place(game,Vector2(trigger.x,trigger.y))
	var use := InputEventKey.new()
	use.keycode=KEY_E
	use.pressed=true
	game._input(use)
	place(game,before)
	check(game._lever_gate_open() and game._move_x_with_crates(gate.size.x+72.0)>gate.end.x,"cellar action opens the physical door for passage")
	var roof_exit := Stage.exit_door()
	check(roof_exit.end.y==Stage.ROOF_Y and game._has_support(roof_exit.get_center().x,roof_exit.end.y),"exit ledge is supported by the actual final roof")

func verify_recovery(game) -> void:
	game._restart_stage()
	check(Stage.moving_platforms().is_empty() and game.moving_platform_rects.is_empty(),"roof crossing has no moving or invisible bridge")
	check(not game._has_support(3652.0,Stage.ROOF_Y),"true 104-unit roof opening has no invisible support")
	place(game,Vector2(3652,139))
	game.grounded=false
	game.vertical_speed=70.0
	for _j in range(70):
		game._physics_process(DT)
		if game.grounded:
			break
	check(game.grounded and is_equal_approx(game.hero_pos.y,178.0),"missed gap lands on attached recovery walkway below")
	check(climb(game,Vector2(3747,178),Stage.ROOF_Y),"recovery walkway reconnects to right roof")
	for route in [Vector2(3816,178),Vector2(4078,173),Vector2(4320,170)]:
		game._restart_stage()
		check(climb(game,route,Stage.ROOF_Y),"lower balcony ladder ascends at x="+str(route.x))
		check(climb(game,Vector2(route.x,Stage.ROOF_Y),route.y),"same ladder descends at x="+str(route.x))
		check(climb(game,route,Stage.ROOF_Y),"same ladder remains reversible at x="+str(route.x))

func _run() -> void:
	set_meta("ca_start_test_stage",7)
	var game = (load("res://scenes/main.tscn") as PackedScene).instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game.sound_enabled=false
	check(game.stage_data.number==7 and game.f07_art.ready,"real F07 stage and art boot")
	if game.stage_data.number==7:
		check(not game._has_support(1590,183),"former disconnected mezzanine was removed")
		verify_upper_bypass(game,0,536.0,884.0,159.0)
		verify_upper_bypass(game,1,2143.0,2405.0,174.0)
		verify_doors(game)
		verify_recovery(game)
	print("CA-F07-NIGHT-PATHS: ","OK" if failures.is_empty() else "FALHA ("+str(failures.size())+")")
	game.queue_free()
	await process_frame
	quit(0 if failures.is_empty() else 1)
