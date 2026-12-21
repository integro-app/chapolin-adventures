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
		if slot=="f07_baddy":
			continue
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
	# Inject a silent test tone to verify routing without using the Baddy recording.
	var local_test := AudioStreamWAV.new()
	local_test.format=AudioStreamWAV.FORMAT_16_BITS
	local_test.mix_rate=16000
	var silent := PackedByteArray()
	silent.resize(32000)
	local_test.data=silent
	local_test.loop_mode=AudioStreamWAV.LOOP_FORWARD
	local_test.loop_end=16000
	game.audio_director.streams["f07_baddy"]=local_test
	game.stage_complete=false
	game.lever_states.fill(false)
	game.f07_chase_clock=0.0
	game.hero_pos=Vector2(116,300)
	game._process(0.1)
	var baddy_deck: int=game.audio_director.active_deck
	ok=ok and baddy_deck>=0 and game.audio_director.current_cue=="f07_baddy"
	if baddy_deck>=0:
		ok=ok and game.audio_director.decks[baddy_deck].stream==local_test
		var first_gain: float=game.audio_director.gains[baddy_deck]
		game.hero_pos=Vector2(1180,500)
		game._process(0.1)
		ok=ok and game.audio_director.current_cue=="f07_baddy" and game.audio_director.active_deck==baddy_deck
		ok=ok and game.audio_director.gains[baddy_deck]>first_gain
		game.lever_states[0]=true
		game.f07_has_key=true
		game.lever_states[1]=true
		game._process(0.1)
		ok=ok and game.audio_director.current_cue=="f07_baddy"
		game.lever_states[2]=true
		game._process(0.1)
		game.pause_menu_open=true
		game._process(0.1)
		ok=ok and game.audio_director.current_cue=="f07_baddy" and game.audio_director.paused_mix
		game.pause_menu_open=false
		game.f07_chase_clock=game.F07.CHASE_DURATION
		game._process(0.1)
		game.stage_complete=true
		game._process(0.1)
		ok=ok and game.audio_director.current_cue=="f07_baddy" and game.audio_director.active_deck==baddy_deck
		ok=ok and game.audio_director.decks[baddy_deck].stream==local_test
	game._select_test_phase(6)
	game._process(0.01)
	ok=ok and game.stage_data.number==6 and game.audio_director.current_cue!="f07_baddy"
	game.queue_free()
	await process_frame
	print("CA-F07-AUDIO-001: ","OK" if ok else "FALHA")
	quit(0 if ok else 1)
