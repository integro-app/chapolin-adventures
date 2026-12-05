extends SceneTree
const Art = preload("res://scripts/f02_art.gd")
const Stage = preload("res://scripts/stage_f02.gd")
var failed := false
func check(value: bool,label: String) -> void:
	if not value:
		failed=true
		push_error("CINEMATIC: "+label)
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	check(Art.CIN_KEYS.size()==62 and Art.total_keys()==137,"asset catalog")
	var common := 0
	var rare := 0
	for pickup in Stage.combat_pickups():
		if int(pickup.z)==4:
			common+=1
		if int(pickup.z)==5:
			rare+=1
	check(common==1 and rare==1,"one common and one rare guaranteed food barrel")
	set_meta("ca_start_test_stage",2)
	var scene := load("res://scenes/main.tscn") as PackedScene
	var game = scene.instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game._finish_story()
	game.hammer_unlocked=true
	game.health=3
	game.hurt_grace=0.0
	game._take_damage(game.hero_pos.x+30.0)
	check(game.hammer_unlocked and game.health==2,"unequipped hammer retained, damage counted")
	game.health=3
	game._begin_sandwich(2,false,"sandwich_common")
	check(game.sandwich_pending_index<0 and not game.pickup_collected[2],"full health preserves food")
	game.queue_free()
	await process_frame
	print("CA-F02-CINEMATIC-001: ","FALHA" if failed else "OK")
	quit(1 if failed else 0)
