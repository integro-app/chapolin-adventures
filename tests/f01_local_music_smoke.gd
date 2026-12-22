extends SceneTree
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	set_meta("ca_start_test_stage",1)
	var game = (load("res://scenes/main.tscn") as PackedScene).instantiate()
	root.add_child(game)
	game.set_process(false)
	game.set_physics_process(false)
	game.sound_enabled=false
	game.title_active=false
	game.story_active=false
	game.test_run=true
	var ok: bool = game.stage_data.number==1
	var director = game.audio_director
	director.f01_local_checked=true
	director.streams.erase(director.F01_LOCAL_CUE)
	game.hero_pos.x=100.0
	game._process(0.01)
	ok=ok and director.current_cue=="street"
	game.hero_pos.x=2200.0
	game._process(0.01)
	ok=ok and director.current_cue=="mischief"
	var local_test := AudioStreamWAV.new()
	local_test.format=AudioStreamWAV.FORMAT_16_BITS
	local_test.mix_rate=16000
	var silent := PackedByteArray()
	silent.resize(32000)
	local_test.data=silent
	local_test.loop_mode=AudioStreamWAV.LOOP_FORWARD
	local_test.loop_end=16000
	director.streams[director.F01_LOCAL_CUE]=local_test
	game._process(0.1)
	var deck: int = director.active_deck
	ok=ok and deck>=0 and director.current_cue==director.F01_LOCAL_CUE
	for x in [100.0,2400.0,3400.0,4800.0]:
		game.hero_pos.x=x
		game._process(0.1)
		ok=ok and director.current_cue==director.F01_LOCAL_CUE and director.active_deck==deck
	game.pause_menu_open=true
	game._process(0.1)
	ok=ok and director.paused_mix and director.current_cue==director.F01_LOCAL_CUE
	game.pause_menu_open=false
	game.stage_complete=true
	game._process(0.1)
	ok=ok and director.current_cue=="victory"
	game.stage_complete=false
	game._select_test_phase(6)
	game._process(0.01)
	ok=ok and game.stage_data.number==6 and director.current_cue!=director.F01_LOCAL_CUE
	game.queue_free()
	await process_frame
	print("CA-F01-LOCAL-MUSIC: ","OK" if ok else "FALHA")
	quit(0 if ok else 1)
