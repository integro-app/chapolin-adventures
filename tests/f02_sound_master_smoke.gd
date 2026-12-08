extends SceneTree
const Sound=preload("res://scripts/f02_sound_master.gd")
const Stage=preload("res://scripts/stage_f02.gd")
var failed:=false
func check(ok: bool,label: String) -> void:
	if not ok:
		failed=true
		push_error("SOUNDMASTER: "+label)
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	check(Sound.sector(760,0)==0 and Sound.sector(810,0)==1 and Sound.sector(730,1)==1,"boundary hysteresis")
	var empty: Array[Rect2]=[]
	var wood: Array[Rect2]=[Rect2(30,100,48,56)]
	var machine: Array[Rect2]=[Rect2(200,150,80,14)]
	check(Sound.material(Vector2(50,100),empty,empty,empty,wood)=="f02_step_wood","barrel step")
	check(Sound.material(Vector2(240,150),empty,empty,machine,empty)=="f02_step_metal","machine step")
	check(Sound.material(Vector2(1450,540),Stage.ground(),Stage.platforms(),empty,empty)=="f02_step_stone","basement step")
	var old: PackedByteArray=[]
	for i in range(5):
		var track: AudioStreamWAV=Sound.bed(i)
		check(track.loop_mode==AudioStreamWAV.LOOP_FORWARD and absf(track.get_length()-2.0)<0.02,"loop duration")
		check(track.loop_end*2==track.data.size(),"PCM16 loop ends at sample count")
		check(track.data!=old,"distinct ambience")
		check(abs(track.data.decode_s16(0)-track.data.decode_s16(track.data.size()-2))<1000,"small loop seam")
		old=track.data
	for name in Sound.EFFECTS:
		var fx: AudioStreamWAV=Sound.effect(name)
		check(fx.data==Sound.effect(name).data,"deterministic effect "+name)
		check(fx.get_length()>0.0 and fx.get_length()<0.6 and fx.loop_mode==AudioStreamWAV.LOOP_DISABLED,"short original effect "+name)
	var mixer=Sound.new()
	root.add_child(mixer)
	mixer.mix(0.8,100,true,0.45)
	check(mixer.voices.size()==2 and mixer.beds.size()==1 and mixer.gains[mixer.active_voice]==1.0,"lazy two voice mix")
	mixer.mix(0.4,1000,true,0.45)
	check(is_equal_approx(mixer.gains[0],0.5) and is_equal_approx(mixer.gains[1],0.5),"crossfade")
	mixer.mix(0.8,1000,false,0.45)
	check(mixer.active_voice==-1 and not mixer.voices[0].playing and not mixer.voices[1].playing,"mute stops ambience")
	mixer.queue_free()
	set_meta("ca_start_test_stage",2)
	var game=load("res://scenes/main.tscn").instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game._finish_story()
	for name in Sound.EFFECTS:
		check(game.sfx_players.has(name),"registered "+name)
	game.hero_pos=Vector2(1900,300)
	game._process(0.8)
	check(game.f02_sound.sector_index==2,"real stage mixer")
	game.pause_menu_open=true
	game._process(0.1)
	check(game.f02_sound.active_voice==-1,"pause ambience")
	game.queue_free()
	await process_frame
	print("CA-F02-SOUND-MASTER-001: ","FALHA" if failed else "OK")
	quit(1 if failed else 0)
