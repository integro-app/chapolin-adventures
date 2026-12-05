extends SceneTree
const Stage = preload("res://scripts/stage_f02.gd")
var failed := false
func check(ok: bool, label: String) -> void:
	if not ok:
		failed=true
		push_error("F02LEVEL: "+label)
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	check(Stage.golden_hearts().size()==143 and Stage.medals().size()==11 and Stage.enemy_patrols().size()==12,"preserved counts")
	var surfaces: Array[Rect2]=Stage.ground()
	surfaces.append_array(Stage.platforms())
	for hazard in Stage.falling_props():
		var supported := false
		for surface in surfaces:
			if is_equal_approx(hazard.y,surface.position.y) and hazard.x>=surface.position.x and hazard.x<=surface.end.x:
				supported=true
				break
		check(supported,"hazard support "+str(hazard))
	check(absf(Stage.falling_props()[4].x-3501.0)>=35.0,"ladder approach")
	check(absf(Stage.falling_props()[2].x-2310.0)>=60.0,"third light approach")
	check(Stage.moving_obstacles()[5].y<=4330.0,"checkpoint approach")
	check(not Stage.medal_available(Stage.PLATE_MEDAL_INDEX,false),"plate reward locked")
	set_meta("ca_start_test_stage",2)
	var game=load("res://scenes/main.tscn").instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game._finish_story()
	var idx: int=Stage.PLATE_MEDAL_INDEX
	game.hero_pos=Vector2(1535,540)
	game.grounded=true
	game._update_level_progress()
	check(not game.medal_collected[idx],"cannot bypass reward from lift side")
	game.hero_pos=Vector2(1400,540)
	check(game._try_push_crate(3,65.0) and game.puzzle_gate_open,"actual crate plate opens gate")
	game.hero_pos=Vector2(1535,540)
	game._update_level_progress()
	check(game.medal_collected[idx],"reward acquired")
	var count: int=game.medal_count
	game._update_level_progress()
	check(game.medal_count==count,"no double collection")
	game._respawn()
	check(game.puzzle_gate_open and game.medal_collected[idx],"respawn preserves reward")
	game._restart_stage()
	check(not game.puzzle_gate_open and not game.medal_collected[idx],"restart resets puzzle")
	game.queue_free()
	await process_frame
	print("CA-F02-LEVEL-FINAL-001: ","FALHA" if failed else "OK")
	quit(1 if failed else 0)
