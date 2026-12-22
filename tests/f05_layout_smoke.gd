extends SceneTree
const Stage = preload("res://scripts/stage_f05.gd")
const Selector = preload("res://scripts/stage_selector.gd")
const Motion = preload("res://scripts/f02_motion.gd")
var failures: Array[String] = []

func check(condition: bool,label: String) -> void:
	if not condition:
		failures.append(label)
		print("F05LAYOUT: ",label)

func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	var selector := Selector.new()
	check(selector.handle(selector.stage_rect(4).get_center())==5 and Selector.kind(5)=="play" and Selector.kind(6)=="play" and Selector.kind(7)=="play" and Selector.kind(8)=="play" and Selector.kind(9)=="play" and Selector.kind(10)=="planned","selector")
	check(Stage.enemy_patrols().size()==2 and Stage.enemy_types()==["capanga_leve","capanga"] and Stage.moving_obstacles().is_empty(),"optional opponents and differing profiles")
	for ladder in Stage.ladders():
		var top := false
		var bottom := false
		for support in Stage.ground()+Stage.platforms():
			if ladder.get_center().x>support.position.x and ladder.get_center().x<support.end.x:
				top=top or is_equal_approx(ladder.position.y,support.position.y)
				bottom=bottom or is_equal_approx(ladder.end.y,support.position.y)
		check(top and bottom,"ladder endpoints: "+str(ladder))
	set_meta("ca_start_test_stage",5)
	var game = (load("res://scenes/main.tscn") as PackedScene).instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game.sound_enabled=false # Headless layout frames run faster than the audio mixer.
	check(game.stage_data.number==5 and game.test_run and not game.title_active,"direct launch")
	check(game.f05_art.ready and game.f05_art.textures.size()==13,"all artwork loaded")
	check(game._theatre_status().contains("ARTE 13/13 | CA16 6/6 | AÇÕES 7/7"),"all construction and hero packs")
	check(game._hud_v3_ready(),"HUD from real files")
	for action in ["rope","ladder","ladder_enter","ladder_exit","push","ledge","ledge_climb","crawl","crouch"]:
		check(game.hero_animation_textures.has(action),"shared traversal texture "+action)
	for action in game.HeroRefined.THEATRE_ACTIONS:
		var atlas: Texture2D=game.theatre_hero.textures.get(action)
		var spec: Dictionary=game.HeroRefined.SPECS[action]
		if atlas==null:
			check(false,"missing "+action)
			continue
		var pixels:=atlas.get_image()
		for frame in range(int(spec.frames)):
			var rect:=Rect2i(192*frame,0,192,int(spec.height))
			var bounds:=pixels.get_region(rect).get_used_rect()
			check(bounds.size.x>10 and bounds.size.y>20 and bounds.size.x<192,"nonblank frame "+action+" "+str(frame))
			if action in ["ladder_enter","ladder_exit"]:
				check(game.HeroRefined.transition_frame(action,(frame+0.5)/int(spec.frames),1.0)==frame,"transition frame "+action)
	check(game.hero_pos==Stage.RESPAWN and game.enemy_positions.size()==2,"start and optional actors")
	check(Stage.checkpoints().size()==1 and Stage.checkpoint()==Stage.MAIN_CHECKPOINT,"one checkpoint")
	check(game.stage_data.WORLD_WIDTH==4800 and game.medals.size()==38,"layout and collectibles")
	check(game.F05Art.REGIONS.size()==72,"complete atlases")
	check(game.enemy_max_health==[1,2],"one-hit and two-hit opponents")
	check(Stage.golden_hearts()==[Vector2(4158,Stage.CROWN-62)],"optional life progress reward")
	check(Stage.camera_y(Stage.CROWN)==-360,"highest gantry remains visible")
	for prop in Stage.SCENERY_SUPPORTS:
		var support:=Stage.scenery_surface(prop)
		check(game._has_support(support.get_center().x,support.position.y),"live prop support "+str(prop.asset))
	for key in game.F05Art.REGIONS:
		var region: Array=game.F05Art.REGIONS[key]
		var tex: Texture2D=game.f05_art.textures.get(region[0])
		check(tex!=null and Rect2(Vector2.ZERO,tex.get_size()).encloses(region[1]),"atlas "+key)
	game._respawn()
	check(game.hero_pos==Stage.RESPAWN,"respawn before checkpoint")
	for coin in Stage.medals():
		check(game._has_support(coin.x,coin.y+62),"collectible height "+str(coin))
	var before_lives: int=game.lives
	# Exercise the normal drawing path, including separate origin conventions.
	for lane in [Vector2(350,60),Vector2(309,300),Vector2(1200,300),Vector2(1400,540),Vector2(2160,300),Vector2(3000,540),Vector2(3500,300),Vector2(3946,300),Vector2(4700,300)]:
		game.hero_pos=lane
		game._update_camera(0)
		game.queue_redraw()
		await process_frame
	game.climb_ladder=Stage.ladders()[0]
	game.climbing=true
	game.grounded=false
	game.ladder_enter_count=7
	game.ladder_exit_first=0
	game.hero_pos=Vector2(191,90)
	for state in ["ladder_enter","climb","ladder_exit"]:
		game.current_animation=state
		game.ladder_enter_elapsed=0.20 if state=="ladder_enter" else -1.0
		game.ladder_exit_elapsed=0.20 if state=="ladder_exit" else -1.0
		game.queue_redraw()
		await process_frame
	game._restart_stage()
	# Walkable levels, full travel with the actual ladder controller.
	for ladder in Stage.ladders():
		game.hero_pos=Vector2(ladder.get_center().x,ladder.end.y)
		game.grounded=true
		game.climbing=false
		game.ladder_enter_elapsed=-1
		game.ladder_exit_elapsed=-1
		game.climb_up_held=true
		game.climb_down_held=false
		for tick in range(420):
			game._handle_ladder(1.0/60.0)
			if not game.climbing and absf(game.hero_pos.y-ladder.position.y)<1.0:
				break
		check(game.grounded and absf(game.hero_pos.y-ladder.position.y)<1.0,"ladder ascent "+str(ladder))
		game.hero_pos=Vector2(ladder.get_center().x,ladder.position.y)
		game.climbing=false
		game.grounded=true
		game.climb_up_held=false
		game.climb_down_held=true
		for tick in range(420):
			game._handle_ladder(1.0/60.0)
			if not game.climbing and absf(game.hero_pos.y-ladder.end.y)<1.0:
				break
		check(game.grounded and absf(game.hero_pos.y-ladder.end.y)<1.0,"ladder descent "+str(ladder))
	game._clear_gameplay_input()
	game._restart_stage()
	game.climbing=false
	# Drop through the central gap into the lower band: no old 435 death limit.
	game.hero_pos=Vector2(2496,365)
	game.grounded=false
	game.vertical_speed=0
	for tick in range(60):
		game._physics_process(1.0/60.0)
	check(absf(game.hero_pos.y-540)<1.0 and game.lives==before_lives and game.camera_y>200,"basement descent")
	# Each trampoline has a physically reachable landing deck and launch.
	for pad in Stage.impulse_pads():
		game._restart_stage()
		var rect: Rect2=pad.rect
		game.hero_pos=Vector2(rect.get_center().x,rect.position.y-14)
		game.grounded=false
		game.vertical_speed=150
		game.hurt_animation_timer=0
		game.ledge_hanging=false
		game.ledge_climbing=false
		var highest: float=game.hero_pos.y
		for tick in range(80):
			game._physics_process(1.0/60.0)
			highest=minf(highest,game.hero_pos.y)
		check(highest<rect.position.y-100,"trampoline "+str(rect))
	# Safe carriage on all moving decks; start with exact docking geometry.
	for i in range(Stage.moving_platforms().size()):
		game._restart_stage()
		var spec: Dictionary=Stage.moving_platforms()[i]
		var initial:=Motion.rect_at(spec,0)
		game.hero_pos=Vector2(initial.get_center().x,initial.position.y)
		game.grounded=true
		var travel: float = absf(float(spec.get("max_y",spec.max_x))-float(spec.get("min_y",spec.min_x)))/float(spec.speed)
		var time: float=float(spec.dwell)+travel+0.10
		for tick in range(ceili(time*60)):
			game.hazard_clock=float(tick+1)/60.0
			game._advance_moving_platforms(1.0/60.0)
		var deck: Rect2=game.moving_platform_rects[i]
		check(game.hero_pos.distance_to(Vector2(deck.get_center().x,deck.position.y))<1.0 and initial.position.distance_to(deck.position)>20,"moving deck "+str(i))
	# Enter the high hoist from the old scaffold and ride it with the real
	# movement loop, then step onto the upper gantry before it descends.
	game._restart_stage()
	game.hero_pos=Vector2(3440,60)
	game.grounded=true
	for tick in range(230):
		game.move_axis=1.0 if game.hero_pos.x<3520.0 else 0.0
		game._physics_process(1.0/60.0)
		if game.grounded and is_equal_approx(game.hero_pos.y,Stage.CROWN):
			break
	check(game.grounded and is_equal_approx(game.hero_pos.y,Stage.CROWN),"walk aboard and ride crown hoist")
	for tick in range(75):
		game.move_axis=1.0
		game._physics_process(1.0/60.0)
		if game.hero_pos.x>3606.0:
			break
	check(game.hero_pos.x>3606.0 and game.hero_pos.y<Stage.CROWN+5.0,"walk off crown hoist")
	for i in range(Stage.enemy_patrols().size()):
		game._restart_stage()
		var enemy: Vector2=game.enemy_positions[i]
		game.hero_pos=enemy+Vector2(41,0)
		game.facing=-1
		game.grounded=true
		game.hurt_grace=5.0
		var expected: int=game.enemy_max_health[i]
		for punch in range(expected):
			game._pointer_pressed(game.HUD_V3_ATTACK_RECT.get_center(),902)
			game._pointer_released(902)
			for tick in range(38):
				game._physics_process(1.0/60.0)
			check(game.enemy_health[i]==expected-punch-1,"touch attack reduces patrol health "+str([i,punch,game.enemy_health[i],game.hero_pos,game.enemy_positions[i],game.enemy_states[i]]))
		check(game.enemy_health[i]==0,"optional patrol can be cleared "+str(i))
	game._restart_stage()
	game.hero_pos=Vector2(2040,60)
	game._update_camera(0)
	check(game.camera_y==-240.0,"upper camera")
	game.queue_redraw()
	await process_frame
	game.hero_pos=Vector2(2620,540)
	game._update_camera(0)
	check(game.camera_y==240.0,"lower camera")
	game.queue_redraw()
	await process_frame
	game.hero_pos=Vector2(1150,540)
	game.grounded=true
	for step in range(23):
		check(game._try_push_crate(0,4.0),"push")
	check(game.puzzle_gate_open and game._is_plate_pressed(),"plate and gate")
	game.hero_pos=Vector2(2960,540)
	game._activate_nearby_lever()
	check(game._lever_gate_open(),"water pump gate")
	game._update_camera(0)
	game.queue_redraw()
	await process_frame
	game.hero_pos=Vector2(1390,540)
	game._update_camera(0)
	game.queue_redraw()
	await process_frame
	game.hero_pos=Stage.MAIN_CHECKPOINT
	game.grounded=true
	game._update_level_progress()
	check(game.checkpoint_active and game.respawn_point==Stage.MAIN_CHECKPOINT,"checkpoint")
	game._respawn()
	check(game.hero_pos==Stage.MAIN_CHECKPOINT and game.puzzle_gate_open and game._lever_gate_open(),"checkpoint state")
	game.grounded=true
	game.hero_pos=Vector2(Stage.exit_door().get_center().x,300)
	game._update_level_progress()
	check(game.stage_complete and game.test_run,"test exit")
	game._restart_stage()
	check(not game.checkpoint_active and game.respawn_point==Stage.RESPAWN,"checkpoint reset")
	game._select_test_phase(1)
	check(game.stage_data.number==1 and game.test_run and not game.enemy_positions.size()==2,"F01 selector regression")
	game._select_test_phase(5)
	check(game.stage_data.number==5 and game.test_run and game.enemy_positions.size()==2,"F05 selector after F01")
	game._select_test_phase(4)
	check(game.stage_data.number==4 and game.f04_art.ready,"return to F04")
	game._select_test_phase(5)
	check(game.stage_data.number==5 and game._theatre_status().begins_with("F05"),"F05 after F04")
	game.queue_free()
	await process_frame
	print("CA-F05-LAYOUT-001: ","OK" if failures.is_empty() else "FALHA")
	quit(0 if failures.is_empty() else 1)
