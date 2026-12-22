extends Node
# CA-F01-AUDIO-001. Music/ambience are separate from the gameplay sound players.
# Optional authorized masters can replace the WAVs via these paths.
const ROOT := "res://assets/audio/ca_f01_audio_001/"
const F07_ROOT := "res://assets/audio/ca_f07_audio_001/"
const F07_TRACKS := {"f07_baddy":"baddy_autorizada.wav","f07_suspense":"suspense_noite.wav","f07_resgate":"resgate_noite.wav","f07_perseguicao":"perseguicao_noite.wav","f07_fuga":"fuga_noite.wav"}
const PREFS := "user://ca_audio.cfg"
const TRACKS := {"menu":"menu.wav","street":"street.wav","mischief":"mischief.wav","victory":"victory.wav"}
const LEVEL_KEYS := ["music","ambience","sfx"]
var levels := {"music":0.62,"ambience":0.45,"sfx":0.85}
var streams: Dictionary = {}
var decks: Array[AudioStreamPlayer] = []
var gains: Array[float] = [0.0,0.0]
var active_deck := -1
var current_cue := ""
var ambience: AudioStreamPlayer
var master_enabled := true
var paused_mix := false

func _ready() -> void:
	var cfg := ConfigFile.new()
	if cfg.load(PREFS) == OK:
		for key in LEVEL_KEYS:
			levels[key] = clampf(float(cfg.get_value("volume",key,levels[key])),0.0,1.0)
	for key in TRACKS:
		streams[key] = read_stream(ROOT + String(TRACKS[key]),key != "victory")
	for i in range(2):
		var deck := AudioStreamPlayer.new()
		deck.volume_db = -80.0
		add_child(deck)
		decks.append(deck)
	ambience = AudioStreamPlayer.new()
	ambience.stream = read_stream(ROOT+"ambience.wav",true)
	ambience.volume_db = -80.0
	add_child(ambience)

static func read_stream(path: String, looping: bool) -> AudioStream:
	if not ResourceLoader.exists(path):
		return null
	var source := load(path) as AudioStream
	if source is AudioStreamWAV:
		var wav := source.duplicate() as AudioStreamWAV
		wav.loop_mode = AudioStreamWAV.LOOP_FORWARD if looping else AudioStreamWAV.LOOP_DISABLED
		wav.loop_begin = 0
		# Authored cues are mono 16-bit PCM, imported uncompressed.
		if looping:
			wav.loop_end = maxi(1,roundi(wav.get_length()*wav.mix_rate))
		return wav
	return source

static func db(gain: float) -> float:
	return -80.0 if gain <= 0.0001 else maxf(-80.0,linear_to_db(gain))

func set_level(key: String, value: float) -> void:
	if not levels.has(key):
		return
	levels[key] = clampf(value,0.0,1.0)
	var cfg := ConfigFile.new()
	for k in LEVEL_KEYS:
		cfg.set_value("volume",k,levels[k])
	cfg.save(PREFS)

# Only load optional production masters when F07 actually requests a cue.
var f07_checked: Dictionary = {}

func f07_preferred(key: String, fallback: String) -> String:
	if not F07_TRACKS.has(key):
		return fallback
	if not f07_checked.has(key):
		f07_checked[key]=true
		var path := F07_ROOT+String(F07_TRACKS[key])
		var looping := key!="f07_fuga"
		var stream := read_stream(path,looping)
		# Termux may copy an original WAV before the Godot editor imported it.
		if stream==null and FileAccess.file_exists(path):
			var wav := AudioStreamWAV.load_from_file(path)
			if wav!=null:
				wav.loop_mode=AudioStreamWAV.LOOP_FORWARD if looping else AudioStreamWAV.LOOP_DISABLED
				wav.loop_begin=0
				wav.loop_end=maxi(1,roundi(wav.get_length()*wav.mix_rate))
				stream=wav
		if stream!=null:
			streams[key]=stream
	return key if streams.get(key) is AudioStream else fallback

# Optional local tutorial master. Keep the audio itself out of public releases.
const F01_LOCAL_CUE := "f01_tutorial_local"
const F01_LOCAL_TRACK := "res://assets/audio/music_library/private/tutorial/busybodies-ca16-fm.ogg"
var f01_local_checked := false

func f01_preferred(fallback: String) -> String:
	if not f01_local_checked:
		f01_local_checked = true
		var stream := read_stream(F01_LOCAL_TRACK, true)
		if stream == null and FileAccess.file_exists(F01_LOCAL_TRACK):
			stream = AudioStreamOggVorbis.load_from_file(F01_LOCAL_TRACK)
		if stream is AudioStreamOggVorbis:
			(stream as AudioStreamOggVorbis).loop = true
			streams[F01_LOCAL_CUE] = stream
	return F01_LOCAL_CUE if streams.get(F01_LOCAL_CUE) is AudioStream else fallback

func cue(cue_name: String) -> void:
	if cue_name == current_cue or decks.size() != 2:
		return
	current_cue = cue_name
	var stream: AudioStream = streams.get(cue_name) as AudioStream
	if stream == null:
		active_deck = -1
		return
	var next: int = 0 if active_deck != 0 else 1
	var deck: AudioStreamPlayer = decks[next]
	deck.stop()
	deck.stream = stream
	gains[next] = 0.0
	deck.volume_db = -80.0
	active_deck = next
	deck.play()

func mix(delta: float, desired: String, in_stage: bool, paused: bool, enabled: bool) -> void:
	if decks.size() != 2 or ambience == null:
		return
	master_enabled = enabled
	paused_mix = paused
	cue(desired)
	for i in range(decks.size()):
		var target: float = 1.0 if i == active_deck else 0.0
		gains[i] = move_toward(gains[i],target,delta/0.85)
		var gain: float = gains[i]*float(levels["music"])*0.72
		decks[i].volume_db = db(gain*(0.32 if paused else 1.0) if enabled else 0.0)
		if i != active_deck and gains[i] <= 0.0 and decks[i].playing:
			decks[i].stop()
	var ambient_gain: float = float(levels["ambience"])*0.65 if enabled and in_stage and not paused else 0.0
	if ambience.stream != null:
		if ambient_gain > 0.0 and not ambience.playing:
			ambience.play()
		ambience.volume_db = db(ambient_gain)
		if ambient_gain <= 0.0 and ambience.playing:
			ambience.stop()
