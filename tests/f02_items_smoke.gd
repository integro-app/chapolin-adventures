extends SceneTree
const Stage = preload("res://scripts/stage_f02.gd")
const Items = preload("res://scripts/f02_items.gd")
var failed := false
func check(ok: bool,label: String) -> void:
	if not ok:
		failed=true
		push_error("ITEMSYSTEM: "+label)
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	check(Items.COIN.get_size()==Vector2(224,28) and Items.LIFE.get_size()==Vector2(224,28),"actual atlas sizes")
	check(Items.frame(0,0)==0 and Items.frame(0.8,0)==0 and Items.frame(0.4,0)==4,"loop")
	set_meta("ca_start_test_stage",2)
	var game=load("res://scenes/main.tscn").instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game._finish_story()
	check(game.lives==5 and game.health==3 and game.f02_barrels_broken.size()==7,"starting rules")
	check(game.combat_pickups.size()==8,"random slots")
	var kinds: Array[Vector3]=game.combat_pickups.duplicate()
	game.golden_heart_bank=99
	game.hero_pos=Vector2(165,300)
	game.grounded=true
	game._collect_golden_hearts()
	check(game.lives==6 and game.golden_heart_bank==0,"100 CH = life")
	# Mission barrel cannot be bypassed. Break using the real combo impact.
	game.hero_pos=Vector2(1290,110)
	game._update_level_progress()
	check(not game.film_reels[0],"film hidden")
	game.hero_pos=Vector2(1255,110)
	game.combat_facing=1
	game.combat_attack_step=1
	game.combat_attack_state="attack_1"
	game.combat_hit_pending=true
	game._resolve_combo_hit()
	check(game.f02_barrels_broken[0],"normal attack breaks mission barrel")
	game.hero_pos=Vector2(1290,110)
	game._update_level_progress()
	check(game.film_reels[0],"film released")
	game.hero_pos=Vector2(Items.BARRELS[2][0],Items.BARRELS[2][1])
	game.health=1
	game._collect_combat_pickups()
	check(not game.pickup_collected[2] and game.sandwich_pending_index<0,"sandwich hidden")
	check(game._break_f02_barrels(Items.bounds(2)),"food barrel")
	game._collect_combat_pickups()
	if game.sandwich_pending_index>=0: game._resolve_sandwich_bite()
	check(game.health==2 and game.pickup_collected[2],"food heals one")
	game._respawn()
	check(game.f02_barrels_broken[0] and game.pickup_collected[2] and game.combat_pickups==kinds,"respawn preserves contents and claims")
	game.hammer_unlocked=true
	game.horn_unlocked=true
	game.horn_charges=3
	game.nano_unlocked=true
	game.nano_charges=3
	game.f02_active_tool="hammer"
	game.health=3
	game.hurt_grace=0.0
	game._take_damage(game.hero_pos.x+30)
	check(game.health==3 and not game.hammer_unlocked and game.f02_dropped_hammer.x>=0 and game.horn_charges==3 and game.nano_charges==3,"hammer absorbs; other tools kept")
	game.hurt_grace=0.0
	game.strong_knockback_active=false
	game.f02_active_tool="horn"
	game._take_damage(game.hero_pos.x+30)
	check(game.health==2 and not game.horn_unlocked and game.nano_charges==3,"only active tool lost")
	game._restart_stage()
	check(game.f02_barrels_broken.count(true)==0 and game.f02_active_tool.is_empty(),"fresh run reset")
	game.queue_free()
	await process_frame
	print("CA-ITEM-SYSTEM-001: ","FALHA" if failed else "OK")
	quit(1 if failed else 0)
