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
	var entry := Stage.ENTRY_ARCH
	place(game,Vector2(entry.position.x-20.0,entry.end.y))
	check(game._move_x_with_crates(entry.size.x+40.0)>entry.end.x,"anchored open entrance connects rooms without invisible collision")
	var gate := Stage.lever_gate()
	var before := Vector2(gate.position.x-36.0,gate.end.y)
	place(game,before)
	check(not game._lever_gate_open() and is_equal_approx(game._move_x_with_crates(gate.size.x+72.0),gate.position.x-game._hero_collision_half_width()),"closed cellar-controlled door has real swept collision")
	var rescue_gate := Stage.rescue_gate()
	check(rescue_gate==Stage.RESCUE_ARCH and rescue_gate.end.y==Stage.FLOOR_Y,"rescue gate matches the connected aperture")
	var rescue_before := Vector2(rescue_gate.position.x-36.0,rescue_gate.end.y)
	var rescue_after := Vector2(rescue_gate.end.x+36.0,rescue_gate.end.y)
	place(game,rescue_before)
	check(not game.f07_has_key and is_equal_approx(game._move_x_with_crates(rescue_gate.size.x+72.0),rescue_gate.position.x-game._hero_collision_half_width()),"gate blocks before cellar key")
	place(game,rescue_after)
	check(is_equal_approx(game._move_x_with_crates(-rescue_gate.size.x-72.0),rescue_gate.end.x+game._hero_collision_half_width()),"gate blocks reverse sweep while locked")
	place(game,Vector2(Stage.RESCUE_KEY.x,500))
	game._update_level_progress()
	check(game.f07_has_key and game._lever_gate_open(),"one pickup opens both gates")
	place(game,before)
	check(game._move_x_with_crates(gate.size.x+72.0)>gate.end.x,"corridor passes when unlocked")
	place(game,rescue_before)
	check(game._move_x_with_crates(rescue_gate.size.x+72.0)>rescue_gate.end.x,"opened rescue gate allows forward sweep")
	place(game,rescue_after)
	check(game._move_x_with_crates(-rescue_gate.size.x-72.0)<rescue_gate.position.x,"opened rescue gate allows reverse sweep")
	var roof_exit := Stage.exit_door()
	check(roof_exit.end.y==Stage.ROOF_Y and game._has_support(roof_exit.get_center().x,roof_exit.end.y),"exit ledge is supported by the actual final roof")

func verify_recovery(game) -> void:
	game._restart_stage()
	check(Stage.moving_platforms().is_empty() and game.moving_platform_rects.is_empty(),"roof crossing has no moving or invisible bridge")
	check(not game._has_support(3652.0,Stage.ROOF_Y),"true 104-unit roof opening has no invisible support")
	# An actual walk-off from the left roof exercises the alternative route,
	# not a teleport directly into the lower catwalk.
	place(game,Vector2(3579,Stage.ROOF_Y))
	game.move_axis=1.0
	var landed_below := false
	for _j in range(100):
		if game.ledge_hanging:
			game.climb_down_held=true
		game._physics_process(DT)
		if game.grounded and is_equal_approx(game.hero_pos.y,178.0):
			landed_below=true
			break
	check(landed_below and game.hero_pos.x>3600.0,"walking off the gap lands on the attached recovery balcony")
	check(walk_right(game,3916.0,178.0) and game.health==3,"extended balcony passes under the roof vase without damage")
	var ladder_foot: Vector2=game.hero_pos
	check(climb(game,ladder_foot,Stage.ROOF_Y) and game.hero_pos.x>float(Hazards.VASES[2].x),"real input route resumes on roof beyond the vase via x3916")
	for route in [Vector2(3747,178),Vector2(3816,178),Vector2(3916,178),Vector2(4078,173),Vector2(4320,170)]:
		game._restart_stage()
		check(climb(game,route,Stage.ROOF_Y),"lower balcony ladder ascends at x="+str(route.x))
		check(climb(game,Vector2(route.x,Stage.ROOF_Y),route.y),"same ladder descends at x="+str(route.x))
		check(climb(game,route,Stage.ROOF_Y),"same ladder remains reversible at x="+str(route.x))

func jump_to(game, start: Vector2, target: Rect2) -> bool:
	place(game,start)
	game.move_axis=1.0
	game.jump_requested=true
	var airborne := false
	for _i in range(130):
		if game.hero_pos.x>=target.get_center().x-6.0:
			game.move_axis=0.0
		game._physics_process(DT)
		airborne=airborne or not game.grounded
		if airborne and game.grounded and absf(game.hero_pos.y-target.position.y)<1.0 and game.hero_pos.x>=target.position.x and game.hero_pos.x<target.end.x:
			return true
	return false

func verify_extension(game) -> void:
	game._restart_stage()
	for i in range(Stage.NEW_GAPS.size()):
		var gap: Vector2=Stage.NEW_GAPS[i]
		var lower: Rect2=Stage.RECOVERY_BALCONIES[i+3]
		check(not game._has_support((gap.x+gap.y)*0.5,Stage.ROOF_Y),"annex has a physical roof opening %s" % gap)
		check(game._has_support((gap.x+gap.y)*0.5,lower.position.y),"safety balcony lies below opening %s" % gap)
	for foot in [Vector2(5483,180),Vector2(5968,186)]:
		check(climb(game,foot,Stage.ROOF_Y),"annex recovery ladder: %s" % foot)
	for spec in [[Vector2(4646,183),Stage.FURNITURE[3].top,Rect2(4710,100,70,1)],
		[Vector2(4971,191),Stage.FURNITURE[4].top,Rect2(5076,100,75,1)],
		[Vector2(5792,186),Stage.FURNITURE[5].top,Rect2(5875,100,75,1)]]:
		game._restart_stage()
		check(jump_to(game,spec[0],spec[1]),"real jump lands on prop: "+str(spec[1]))
		var step: Vector2=game.hero_pos
		check(jump_to(game,step,spec[2]),"real jump returns to roof without ladder: "+str(spec[2]))
	check(Stage.enemy_types()==["capanga"] and game.enemy_positions.size()==1 and game._has_support(5350,180),"one accomplice patrols a supported lower lane")
	var first_enemy: Vector2=game.enemy_positions[0]
	for _i in range(45):
		game._physics_process(DT)
	var last_enemy: Vector2=game.enemy_positions[0]
	check(absf(first_enemy.x-last_enemy.x)>2.0 and last_enemy.x>=5324 and last_enemy.x<=5390 and is_equal_approx(last_enemy.y,180.0),"accomplice patrol stays on the lower route")
	check(Stage.WORLD_WIDTH>=6400 and Stage.DOG.x>6100 and Stage.exit_door().has_point(Stage.DOG-Vector2(0,1)),"Bebê found only at the new endpoint after the pursuit")
	check(game.f07_art.puppy!=null and game.f07_art.puppy.get_size()==Vector2(104,36),"original two-frame Bebê sprite loaded")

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
		verify_extension(game)
	print("CA-F07-NIGHT-PATHS: ","OK" if failures.is_empty() else "FALHA ("+str(failures.size())+")")
	game.queue_free()
	await process_frame
	quit(0 if failures.is_empty() else 1)
