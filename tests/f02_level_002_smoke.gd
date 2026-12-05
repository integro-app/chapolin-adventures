extends SceneTree
const Stage=preload("res://scripts/stage_f02.gd")
const Items=preload("res://scripts/f02_items.gd")
var failed:=false
func check(ok: bool,label: String) -> void:
	if not ok:
		failed=true
		push_error("LEVEL002: "+label)
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	check(Stage.ladders().size()==17 and Stage.moving_platforms().size()==6 and Stage.platforms().size()==30,"simplified map")
	check(Stage.golden_hearts().size()==143 and Stage.medals().size()==11 and Stage.checkpoints().size()==1,"economy and checkpoint")
	var surfaces: Array[Rect2]=Stage.ground()
	surfaces.append_array(Stage.platforms())
	for i in range(Items.BARRELS.size()):
		var barrel: Rect2=Items.bounds(i)
		var supported:=false
		for floor in surfaces:
			if absf(floor.position.y-barrel.end.y)<0.1 and barrel.get_center().x>=floor.position.x and barrel.get_center().x<=floor.end.x:
				supported=true
				break
		check(supported,"barrel supported "+str(i))
	set_meta("ca_start_test_stage",2)
	var game=load("res://scenes/main.tscn").instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game._finish_story()
	game.hurt_grace=30.0
	var barrel: Rect2=Items.bounds(6)
	check(barrel.size==Vector2(48,56),"larger solid")
	game.hero_pos=Vector2(barrel.position.x-25,barrel.end.y)
	game.grounded=true
	var half: float=game._hero_collision_half_width()
	check(is_equal_approx(game._move_x_with_crates(60.0),barrel.position.x-half),"left side blocked")
	game.hero_pos=Vector2(barrel.end.x+25,barrel.end.y)
	check(is_equal_approx(game._move_x_with_crates(-60.0),barrel.end.x+half),"right side blocked")
	game.hero_pos=Vector2(barrel.get_center().x,barrel.position.y-25)
	game.grounded=false
	game.vertical_speed=70.0
	for i in range(30):
		game._physics_process(1.0/60.0)
		if game.grounded: break
	check(game.grounded and is_equal_approx(game.hero_pos.y,barrel.position.y),"jump landing on barrel")
	check(not game.f02_barrels_broken[6] and game._has_support(game.hero_pos.x,game.hero_pos.y),"landing never breaks barrel")
	game.hero_pos=Vector2(barrel.position.x-half,barrel.end.y)
	game.combat_facing=1
	game.combat_attack_step=1
	game.combat_attack_state="attack_1"
	game.combat_hit_pending=true
	game._resolve_combo_hit()
	check(game.f02_barrels_broken[6],"normal attack breaks solid")
	check(not game._has_support(barrel.get_center().x,barrel.position.y),"broken barrel no longer supports")
	check(game._move_x_with_crates(60.0)>barrel.position.x,"pass after break")
	var other: Rect2=Items.bounds(4)
	game.hero_pos=Vector2(other.position.x-half,other.end.y)
	game.combat_facing=1
	game._resolve_hammer_special_impact()
	check(game.f02_barrels_broken[4],"hammer breaks solid")
	game._respawn()
	check(game.f02_barrels_broken[6] and game.f02_barrels_broken[4],"persist on respawn")
	game._restart_stage()
	check(game.f02_barrels_broken.count(true)==0,"reset solid barrels on restart")
	game.queue_free()
	await process_frame
	print("CA-F02-LEVEL-FINAL-002: ","FALHA" if failed else "OK")
	quit(1 if failed else 0)
