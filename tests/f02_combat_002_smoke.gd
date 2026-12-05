extends SceneTree
const Polish=preload("res://scripts/f02_polish.gd")
const Combat=preload("res://scripts/combat_profiles.gd")
const Stage=preload("res://scripts/stage_f02.gd")
const Items=preload("res://scripts/f02_items.gd")
var failed:=false
func check(ok: bool,label: String) -> void:
	if not ok:
		failed=true
		push_error("COMBAT002: "+label)
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	var ordinary: Dictionary=Polish.profile(Combat.enemy("capanga_leve"),"capanga_leve",0)
	var timid: Dictionary=Polish.profile(Combat.enemy("capanga_leve"),"capanga_leve",4)
	var guard: Dictionary=Polish.profile(Combat.enemy("capanga"),"capanga",11)
	check(ordinary["role"]=="patrol" and timid["role"]=="skittish" and guard["role"]=="guard","distinct roles")
	check(guard["attack_windup"]>ordinary["attack_windup"] and guard["post_attack_recovery"]>ordinary["post_attack_recovery"],"readable stronger guard")
	check(timid["retreat_range"]>0 and guard["max_health"]==2 and timid["max_health"]==1,"preserved HP and retreat")
	var barrel: Rect2=Items.bounds(4)
	var solids: Array[Rect2]=[barrel]
	var a:=Vector2(barrel.position.x-20,barrel.end.y)
	var b:=Vector2(barrel.end.x+20,barrel.end.y)
	check(not Polish.lane_clear(a,b,solids),"barrel blocks line")
	check(is_equal_approx(Polish.clamp_patrol_x(a,b.x,13,solids),barrel.position.x-13),"barrel blocks enemy movement")
	check(is_equal_approx(Polish.clamp_patrol_x(b,a.x,13,solids),barrel.end.x+13),"reverse barrier")
	check(Polish.lane_clear(a-Vector2(0,100),b-Vector2(0,100),solids),"different height clear")
	set_meta("ca_start_test_stage",2)
	var game=load("res://scenes/main.tscn").instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game._finish_story()
	game.enemy_active.fill(false)
	game.enemy_active[4]=true
	game.enemy_positions[4]=Vector2(1910,-56)
	game.hero_pos=Vector2(1935,-56)
	game.enemy_attack_cooldown[4]=1.0
	game.enemy_recovery[4]=0.0
	game.enemy_attack_windup[4]=0.0
	game._update_enemy_patrols(0.1)
	check(game.enemy_positions[4].x<1910 and game.enemy_health[4]==1,"skittish retreat in real AI")
	game.enemy_recovery[4]=0.5
	var x: float=game.enemy_positions[4].x
	game._update_enemy_patrols(0.1)
	check(is_equal_approx(game.enemy_positions[4].x,x),"recovery remains stationary")
	check(game._f02_enemy_barriers().has(barrel),"live barrier integrated")
	game._break_f02_barrels(barrel)
	check(not game._f02_enemy_barriers().has(barrel),"broken barrier no longer blocks")
	check(Stage.enemy_types().size()==12 and Stage.checkpoints().size()==1,"existing stage counts")
	game.queue_free()
	await process_frame
	print("CA-F02-COMBAT-002: ","FALHA" if failed else "OK")
	quit(1 if failed else 0)
