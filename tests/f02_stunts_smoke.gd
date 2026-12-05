extends SceneTree
const Stage=preload("res://scripts/stage_f02.gd")
const Stunts=preload("res://scripts/f02_stunts.gd")
var failed:=false
func check(ok: bool,label: String) -> void:
	if not ok:
		failed=true
		push_error("STUNTS: "+label)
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
	check(game.f02_stunts_done.size()==2 and not game._f02_medal_available(2) and not game._f02_medal_available(6),"optional rewards initially hidden")
	# Touching the prop or the reward is not enough.
	game.hero_pos=Vector2(970,300)
	game.grounded=true
	game._update_level_progress()
	check(not game.f02_stunts_done[0],"touch not activation")
	game.hero_pos=Vector2(1008,250)
	game._update_level_progress()
	check(not game.medal_collected[2],"cannot bypass hidden reward")
	# Actual regular attack on clapperboard.
	game.hero_pos=Vector2(930,300)
	game.combat_facing=1
	game.combat_attack_step=1
	game.combat_attack_state="attack_1"
	game.combat_hit_pending=true
	game._resolve_combo_hit()
	check(game.f02_stunts_done[0] and not Stunts.hazard_enabled(game.f02_stunts_done,"fall",0),"clapper disables falling prop")
	check(Stunts.hazard_enabled(game.f02_stunts_done,"fall",1),"unrelated hazard unchanged")
	check(not game._hit_f02_stunts(Stunts.bounds(0)),"no repeat activation")
	game.hero_pos=Vector2(1008,250)
	game._update_level_progress()
	check(game.medal_collected[2],"revealed medal collectible")
	var before: int=game.medal_count
	game._update_level_progress()
	check(game.medal_count==before,"no repeat medal")
	game.hero_pos=Vector2(3340,300)
	game.combat_facing=1
	game._resolve_hammer_special_impact()
	check(game.f02_stunts_done[1] and not Stunts.hazard_enabled(game.f02_stunts_done,"roll",4),"hammer brake")
	# Existing cardboard scenery now breakable without a powerup.
	game.hero_pos=Vector2(550,-15)
	game.combat_facing=1
	game.combat_attack_step=1
	game.combat_attack_state="attack_1"
	game.combat_hit_pending=true
	game._resolve_combo_hit()
	check(game.fragile_broken[2],"normal attack reveals cardboard secret")
	game._respawn()
	check(game.f02_stunts_done.count(true)==2 and game.medal_collected[2] and game.fragile_broken[2],"respawn keeps discoveries")
	game._restart_stage()
	check(game.f02_stunts_done.count(true)==0 and not game.fragile_broken[2] and not game.medal_collected[2],"restart resets discoveries")
	# Never needed for the mandatory exit.
	game.film_reels.fill(true)
	game.lever_states.fill(true)
	check(game._tutorial_exit_ready(),"optional interactions not mandatory")
	game.queue_free()
	await process_frame
	print("CA-F02-STUNTS-001: ","FALHA" if failed else "OK")
	quit(1 if failed else 0)
