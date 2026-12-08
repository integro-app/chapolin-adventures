extends SceneTree
const Index=preload("res://scripts/f02_coin_index.gd")
const Stage=preload("res://scripts/stage_f02.gd")
const Sound=preload("res://scripts/f02_sound_master.gd")
const Mission=preload("res://scripts/f02_mission.gd")
var failed:=false
func check(ok: bool,label: String) -> void:
	if not ok:
		failed=true
		push_error("FINALQA: "+label)
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	var points: Array[Vector2]=Stage.golden_hearts()
	var idx=Index.new()
	idx.rebuild(points)
	var total: int=0
	var queries: int=0
	for x in range(-32,5433,7):
		var expected: Array[int]=[]
		for i in range(points.size()):
			if absf(points[i].x-float(x))<=18.0:
				expected.append(i)
		var actual: Array[int]=idx.within(float(x)-18.0,float(x)+18.0)
		check(actual==expected,"coin query equivalent at "+str(x))
		total+=actual.size()
		queries+=1
	print("F02 COIN CANDIDATES: ",total," / ",queries*points.size()," full-scan candidates over ",queries," queries")
	check(total<queries*8,"bounded nearby candidate workload")
	for mask in range(128):
		var films: Array[bool]=[]
		var levers: Array[bool]=[]
		for i in range(2):
			films.append((mask & (1<<i))!=0)
		for i in range(5):
			levers.append((mask & (1<<(i+2)))!=0)
		check(Mission.exit_ready(films,levers)==(mask==127),"all mission combinations")
	idx.clear()
	check(idx.points.is_empty() and idx.within(0,5400).is_empty(),"clear typed index")
	set_meta("ca_start_test_stage",2)
	var game=load("res://scenes/main.tscn").instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game._finish_story()
	check(game.f02_coin_index.points==points,"real stage index")
	game.film_reels.fill(true)
	game.lever_states.fill(true)
	game.lever_states[3]=false
	check(not game._tutorial_exit_ready(),"incomplete reflector cannot finish")
	game.lever_states[3]=true
	check(game._tutorial_exit_ready(),"all seven objectives permit exit")
	game.move_axis=1.0
	game.jump_requested=true
	game.run_touch_id=3
	game._notification(NOTIFICATION_APPLICATION_PAUSED)
	check(game.pause_menu_open and game.move_axis==0.0 and not game.jump_requested and game.run_touch_id==-1,"Android suspend releases controls and pauses")
	check(game.f02_sound.active_voice==-1,"suspended ambience")
	game.pause_menu_open=false
	game._restart_stage()
	check(not game._tutorial_exit_ready() and game.f02_coin_index.points==points,"restart retains static index")
	game.stage_data.select_stage(1)
	game._configure_stage_geometry()
	check(game.f02_coin_index.points.is_empty() and game.enemy_types.size()==game.enemy_patrols.size() and game.golden_heart_collected.size()==game.golden_hearts.size(),"F01 reconfiguration completes")
	game.stage_data.select_stage(2)
	game._configure_stage_geometry()
	check(game.f02_coin_index.points==points and game.enemy_types.size()==game.enemy_patrols.size(),"F02 reconfiguration completes")
	game.queue_free()
	await process_frame
	print("CA-F02-FINAL-QA-001: ","FALHA" if failed else "OK")
	quit(1 if failed else 0)
