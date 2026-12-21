extends SceneTree

const Stage = preload("res://scripts/stage_f07.gd")
const Setpieces = preload("res://scripts/f07_setpieces.gd")
const Safe = preload("res://scripts/safe_texture.gd")
const DT := 1.0 / 60.0
const KEYS := ["ceu","bairro","casa","porao","pisos","telhados","objetos","moradora"]
var failures: Array[String] = []

func _initialize() -> void:
	call_deferred("_run")

func check(ok: bool, label: String) -> void:
	if not ok:
		failures.append(label)
		print("F07ART: ",label)

func place(game, point: Vector2) -> void:
	game._clear_gameplay_input()
	game.hero_pos=point
	game.vertical_speed=0.0
	game.horizontal_velocity=0.0
	game.grounded=true

func redraw_at(game, point: Vector2) -> void:
	game.hero_pos=point
	game._update_camera(0.0)
	game.queue_redraw()
	await process_frame
	await process_frame

func artwork(game) -> void:
	check(game.f07_art.ready and game.f07_art.textures.size()==KEYS.size(),"all eight required house and resident textures load")
	for key in KEYS:
		var texture: Texture2D=game.f07_art.textures.get(key)
		check(texture!=null and texture.get_width()>0 and texture.get_height()>0,"decoded texture: "+key)
	for key in ["ceu","bairro","casa","porao"]:
		var target := "res://assets/art/f07/%s_noite.png" % key
		var source := Safe.read_pixels(target)
		var texture: Texture2D=game.f07_art.textures.get(key)
		check(source!=null and texture!=null,"night parallax file loaded: "+key)
		if source!=null and texture!=null:
			var pixels := texture.get_image()
			check(pixels!=null and pixels.get_size()==source.get_size() and pixels.get_data()==source.get_data(),"active layer uses night PNG, not daytime version: "+key)
	var atlases := {"pisos":Vector2(256,60),"telhados":Vector2(256,18),"objetos":Vector2(512,256)}
	for key in atlases:
		var texture: Texture2D=game.f07_art.textures.get(key)
		if texture!=null:
			check(texture.get_size()==atlases[key],"native atlas dimensions: "+key)
	var props: Texture2D=game.f07_art.textures.get("objetos")
	if props!=null and props.get_size()==atlases.objetos:
		var pixels := props.get_image()
		for i in range(8):
			var cell := Rect2i((i%4)*128,floori(float(i)/4.0)*128,128,128)
			var region := pixels.get_region(cell)
			check(region.get_used_rect().has_area(),"prop cell has visible pixels: "+str(i))
			check(region.get_pixel(0,0).a<0.1 and region.get_pixel(127,127).a<0.1,"prop gutters transparent: "+str(i))

func check_vases(game) -> void:
	check(not Setpieces.VASES.is_empty(),"timed breakable vases present")
	for spec in Setpieces.VASES:
		var feet := Vector2(float(spec.x),float(spec.floor))
		var body := Rect2(feet-Vector2(11,101),Vector2(22,101))
		var warning := -1.0
		var danger := -1.0
		var interval := float(spec.period)
		for i in range(ceili(interval*120.0)):
			var sample := float(i)/120.0
			var state := Setpieces.vase_state(spec,sample)
			var phase := str(state.phase).to_lower()
			if warning<0.0 and phase in ["warning","warn","aviso","arming"]:
				warning=sample
			if danger<0.0 and Setpieces.hit(body,feet,sample)!=Vector2.INF:
				danger=sample
		check(warning>=0.0 and danger>=0.0,"visible warning and timed dangerous window at "+str(feet.x))
		if warning<0.0 or danger<0.0:
			continue
		place(game,feet)
		game.hurt_grace=0.0
		game.hazard_clock=warning
		check(not game._check_threat_collisions(feet.y,DT) and game.health==3,"warning causes no damage at "+str(feet.x))
		await redraw_at(game,feet)
		place(game,feet)
		game.hazard_clock=danger
		var state := Setpieces.vase_state(spec,danger)
		var contact: Rect2=state.rect
		check(contact.has_area() and contact.intersects(body),"visible falling vase matches collision rectangle")
		var clear_feet := feet+Vector2(38,0)
		var clear_body := Rect2(body.position+Vector2(38,0),body.size)
		check(Setpieces.hit(clear_body,clear_feet,danger)==Vector2.INF,"vase contact stays local, not a lane-wide hit")
		await redraw_at(game,feet)
		place(game,feet)
		check(game._check_threat_collisions(feet.y,DT) and game.health==2 and game.hurt_grace>0.0,"actual vase hit costs exactly one heart")
		check(not game._check_threat_collisions(feet.y,DT) and game.health==2,"same vase during grace does not stack damage")
		game._restart_stage()

func check_tiles(game) -> void:
	var lower_floors := [178.0,173.0,170.0]
	check(Setpieces.TILES.size()==lower_floors.size(),"three embedded roof breakaways each have a recovery landing")
	for i in range(mini(Setpieces.TILES.size(),lower_floors.size())):
		game._restart_stage()
		var tile: Rect2=Setpieces.TILES[i]
		var feet := Vector2(tile.get_center().x,tile.position.y)
		var landing_y: float=lower_floors[i]
		check(tile.position.y==Stage.ROOF_Y,"breakaway tile belongs to the actual roof surface")
		check(game._has_support(tile.position.x-10.0,tile.position.y) and game._has_support(tile.end.x+10.0,tile.position.y),"breakaway span has permanent roof on both sides")
		check(game._has_support(feet.x,landing_y),"real balcony supports a safe recovery below the slot")
		check(game._f07_supports().has(tile) and game._has_support(feet.x,feet.y),"intact tile is a real collision surface")
		place(game,feet)
		for _tick in range(18):
			game._physics_process(DT)
		check(game.f07_tile_elapsed[i]>0.0 and game.f07_tile_elapsed[i]<Setpieces.TILE_BREAK and game._f07_supports().has(tile),"tile first cracks while retaining support")
		await redraw_at(game,feet)
		for _tick in range(28):
			game._physics_process(DT)
		check(not game._f07_supports().has(tile) and not game._has_support(feet.x,feet.y),"broken slot has no invisible roof collision")
		check(game.hero_pos.y>feet.y+1.0 or not game.grounded,"Chapolin falls through the broken tile")
		for _tick in range(50):
			game._physics_process(DT)
			if game.grounded and absf(game.hero_pos.y-landing_y)<1.0:
				break
		check(game.grounded and absf(game.hero_pos.y-landing_y)<1.0,"fall from actual roof settles on the recovery balcony")
		await redraw_at(game,game.hero_pos)
		# The optional recovery balcony runs directly beneath. A restored tile
		# must not appear inside a player waiting on that route.
		for _tick in range(ceili((Setpieces.TILE_RESET+0.2)/DT)):
			game._physics_process(DT)
		check(not game._f07_supports().has(tile) and game.grounded and absf(game.hero_pos.y-landing_y)<1.0,"tile does not reform around a player below")
		place(game,Stage.RESPAWN)
		for _tick in range(480):
			game._physics_process(DT)
			if game._f07_supports().has(tile):
				break
		check(game._f07_supports().has(tile) and game._has_support(feet.x,feet.y),"roof tile reforms after leaving the lower balcony")
	game._restart_stage()

func check_furniture(game) -> void:
	check(Stage.FURNITURE.size()>=3,"table and crates have optional working tops")
	for prop in Stage.FURNITURE:
		game._restart_stage()
		var top: Rect2=prop.top
		var art_rect: Rect2=prop.art
		var ground_y := art_rect.end.y
		var x := top.get_center().x
		var name: String=prop.asset
		check(art_rect.encloses(top) and game._has_support(x,top.position.y),"aligned furniture support: "+name)
		check(game._has_support(x,ground_y),"permanent floor stays passable below: "+name)
		var before := Vector2(top.position.x-15.0,ground_y)
		place(game,before)
		check(game._move_x_with_crates(top.size.x+30.0)>top.end.x,"furniture is never a horizontal barrier: "+name)
		place(game,Vector2(x,ground_y))
		game.jump_requested=true
		var above := false
		var landed := false
		for _tick in range(120):
			game._physics_process(DT)
			above=above or game.hero_pos.y<top.position.y-4.0
			if above and game.grounded and absf(game.hero_pos.y-top.position.y)<1.0:
				landed=true
				break
		check(above and landed,"jump passes through one-way top and lands visibly: "+name)
	game._restart_stage()

func interact_at_station(game, station: Vector3) -> void:
	place(game,Vector2(station.x,station.y))
	var event := InputEventKey.new()
	event.keycode=KEY_E
	event.pressed=true
	game._input(event)

func check_rescue_checkpoint(game) -> void:
	game._restart_stage()
	var stations := Stage.levers()
	var checkpoint := Stage.MAIN_CHECKPOINT
	var key := Stage.RESCUE_KEY
	var key_floor := Vector2(key.x,174)
	check(key==Vector2(2300,112) and game._has_support(key.x,key_floor.y),"key is supported at chest height on the gallery")
	place(game,key_floor)
	game._update_level_progress()
	check(not game.f07_has_key,"key waits for the cellar objective")
	check(checkpoint==Vector2(2704,300) and game.stage_data.checkpoints()==[checkpoint],"only checkpoint is just beyond the rescue at x2704")
	place(game,checkpoint)
	game._update_level_progress()
	check(not game.checkpoint_active and game.respawn_point==Stage.RESPAWN,"new checkpoint is locked before rescue")
	interact_at_station(game,stations[0])
	check(game.lever_states[0] and not game.lever_states[1],"cellar gate unlocks before rescue but does not validate the checkpoint")
	place(game,checkpoint)
	game._update_level_progress()
	check(not game.checkpoint_active and game.respawn_point==Stage.RESPAWN,"visiting checkpoint after cellar but before rescue does not activate")
	game._respawn()
	check(game.hero_pos==Stage.RESPAWN and game.lever_states[0] and not game.lever_states[1] and not game.f07_has_key,"pre-key respawn returns to start without undoing cellar objective")
	interact_at_station(game,stations[1])
	check(not game.lever_states[1] and not game.f07_has_key,"rescue action is refused after cellar but without gallery key")
	place(game,Vector2(key.x,300))
	game._update_level_progress()
	check(not game.f07_has_key,"walking below the gallery cannot pick up the key")
	place(game,key_floor)
	game._update_level_progress()
	check(game.f07_has_key and game.lever_states[0] and not game.lever_states[1],"body contact on gallery picks up key without yet rescuing resident")
	game._respawn()
	check(game.hero_pos==Stage.RESPAWN and game.f07_has_key and game.lever_states[0] and not game.checkpoint_active,"pre-checkpoint respawn retains acquired key")
	interact_at_station(game,stations[1])
	check(game.lever_states[0] and game.lever_states[1] and game.f07_has_key and not game.checkpoint_active,"keyed rescue retains earlier goals without activating a remote checkpoint")
	place(game,Vector2(2350,300))
	game._update_level_progress()
	check(not game.checkpoint_active,"old x2350 checkpoint no longer exists")
	place(game,checkpoint)
	game._update_level_progress()
	check(game.checkpoint_active and game.respawn_point==checkpoint,"checkpoint activates only after rescue and contact")
	game._respawn()
	check(game.hero_pos==checkpoint and game.lever_states[0] and game.lever_states[1] and game.f07_has_key,"post-rescue respawn returns to x2704 with both objectives and key intact")
	game._restart_stage()
	check(not game.checkpoint_active and game.respawn_point==Stage.RESPAWN and game.lever_states.count(true)==0 and not game.f07_has_key,"manual restart resets checkpoint, key and mission flags")

func _run() -> void:
	var game = (load("res://scenes/main.tscn") as PackedScene).instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game.sound_enabled=false
	check(game.title_active,"real game starts at title screen")
	game._pointer_pressed(game.CAST_PREVIEW_RECT.get_center(),1)
	game._pointer_pressed(game.phase_selector.stage_rect(6).get_center(),1)
	check(game.stage_data.number==7 and game.test_run and not game.title_active,"selecting F07 enters the playable test, not campaign")
	if game.stage_data.number==7:
		artwork(game)
		for point in [Stage.RESPAWN,Vector2(1180,500),Stage.MAIN_CHECKPOINT,Vector2(3210,100),Vector2(3930,100),Vector2(4395,100)]:
			await redraw_at(game,point)
		await check_vases(game)
		await check_tiles(game)
		check_furniture(game)
		check_rescue_checkpoint(game)
		check(game.stage_data.checkpoints()==[Stage.MAIN_CHECKPOINT] and game.health==3 and game.lives==5,"hazards preserve regular restart, checkpoint count, and life policy")
		game._select_test_phase(6)
		check(game.stage_data.number==6 and game.f06_art.ready,"F06 remains selectable with original art")
	game.queue_free()
	await process_frame
	print("CA-F07-ART-HAZARDS: ","OK" if failures.is_empty() else "FALHA ("+str(failures.size())+")")
	quit(0 if failures.is_empty() else 1)
