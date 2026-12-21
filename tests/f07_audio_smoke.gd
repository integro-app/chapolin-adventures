extends SceneTree

func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	set_meta("ca_start_test_stage",7)
	var game = (load("res://scenes/main.tscn") as PackedScene).instantiate()
	root.add_child(game)
	game.set_process(false)
	game.set_physics_process(false)
	game.sound_enabled=false
	var ok: bool=game.stage_data.number==7
	game._process(0.01)
	ok=ok and game.audio_director.current_cue=="street"
	game.hero_pos=Vector2(1180,500)
	game._process(0.01)
	ok=ok and game.audio_director.current_cue==""
	game.lever_states[0]=true
	game.lever_states[1]=true
	game.hero_pos=Vector2(2525,300)
	game._process(0.01)
	ok=ok and game.audio_director.current_cue=="street"
	game.lever_states[2]=true
	game._process(0.01)
	ok=ok and game.audio_director.current_cue=="mischief"
	game.pause_menu_open=true
	game._process(0.01)
	ok=ok and game.audio_director.current_cue=="mischief" and game.audio_director.paused_mix
	game.pause_menu_open=false
	game.f07_chase_clock=game.F07.CHASE_DURATION
	game._process(0.01)
	ok=ok and game.audio_director.current_cue==""
	game.stage_complete=true
	game._process(0.01)
	ok=ok and game.audio_director.current_cue=="victory"
	for slot in game.AudioDirector.F07_TRACKS:
		game.audio_director.streams[slot]=AudioStreamWAV.new()
	game.stage_complete=false
	game.f07_chase_clock=0.0
	game._process(0.01)
	ok=ok and game.audio_director.current_cue=="f07_perseguicao"
	game.lever_states[2]=false
	game._process(0.01)
	ok=ok and game.audio_director.current_cue=="f07_resgate"
	game.lever_states[1]=false
	game.hero_pos=Vector2(1180,500)
	game._process(0.01)
	ok=ok and game.audio_director.current_cue=="f07_suspense"
	game.queue_free()
	await process_frame
	print("CA-F07-AUDIO-001: ","OK" if ok else "FALHA")
	quit(0 if ok else 1)
