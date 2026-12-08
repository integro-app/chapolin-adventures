extends Node
# CA-F02-SOUND-MASTER-001. Original synthetic ambience and foley.
# Two ambience voices, five lazily cached seamless beds, no gameplay dependency.
const RATE := 11025
const BED_SECONDS := 2.0
const BOUNDS := [750.0,1650.0,2600.0,3800.0]
const HYSTERESIS := 56.0
const EFFECTS := ["f02_step_wood","f02_step_metal","f02_step_stone","f02_wood_break","f02_cloth","f02_discovery","f02_clapper","f02_crack"]
var voices: Array[AudioStreamPlayer]=[]
var gains: Array[float]=[0.0,0.0]
var beds: Dictionary={}
var sector_index: int=-1
var active_voice: int=-1

static func sector(x: float,previous: int=-1) -> int:
	var next: int=0
	for edge in BOUNDS:
		if x>=float(edge):
			next+=1
	if previous>=0 and previous<5:
		if next>previous and x<float(BOUNDS[previous])+HYSTERESIS:
			return previous
		if next<previous and x>float(BOUNDS[previous-1])-HYSTERESIS:
			return previous
	return next

static func music_cue(index: int) -> String:
	return "mischief" if index in [2,3] else "street"

static func material(feet: Vector2,grounds: Array[Rect2],decks: Array[Rect2],machines: Array[Rect2],wood: Array[Rect2]) -> String:
	# Check small movable and temporary wooden surfaces before fixed structures.
	for r in wood:
		if feet.x>=r.position.x-2.0 and feet.x<=r.end.x+2.0 and absf(feet.y-r.position.y)<=3.0:
			return "f02_step_wood"
	for r in machines:
		if feet.x>=r.position.x-2.0 and feet.x<=r.end.x+2.0 and absf(feet.y-r.position.y)<=3.0:
			return "f02_step_metal"
	for r in decks:
		if feet.x>=r.position.x-2.0 and feet.x<=r.end.x+2.0 and absf(feet.y-r.position.y)<=3.0:
			return "f02_step_metal" if feet.y<235.0 or sector(feet.x)==2 else "f02_step_wood"
	for r in grounds:
		if feet.x>=r.position.x-2.0 and feet.x<=r.end.x+2.0 and absf(feet.y-r.position.y)<=3.0:
			return "f02_step_stone" if feet.y>300.0 else ("f02_step_metal" if sector(feet.x)==3 else "f02_step_wood")
	return "f02_step_wood"

static func wav_from_pcm(pcm: PackedByteArray,looping: bool) -> AudioStreamWAV:
	var wav:=AudioStreamWAV.new()
	wav.format=AudioStreamWAV.FORMAT_16_BITS
	wav.mix_rate=RATE
	wav.stereo=false
	wav.data=pcm
	if looping:
		wav.loop_mode=AudioStreamWAV.LOOP_FORWARD
		wav.loop_begin=0
		wav.loop_end=pcm.size() >> 1 # Two bytes per mono PCM16 sample.
	return wav

static func bed(index: int) -> AudioStreamWAV:
	# Integer cycles over exactly two seconds: periodic at loop boundary.
	# Soft electrical room tone, projection flutter, sound-room hum,
	# mechanical vibration, theater ventilation. No copyrighted music.
	var n: int=roundi(BED_SECONDS*RATE)
	var pcm:=PackedByteArray()
	pcm.resize(n*2)
	var safe_index: int=clampi(index,0,4)
	var fundamental: float=[47.0,68.0,60.0,36.0,54.0][safe_index]
	var modulation: float=[2.0,12.0,4.0,6.0,3.0][safe_index]
	for i in range(n):
		var t: float=float(i)/float(RATE)
		var flutter: float=0.68+0.32*sin(TAU*t*modulation)
		var sample: float=sin(TAU*t*fundamental)*0.20+sin(TAU*t*(fundamental*2.0+3.0))*0.075
		sample+=sin(TAU*t*(fundamental*5.0+7.0))*0.035*flutter
		pcm.encode_s16(i*2,roundi(sample*10000.0))
	return wav_from_pcm(pcm,true)

static func effect(effect_name: String) -> AudioStreamWAV:
	var duration: float=0.13
	var hz: float=135.0
	var noise_mix: float=0.45
	match effect_name:
		"f02_step_metal":
			hz=420.0
			noise_mix=0.25
		"f02_step_stone":
			hz=95.0
			noise_mix=0.66
		"f02_wood_break":
			duration=0.32
			hz=92.0
			noise_mix=0.76
		"f02_cloth":
			duration=0.25
			hz=75.0
			noise_mix=0.90
		"f02_discovery":
			duration=0.48
			hz=440.0
			noise_mix=0.0
		"f02_clapper":
			duration=0.16
			hz=210.0
			noise_mix=0.65
		"f02_crack":
			duration=0.21
			hz=180.0
			noise_mix=0.84
	var n: int=roundi(duration*RATE)
	var pcm:=PackedByteArray()
	pcm.resize(n*2)
	var noise_state: int=39
	var phase: float=0.0
	for i in range(n):
		var t: float=float(i)/float(RATE)
		var u: float=t/duration
		noise_state=(noise_state*16807)%2147483647
		var noise: float=float(noise_state)/2147483647.0*2.0-1.0
		var freq: float=hz*(1.0-u*0.45)
		if effect_name=="f02_discovery":
			freq=hz*(1.0+0.25*float(mini(2,floori(u*3.0))))
		phase+=TAU*freq/float(RATE)
		var wave: float=(sin(phase)*0.72+sin(phase*2.03)*0.28)*(1.0-noise_mix)+noise*noise_mix
		var envelope: float=minf(1.0,t/0.006)*minf(1.0,(duration-t)/0.035)*exp(-u*2.8)
		pcm.encode_s16(i*2,roundi(clampf(wave*envelope,-1.0,1.0)*15000.0))
	return wav_from_pcm(pcm,false)

func ensure_voices() -> void:
	if not voices.is_empty():
		return
	for i in range(2):
		var player:=AudioStreamPlayer.new()
		player.volume_db=-80.0
		add_child(player)
		voices.append(player)

func select(index: int) -> void:
	if index==sector_index and active_voice>=0:
		return
	ensure_voices()
	if not beds.has(index):
		beds[index]=bed(index)
	var next: int=0 if active_voice!=0 else 1
	voices[next].stop()
	voices[next].stream=beds[index]
	voices[next].volume_db=-80.0
	gains[next]=0.0
	voices[next].play()
	active_voice=next
	sector_index=index

func mix(delta: float,x: float,enabled: bool,volume: float) -> void:
	if not enabled or volume<=0.0:
		for player in voices:
			player.stop()
			player.volume_db=-80.0
		gains.fill(0.0)
		active_voice=-1
		sector_index=-1
		return
	select(sector(x,sector_index))
	for i in range(voices.size()):
		gains[i]=move_toward(gains[i],1.0 if i==active_voice else 0.0,maxf(0.0,delta)/0.8)
		var gain: float=gains[i]*clampf(volume,0.0,1.0)*0.5
		voices[i].volume_db=-80.0 if gain<=0.0001 else linear_to_db(gain)
		if i!=active_voice and gains[i]<=0.0:
			voices[i].stop()
