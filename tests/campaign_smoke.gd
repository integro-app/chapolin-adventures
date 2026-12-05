extends SceneTree
const Guard=preload("res://scripts/f01_save_guard.gd")
const Stage=preload("res://scripts/stage_f02.gd")
const Items=preload("res://scripts/f02_items.gd")
const PATH: String="user://chapolin_save_tutorial_v2.json"
var failed:=false
func check(ok: bool,label: String) -> void:
	if not ok:
		failed=true
		push_error("CAMPAIGN: "+label)
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	if OS.get_environment("CA_QA_ISOLATED")!="1":
		quit(2)
		return
	var backup: Dictionary={}
	for suffix in ["",".bak",".tmp",".bak.tmp"]:
		if FileAccess.file_exists(PATH+suffix):
			backup[suffix]=FileAccess.get_file_as_bytes(PATH+suffix)
			DirAccess.remove_absolute(ProjectSettings.globalize_path(PATH+suffix))
	var scene:=load("res://scenes/main.tscn") as PackedScene
	var game=scene.instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game._begin_from_title(true)
	game._finish_story()
	game.lives=7
	game.health=2
	game.golden_heart_bank=63
	game.hammer_unlocked=true
	game.horn_unlocked=true
	game.horn_charges=2
	game.nano_unlocked=true
	game.nano_charges=1
	game.stage_complete=true
	game._record_stage_result()
	var record: Dictionary=game.stage_records.duplicate(true)
	check(game._request_campaign_advance(),"normal next stage")
	for i in range(350):
		await process_frame
		if not game.stage_loading: break
	check(not game.stage_loading and game.stage_data.number==2 and not game.test_run,"F02 campaign")
	check(game.lives==7 and game.health==2 and game.golden_heart_bank==63,"carry lives health CH")
	check(game.hammer_unlocked and game.horn_charges==2 and game.nano_charges==1 and game.stage_records==record,"carry inventory records")
	check(not game.stage_complete and game.film_reels.count(true)==0,"fresh objectives")
	game._finish_story()
	game._break_f02_barrels(Items.bounds(0))
	game._hit_f02_stunts(Rect2(954,254,32,34))
	game.hero_pos=Stage.REELS[0]+Vector2(0,32)
	game.grounded=true
	game._update_level_progress()
	check(game.film_reels[0],"film taken")
	var mark: Vector2=Stage.checkpoint()
	game.hero_pos=mark
	game._update_level_progress()
	game.f02_active_tool="horn"
	var picks: Array[Vector3]=game.combat_pickups.duplicate()
	game._save_game()
	check(int(Guard.read(PATH,1).get("stage_number",0))==2,"stage in save")
	game.save_dirty=false
	game.queue_free()
	await process_frame
	var loaded=scene.instantiate()
	root.add_child(loaded)
	loaded.set_physics_process(false)
	loaded.set_process(false)
	check(loaded.title_active and loaded.stage_data.number==2 and not loaded.test_run,"resume title on F02")
	check(loaded.lives==7 and loaded.health==2 and loaded.horn_charges==2 and loaded.nano_charges==1,"resume resources")
	check(loaded.film_reels[0] and loaded.f02_barrels_broken[0] and loaded.respawn_point==mark and loaded.combat_pickups==picks and loaded.f02_active_tool=="horn","resume mission checkpoint loot and active tool")
	check(loaded.f02_stunts_done[0] and not loaded.f02_stunts_done[1],"resume optional stage interactions")
	var before: String=FileAccess.get_file_as_string(PATH)
	loaded._select_test_phase(1)
	check(loaded.test_run and loaded.stage_data.number==1,"selector can test tutorial from F02 save")
	check(FileAccess.get_file_as_string(PATH)==before,"test leaves campaign file untouched")
	loaded.queue_free()
	await process_frame
	var fresh=scene.instantiate()
	root.add_child(fresh)
	fresh.set_physics_process(false)
	fresh.set_process(false)
	fresh._begin_from_title(true)
	check(fresh.stage_data.number==1 and fresh.lives==5 and fresh.golden_heart_bank==0,"new adventure restarts F01")
	fresh.save_dirty=false
	fresh.queue_free()
	await process_frame
	for suffix in ["",".bak",".tmp",".bak.tmp"]:
		DirAccess.remove_absolute(ProjectSettings.globalize_path(PATH+suffix))
		if backup.has(suffix):
			var f:=FileAccess.open(PATH+suffix,FileAccess.WRITE)
			f.store_buffer(backup[suffix])
			f.close()
	print("CA-CAMPAIGN-001: ","FALHA" if failed else "OK")
	quit(1 if failed else 0)
