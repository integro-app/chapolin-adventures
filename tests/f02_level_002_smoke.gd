extends SceneTree
const Stage=preload("res://scripts/stage_f02.gd")
const Items=preload("res://scripts/f02_items.gd")
const Collision=preload("res://scripts/f02_collision_final.gd")
var failed:=false
func check(ok: bool,label: String) -> void:
	if not ok:
		failed=true
		push_error("LEVEL002: "+label)
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	var solid := Rect2(100,50,40,50)
	check(Collision.side_stop(50,180,100,64,11,solid)==89.0,"sweep right")
	check(Collision.side_stop(180,50,100,64,11,solid)==151.0,"sweep left")
	check(Collision.side_stop(95,99,100,64,11,solid)==95.0,"overlap does not teleport")
	check(Collision.side_stop(95,80,100,64,11,solid)==80.0,"retreat from overlap")
	check(Collision.side_stop(120,125,100,64,11,solid)==125.0 and Collision.side_stop(120,115,100,64,11,solid)==115.0,"center overlap permits escape")
	check(Collision.side_stop(50,180,50,64,11,solid)==180.0,"top remains traversable")
	check(Collision.side_stop(50,180,190,64,11,solid)==180.0,"no collision below prop")
	check(Collision.ceiling_stop(220,130,120,64,11,solid)==164.0,"upward ceiling sweep")
	check(Collision.ceiling_stop(220,130,80,64,11,solid)==130.0,"clear adjacent jump")
	check(Collision.ceiling_stop(130,220,120,64,11,solid)==220.0,"fall unaffected")
	check(Collision.swept_box(Rect2(20,20,10,10),100).intersects(Rect2(60,20,2,10)),"thin obstacle in swept crate path")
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
	# Real F02 runtime with isolated fixture: no involuntary crate displacement.
	game.crates.clear()
	game.crates.append(Rect2(195,266,34,34))
	game.hero_pos=Vector2(184,300)
	game.grounded=true
	game.is_crouching=false
	game.crawling=false
	var original: Rect2=game.crates[0]
	check(is_equal_approx(game._move_x_with_crates(5.0,0),184.0),"platform carry cannot push")
	check(game.crates[0]==original,"no crate mutation without input")
	check(is_equal_approx(game._move_x_with_crates(5.0,1),189.0),"intentional grounded push")
	check(is_equal_approx(game.crates[0].position.x,200.0),"crate travels exact distance")
	game.fragile_walls.append(Rect2(240,250,2,50))
	game.fragile_broken.append(false)
	game.hero_pos=Vector2(189,300)
	var before_blocked: Rect2=game.crates[0]
	check(is_equal_approx(game._move_x_with_crates(30.0,1),189.0),"crate cannot cross thin wall")
	check(game.crates[0]==before_blocked,"blocked push has no side effect")
	game.fragile_walls.pop_back()
	game.fragile_broken.pop_back()
	game.hero_pos=Vector2(189,300)
	game.grounded=false
	check(is_equal_approx(game._move_x_with_crates(5.0,1),189.0),"airborne contact cannot push")
	game.hero_pos=Vector2(215,410)
	check(is_equal_approx(game._f02_ceiling_stop(410,350),401.0),"real crate underside")
	game.queue_free()
	await process_frame
	print("CA-F02-LEVEL-FINAL-002: ","FALHA" if failed else "OK")
	quit(1 if failed else 0)
