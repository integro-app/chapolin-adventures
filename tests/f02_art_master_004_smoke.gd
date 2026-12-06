extends SceneTree
const Live=preload("res://scripts/f02_live_art.gd")
const Stage=preload("res://scripts/stage_f02.gd")
const Motion=preload("res://scripts/f02_motion.gd")
var failed:=false
func check(ok: bool,label: String) -> void:
	if not ok:
		failed=true
		push_error("ARTMASTER004: "+label)
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	var flags: Array[bool]=[false,false,true,false,true]
	check(Live.powered(flags,2) and not Live.powered(flags,3) and not Live.powered(flags,9),"real reflector flags")
	var varied:=false
	for i in range(60):
		var level: int=Live.meter_level(float(i)*0.1,1,true)
		check(level>=1 and level<=6 and Live.meter_level(float(i),1,false)==0,"bounded meter")
		if level!=Live.meter_level(0.0,1,true):
			varied=true
	check(varied,"meter animated")
	for spec in Stage.moving_platforms():
		var dwell: float=float(spec["dwell"])
		var a: Rect2=Motion.rect_at(spec,dwell*0.5)
		var b: Rect2=Motion.rect_at(spec,dwell*0.75)
		var c: Rect2=Motion.rect_at(spec,dwell+0.5)
		check(Live.machine_travel(a,spec)==Live.machine_travel(b,spec) and not Live.machine_moving(b,spec,dwell*0.75),"stationary at dock")
		check(Live.machine_travel(c,spec)!=Live.machine_travel(b,spec) and Live.machine_moving(c,spec,dwell+0.5),"gear follows real motion")
	check(Live.MAX_MOTES==5 and Live.METERS.size()==3,"fixed visual budget")
	set_meta("ca_start_test_stage",2)
	var game=load("res://scenes/main.tscn").instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game._finish_story()
	for on in [false,true]:
		game.lever_states.fill(on)
		for pos in [Vector2(440,300),Vector2(1900,-56),Vector2(2190,300),Vector2(3075,600),Vector2(4900,300)]:
			game.hero_pos=pos
			game.queue_redraw()
			await process_frame
			await process_frame
	game.queue_free()
	await process_frame
	print("CA-F02-ART-MASTER-004: ","FALHA" if failed else "OK")
	quit(1 if failed else 0)
