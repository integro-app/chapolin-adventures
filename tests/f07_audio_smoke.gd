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
	ok=ok and game.audio_director.current_cue=="f07_suspense"
	game.hero_pos=Vector2(1180,500)
	game._process(0.01)
	ok=ok and game.audio_director.current_cue=="f07_suspense"
	game.lever_states[0]=true
	game.lever_states[1]=true
	game.hero_pos=Vector2(2525,300)
	game._process(0.01)
	ok=ok and game.audio_director.current_cue=="f07_resgate"
	game.lever_states[2]=true
	game._process(0.01)
	ok=ok and game.audio_director.current_cue=="f07_perseguicao"
	game.pause_menu_open=true
	game._process(0.01)
	ok=ok and game.audio_director.current_cue=="f07_perseguicao" and game.audio_director.paused_mix
	game.pause_menu_open=false
	game.f07_chase_clock=game.F07.CHASE_DURATION
	game._process(0.01)
	ok=ok and game.audio_director.current_cue=="f07_fuga"
	var escape_deck: int=game.audio_director.active_deck
	game.stage_complete=true
	game._process(0.01)
	ok=ok and game.audio_director.current_cue=="f07_fuga" and game.audio_director.active_deck==escape_deck
	for slot in game.AudioDirector.F07_TRACKS:
		var wav: AudioStreamWAV=game.audio_director.streams.get(slot) as AudioStreamWAV
		var loop_mode := AudioStreamWAV.LOOP_DISABLED if slot=="f07_fuga" else AudioStreamWAV.LOOP_FORWARD
		ok=ok and wav!=null and not wav.stereo and wav.mix_rate==16000 and wav.loop_mode==loop_mode
	# Exercise graceful fallback without touching the imported files.
	for slot in game.AudioDirector.F07_TRACKS:
		game.audio_director.streams.erase(slot)
	game.stage_complete=false
	game.f07_chase_clock=0.0
	game._process(0.01)
	ok=ok and game.audio_director.current_cue=="mischief"
	game.f07_chase_clock=game.F07.CHASE_DURATION
	game._process(0.01)
	ok=ok and game.audio_director.current_cue==""
	game.lever_states[2]=false
	game._process(0.01)
	ok=ok and game.audio_director.current_cue=="street"
	game.lever_states[1]=false
	game.hero_pos=Vector2(1180,500)
	game._process(0.01)
	ok=ok and game.audio_director.current_cue==""
	game.queue_free()
	await process_frame
	print("CA-F07-AUDIO-001: ","OK" if ok else "FALHA")
	quit(0 if ok else 1)
