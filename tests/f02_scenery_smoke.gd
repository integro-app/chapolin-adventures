extends SceneTree
const Scenery=preload("res://scripts/f02_scenery_challenge.gd")
var failed:=false
func check(ok: bool,label: String) -> void:
	if not ok:
		failed=true
		push_error("SCENERY: "+label)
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
	for i in range(Scenery.DECKS.size()):
		var deck: Rect2=Scenery.DECKS[i]
		var x: float=deck.get_center().x
		game.hero_pos=Vector2(x,deck.position.y-20)
		game.grounded=false
		check(is_equal_approx(game._find_landing_surface(deck.position.y-20,deck.position.y+10,x),deck.position.y),"temporary deck catches descent")
		game.hero_pos=Vector2(x,deck.position.y)
		game.grounded=true
		game._tick_f02_decks(0.4)
		check(game._has_support(x,deck.position.y),"warning still solid")
		game._tick_f02_decks(0.5)
		check(not game._has_support(x,deck.position.y) and not game.grounded,"deck collapses and drops hero")
		check(game._find_landing_surface(deck.position.y-1,deck.position.y+10,x)==INF,"collapsed deck no collision")
		game.hero_pos=Vector2(x,deck.position.y+40)
		game._tick_f02_decks(Scenery.RECOVERY_TIME+0.1)
		check(not game._has_support(x,deck.position.y),"no rebuild inside hero")
		game.hero_pos=Vector2(120,300)
		game._tick_f02_decks(0.25)
		check(game._has_support(x,deck.position.y),"safe restoration")
	# Existing life remains hidden behind the curtain until a regular hit.
	var idx: int=Scenery.CURTAIN_PANEL
	game.hero_pos=Vector2(4560,245)
	game.grounded=true
	var before: int=game.lives
	game._collect_secret_rewards()
	check(game.lives==before,"curtain reward initially hidden")
	game.hero_pos=Vector2(4490,245)
	game.combat_facing=1
	game.combat_attack_step=1
	game.combat_attack_state="attack_1"
	game.combat_hit_pending=true
	game._resolve_combo_hit()
	check(game.fragile_broken[idx],"curtain opened by normal attack")
	game.hero_pos=Vector2(4560,245)
	game._collect_secret_rewards()
	game._collect_secret_rewards()
	check(game.lives==before+1 and game.secret_collected[idx],"one life only")
	game._respawn()
	check(game.secret_collected[idx] and game.fragile_broken[idx] and game._f02_live_decks().size()==2,"respawn preserves reward and restores decks")
	game._restart_stage()
	check(not game.secret_collected[idx] and not game.fragile_broken[idx],"fresh attempt resets curtain")
	game.queue_free()
	await process_frame
	print("CA-F02-SCENERY-001: ","FALHA" if failed else "OK")
	quit(1 if failed else 0)
