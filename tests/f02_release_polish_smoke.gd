extends SceneTree
const Mission=preload("res://scripts/f02_mission.gd")
const Stage=preload("res://scripts/stage_f02.gd")
const Feedback=preload("res://scripts/game_feedback.gd")
var failed:=false
func check(ok: bool,label: String) -> void:
	if not ok:
		failed=true
		push_error("RELEASEPOLISH: "+label)
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	var films: Array[bool]=[false,false]
	var levers: Array[bool]=[false,false,false,false,false]
	check(Mission.completed(films,levers)==0 and Mission.target(films,levers,Vector2.ZERO)==Vector2(1290,110),"initial objective")
	films[0]=true
	check(Mission.next_label(films,levers)=="LUZES 0/3" and Mission.target(films,levers,Vector2(1900,-56))==Vector2(1900,-56),"nearest incomplete reflector")
	levers[2]=true
	check(Mission.target(films,levers,Vector2(1900,-56))!=Vector2(1900,-56),"skip completed reflector")
	levers[3]=true
	levers[4]=true
	check(Mission.completed(films,levers)==4 and Mission.target(films,levers,Vector2.ZERO)==Vector2(2460,300),"projector")
	levers[1]=true
	check(Mission.target(films,levers,Vector2.ZERO)==Vector2(3075,600),"basement")
	levers[0]=true
	check(Mission.target(films,levers,Vector2.ZERO)==Vector2(5000,40),"final reel")
	films[1]=true
	check(Mission.completed(films,levers)==Mission.TOTAL and Mission.next_label(films,levers)=="VÁ À SAÍDA","all mission requirements")
	var fx=Feedback.new()
	for i in range(20):
		fx.scenery_fragments(Vector2.ZERO,i%2==0)
	check(fx.sparks.size()<=Feedback.PARTICLE_LIMIT,"bounded debris")
	fx.tick(0.6)
	check(fx.sparks.is_empty(),"debris expires")
	set_meta("ca_start_test_stage",2)
	var game=load("res://scenes/main.tscn").instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game._finish_story()
	game.hero_pos=Vector2(900,300)
	game._update_stage_act()
	check(game.act_banner_timer>0.0,"new act appears")
	game.hero_pos=Vector2(120,300)
	game._update_stage_act()
	game.act_banner_timer=0.0
	game.hero_pos=Vector2(900,300)
	game._update_stage_act()
	check(game.act_banner_timer==0.0,"no repeated banner")
	game.film_reels.assign(films)
	game.lever_states.assign(levers)
	check(game._f02_next_objective()=="VÁ À SAÍDA","real HUD state")
	game.queue_redraw()
	await process_frame
	game.queue_free()
	await process_frame
	print("CA-F02-RELEASE-POLISH-001: ","FALHA" if failed else "OK")
	quit(1 if failed else 0)
