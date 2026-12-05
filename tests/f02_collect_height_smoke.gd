extends SceneTree
const Stage = preload("res://scripts/stage_f02.gd")
var failed := false
func check(ok: bool,label: String) -> void:
	if not ok:
		failed=true
		push_error("COLLECTHEIGHT: "+label)
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	check(Stage.golden_hearts().size()==143 and Stage.medals().size()==11,"counts")
	check(Stage.golden_hearts()[0]==Vector2(165,238),"first floor heart at chest")
	check(Stage.medals()[0]==Vector2(305,183),"first elevated medal at chest")
	check(Stage.medals()[Stage.PLATE_MEDAL_INDEX]==Vector2(1535,478),"plate medal chest")
	check(Stage.combat_pickups()[0]==Vector3(130,238,1),"hammer chest")
	check(Stage.golden_hearts().has(Vector2(4655,277)),"low tunnel intentionally unchanged")
	set_meta("ca_start_test_stage",2)
	var game=load("res://scenes/main.tscn").instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game._finish_story()
	game.hero_pos=Vector2(165,300)
	game.grounded=true
	game._update_level_progress()
	check(game.golden_heart_collected[0],"collect chest heart standing")
	game.hero_pos=Vector2(305,245)
	game._update_level_progress()
	check(game.medal_collected[0],"collect chest medal on deck")
	game.queue_free()
	await process_frame
	print("CA-COLLECT-HEIGHT-001: ","FALHA" if failed else "OK")
	quit(1 if failed else 0)
