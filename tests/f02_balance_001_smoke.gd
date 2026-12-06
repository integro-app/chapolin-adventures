extends SceneTree
const Stage=preload("res://scripts/stage_f02.gd")
const Hazard=preload("res://scripts/f02_hazards.gd")
const Items=preload("res://scripts/f02_items.gd")
const Polish=preload("res://scripts/f02_polish.gd")
const Combat=preload("res://scripts/combat_profiles.gd")
var failed:=false
func check(ok: bool,label: String) -> void:
	if not ok:
		failed=true
		push_error("BALANCE001: "+label)
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	var spec: Vector4=Stage.falling_props()[0]
	var point:=Vector2(spec.x,spec.y)
	var far:=point+Vector2(400,0)
	check(Hazard.advance_local(spec,-1.0,far,1.0)<0.0,"distant trap dormant")
	var age: float=Hazard.advance_local(spec,-1.0,point,1.0)
	check(age==0.0 and not Hazard.active(spec,Hazard.local_clock(spec,age)),"fresh approach starts warning")
	age=Hazard.advance_local(spec,age,point,0.5)
	check(not Hazard.active(spec,Hazard.local_clock(spec,age)),"full warning before impact")
	age=Hazard.advance_local(spec,age,point,0.8)
	var c: Vector2=Hazard.position(spec,Hazard.local_clock(spec,age))
	var box:=Rect2(c-Vector2(10,10),Vector2(20,20))
	check(Hazard.hits_lane(spec,age,box,point.y),"active hazard can hit")
	check(not Hazard.hits_lane(spec,age,box,point.y+50.0),"lower floor protected")
	check(Hazard.advance_local(spec,age,far,0.1)<0.0,"leave resets warning")
	check(Hazard.advance_local(spec,age,point+Vector2(260,0),0.1)>age,"hysteresis avoids edge flicker")
	var first: Dictionary=Polish.profile(Combat.enemy("capanga_leve"),"capanga_leve",0)
	check(first["attack_windup"]>=0.6 and first["post_attack_recovery"]>=0.6,"intro counter window")
	var barrel: Rect2=Items.bounds(2)
	check(barrel.get_center().x==Stage.combat_pickups()[2].x and barrel.get_center().x-Stage.falling_props()[2].x>=55.0,"food removed from overhead hazard")
	set_meta("ca_start_test_stage",2)
	var game=load("res://scenes/main.tscn").instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game._finish_story()
	game.hero_pos=point
	game._tick_f02_falls(0.1)
	check(game.f02_fall_age[0]==0.0,"actual trap activation")
	game._tick_f02_falls(0.5)
	check(not Hazard.active(spec,Hazard.local_clock(spec,game.f02_fall_age[0])),"actual warning")
	game._hit_f02_stunts(Rect2(954,254,32,34))
	game._tick_f02_falls(0.1)
	check(game.f02_fall_age[0]<0.0,"clapper disables local trap")
	game._respawn()
	check(game.f02_fall_age.count(-1.0)==Stage.falling_props().size() and game.f02_stunts_done[0],"respawn resets timers not discovery")
	game.queue_free()
	await process_frame
	print("CA-F02-GAMEPLAY-BALANCE-001: ","FALHA" if failed else "OK")
	quit(1 if failed else 0)
