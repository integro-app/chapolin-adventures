extends SceneTree
const Living = preload("res://scripts/f02_living.gd")
const Stage = preload("res://scripts/stage_f02.gd")
const Art = preload("res://scripts/f02_art.gd")
var failed := false
func check(value: bool,label: String) -> void:
	if not value:
		failed=true
		push_error("LIVING: "+label)
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	var spec: Dictionary = Stage.moving_platforms()[0]
	var dwell: float = float(spec["dwell"])
	var travel: float = (float(spec["max_y"])-float(spec["min_y"]))/float(spec["speed"])
	check(Living.machine_event(spec,dwell-0.01,dwell+0.01)=="studio_motor","lift starts once")
	check(Living.machine_event(spec,dwell+0.01,dwell+0.02).is_empty(),"no repeated sound")
	check(Living.machine_event(spec,dwell+travel-0.01,dwell+travel+0.01)=="studio_dock","lift arrives")
	check(Living.crossed_period(4.99,5.01,5,0,0),"wrap event")
	check(not Living.nearby(Vector2(120,600),Vector2(120,300)),"vertical distance culling")
	check(absf(Living.beam_tip(1.0,0))<=36.0,"light movement bound")
	for name in Living.SFX:
		var wav: AudioStreamWAV = Living.sound(String(name))
		check(wav.data.size()>0 and wav.get_length()<0.60 and wav.mix_rate==22050,"original short PCM "+String(name))
	set_meta("ca_start_test_stage",2)
	var packed := load("res://scenes/main.tscn") as PackedScene
	var game = packed.instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game._finish_story()
	check(game.stage_data.number==2 and game.f02_foley_after==0.0,"stage isolated")
	for name in Living.SFX:
		check(game.sfx_players.has(name),"registered "+String(name))
	game.hero_pos=Vector2(440,300)
	game._update_f02_foley(dwell-0.01,dwell+0.01)
	check(game.f02_foley_after>dwell,"nearby motor event cooldown")
	# Trigger a draw with synthetic textures if HD art is absent in CI.
	# This exercises HD drawing calls but does not certify the real PNG appearance.
	var img := Image.create(96,96,false,Image.FORMAT_RGBA8)
	img.fill(Color(0.5,0.4,0.3,1.0))
	var tex := ImageTexture.create_from_image(img)
	for key in Art.CIN_KEYS:
		if not game.f02_art.has(key):
			game.f02_art.textures[key]=tex
	game.f02_art.cinematic_ready=true
	for pos in [Vector2(440,300),Vector2(1900,-56),Vector2(3075,600),Vector2(4900,300)]:
		game.hero_pos=pos
		game.lever_states[1]=true
		game.queue_redraw()
		await process_frame
		await process_frame
	game.queue_free()
	await process_frame
	print("CA-F02-CINEMATIC-002: ","FALHA" if failed else "OK")
	quit(1 if failed else 0)
