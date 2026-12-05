extends SceneTree
# Mission lifecycle, with controlled placement at the real interaction points.
# Not a continuous traversal or Android visual/performance certification.
const Stage = preload("res://scripts/stage_f02.gd")
var failed := false
func check(ok: bool, label: String) -> void:
	if not ok:
		failed=true
		push_error("F02FINAL: "+label)
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	set_meta("ca_start_test_stage",2)
	var game=load("res://scenes/main.tscn").instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game._finish_story()
	game.hurt_grace=30.0
	check(game.test_run and game.stage_data.number==2,"isolated F02")
	check(game._f02_next_objective()=="PEGUE O FILME 1","initial objective")
	check(Stage.checkpoints().size()==1 and Stage.checkpoint()==Vector2(2510,300),"one checkpoint near midpoint")
	check(Stage.checkpoint_index_from_save({"checkpoint_layout_version":1,"tutorial_checkpoint_index":0})==-1,"old early checkpoint not migrated forward")
	check(Stage.checkpoint_index_from_save({"checkpoint_layout_version":1,"tutorial_checkpoint_index":1})==0,"old central checkpoint migrated")
	check(Stage.checkpoint_index_from_save({"checkpoint_layout_version":2,"tutorial_checkpoint_index":0})==0,"new checkpoint restored")
	game.hero_pos=Vector2(870,300)
	game.grounded=true
	game._update_level_progress()
	check(not game.checkpoint_active and game.respawn_point==Stage.RESPAWN,"removed early checkpoint cannot activate")
	var door: Rect2=Stage.exit_door()
	game.hero_pos=Vector2(door.get_center().x,door.end.y)
	game.grounded=true
	game._update_level_progress()
	check(not game.stage_complete,"exit locked without objectives")
	game.hero_pos=Stage.REELS[0]+Vector2(0,32)
	game._update_level_progress()
	check(not game.film_reels[0],"film hidden until barrel broken")
	game._break_f02_barrels(Rect2(Stage.REELS[0]+Vector2(-17,0),Vector2(34,32)))
	game._update_level_progress()
	check(game.film_reels[0] and game._f02_next_objective()=="LUZES 0/3","first reel and next task")
	var projector: Vector3=game.lever_points[1]
	game.hero_pos=Vector2(projector.x,projector.y)
	game._activate_nearby_lever()
	check(not game.lever_states[1],"projector requires three lights")
	for i in range(2,5):
		var p: Vector3=game.lever_points[i]
		game.hero_pos=Vector2(p.x,p.y)
		game._update_level_progress()
	check(game._f02_next_objective()=="LIGUE O PROJETOR","all lights")
	game.hero_pos=Vector2(projector.x,projector.y)
	game._activate_nearby_lever()
	check(game.lever_states[1] and game._f02_next_objective()=="ABRA O ACESSO","projector activated")
	var mark: Vector2=Stage.checkpoints()[0]
	game.hero_pos=mark
	game._update_level_progress()
	check(game.checkpoint_active and game.respawn_point==mark,"single central checkpoint")
	var access: Vector3=game.lever_points[0]
	game.hero_pos=Vector2(access.x,access.y)
	game._activate_nearby_lever()
	check(game.lever_states[0],"basement access")
	for removed in [Vector2(2920,600),Vector2(4420,300)]:
		game.hero_pos=removed
		game._update_level_progress()
		check(game.respawn_point==mark and game.tutorial_checkpoint_index==0,"removed checkpoint cannot replace central")
	game._respawn()
	check(game.hero_pos==mark and game.film_reels[0] and game.lever_states.count(true)==5,"respawn preserves mission")
	game._break_f02_barrels(Rect2(Stage.REELS[1]+Vector2(-17,0),Vector2(34,32)))
	game.hero_pos=Stage.REELS[1]+Vector2(0,32)
	game.grounded=true
	game._update_level_progress()
	check(game._tutorial_exit_ready() and game._f02_next_objective()=="VÁ À SAÍDA","second reel and exit")
	game.hero_pos=Vector2(door.get_center().x,door.end.y)
	game._update_level_progress()
	check(game.stage_complete and game.story_active and game.stage_result_recorded,"completion and farewell")
	game._finish_story()
	check(not game.story_active and game.stage_complete,"results after farewell")
	game.queue_redraw()
	await process_frame
	game._restart_stage()
	check(not game.stage_complete and not game.stage_result_recorded and not game.checkpoint_active and game.film_reels.count(true)==0 and game.lever_states.count(true)==0,"clean restart")
	game.queue_free()
	await process_frame
	print("CA-F02-FINAL-001: ","FALHA" if failed else "OK")
	quit(1 if failed else 0)
