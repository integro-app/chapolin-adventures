extends RefCounted

# Catalogo unico de animacoes. Uma acao = um atlas/arquivo proprio.
# Nao reutilizar outra animacao para mascarar asset ausente.

# Especial da Marreta: as tres folhas tem o mesmo eixo corporal.
const THROW_FRAMES := 6
const THROW_FRAME_SECONDS := 0.10
const THROW_SECONDS := THROW_FRAMES * THROW_FRAME_SECONDS
const THROW_CELL := Vector2(160.0, 144.0)
const THROW_ANCHOR := Vector2(72.0, 136.0)
const THROW_SPEED_X := 290.0
const THROW_SPEED_Y := -285.0
const THROW_DRAG := 350.0
const CRAWL_FRAMES := 8
const CRAWL_CYCLE_DISTANCE := 48.0
const CRAWL_CELL := Vector2(128.0, 112.0)
const CRAWL_ANCHOR := Vector2(64.0, 108.0)
const CRAWL_HEIGHT := 64.0
const GET_UP_FRAMES := 7
const GET_UP_FRAME_SECONDS := 0.10
const GET_UP_SECONDS := GET_UP_FRAMES * GET_UP_FRAME_SECONDS
const GET_UP_CELL := Vector2(160.0, 144.0)
const GET_UP_ANCHOR := Vector2(80.0, 136.0)
const DEFEAT_FRAMES := 8
const DEFEAT_FRAME_SECONDS := 0.12
const DEFEAT_SECONDS := DEFEAT_FRAMES * DEFEAT_FRAME_SECONDS
const DEFEAT_IMPACT_AT := 4.0 * DEFEAT_FRAME_SECONDS
const DEFEAT_CELL := Vector2(160.0, 144.0)
const DEFEAT_ANCHOR := Vector2(80.0, 136.0)
const HURT_FRAMES := 4
const HURT_FRAME_SECONDS := 0.09
const HURT_SECONDS := HURT_FRAMES * HURT_FRAME_SECONDS
const HURT_CELL := Vector2(128.0, 112.0)
const HURT_ANCHOR := Vector2(56.0, 108.0)
const SANDWICH_FRAMES := 8
const SANDWICH_FRAME_SECONDS := 0.08
const SANDWICH_SECONDS := SANDWICH_FRAMES * SANDWICH_FRAME_SECONDS
const SANDWICH_BITE_AT := 4.0 * SANDWICH_FRAME_SECONDS
const SANDWICH_CELL := Vector2(128.0, 112.0)
const SANDWICH_ANCHOR := Vector2(48.0, 108.0)
const NANO_DRINK_FRAMES := 8
const NANO_DRINK_FRAME_SECONDS := 0.09
const NANO_DRINK_SECONDS := NANO_DRINK_FRAMES * NANO_DRINK_FRAME_SECONDS
const NANO_DRINK_CELL := Vector2(128.0, 112.0)
const NANO_DRINK_ANCHOR := Vector2(48.0, 108.0)
const NANO_RESIZE_SECONDS := 0.32
const NANO_GROW_FRAMES := 8
const NANO_GROW_CELL := Vector2(128.0, 112.0)
const NANO_GROW_ANCHOR := Vector2(48.0, 108.0)
const NANO_SHRINK_FRAMES := 8
const NANO_SHRINK_CELL := Vector2(128.0, 112.0)
const NANO_SHRINK_ANCHOR := Vector2(48.0, 108.0)
const NANO_CAMERA_MAX_ZOOM := 2.5
const HORN_FRAMES := 8
const HORN_FRAME_SECONDS := 0.07
const HORN_SECONDS := HORN_FRAMES * HORN_FRAME_SECONDS
const HORN_PRESS_AT := 5.0 * HORN_FRAME_SECONDS
const HORN_CELL := Vector2(112.0, 112.0)
const HORN_ANCHOR := Vector2(44.0, 108.0)
const HORN_BELL_OFFSET := Vector2(36.0, -66.0)
const HAMMER_SPECIAL_CELL := Vector2(144.0, 192.0)
const HAMMER_SPECIAL_ANCHOR := Vector2(48.0, 164.0)
const HAMMER_SPECIAL_FRAME_SECONDS := 0.08
const HAMMER_CALL_SECONDS := 0.96
const HAMMER_ATTACK_SECONDS := 0.64
const HAMMER_RELEASE_SECONDS := 0.96
const HAMMER_SPECIAL_SECONDS := HAMMER_CALL_SECONDS + HAMMER_ATTACK_SECONDS + HAMMER_RELEASE_SECONDS
const HAMMER_WHISTLE_AT := 0.28
const HAMMER_IMPACT_AT := HAMMER_CALL_SECONDS + 5.0 * HAMMER_SPECIAL_FRAME_SECONDS
const HAMMER_FALL_START := 0.40
const HAMMER_FALL_END := 0.64
const HAMMER_THROW_START := HAMMER_CALL_SECONDS + HAMMER_ATTACK_SECONDS + 0.24
const HAMMER_THROW_END := HAMMER_CALL_SECONDS + HAMMER_ATTACK_SECONDS + 0.64

const COMBO_FRAME_SECONDS := 0.05
const COMBO_ATLAS_CELL := Vector2(112.0, 104.0)
const COMBO_FOOT_ANCHOR_X := 38.0
const LEDGE_CLIMB_FRAMES := 8
const LEDGE_CLIMB_SECONDS := 0.56
const LEDGE_CLIMB_CELL := Vector2(112.0, 220.0)
const LEDGE_CLIMB_ANCHOR := Vector2(48.0, 112.0)
const LEDGE_CLIMB_LANDING_X := 28.0
# Apoio fixo; o corpo sobe antes de transferir o peso para o patamar.
const LEDGE_CLIMB_OFFSETS := [Vector2(-14, 86), Vector2(-14, 82), Vector2(-11, 79), Vector2(-6, 65), Vector2(9, 39), Vector2(20, 14), Vector2(24, 1), Vector2(28, 0)]
const LEDGE_HANG_CELL := Vector2(64.0, 96.0)
const LEDGE_HANG_ANCHOR := Vector2(42.0, 8.0)
const LEDGE_HANG_DEPTH := 86.0
const LEDGE_GRAB_SECONDS := 0.18
const LEDGE_SWAY_SECONDS := 0.20
const LADDER_RUNG_SPACING := 12.0
const LADDER_CYCLE_DISTANCE := LADDER_RUNG_SPACING * 2.0
const LADDER_CLIMB_SPEED := 48.0
const LADDER_FRAME_COUNT := 4
const LADDER_ENTER_FRAMES := 7
const LADDER_ENTER_FRAME_SECONDS := 0.07
const LADDER_ENTER_CELL := Vector2(80.0, 156.0)
const LADDER_ENTER_ANCHOR := Vector2(40.0, 104.0)
const LADDER_ENTER_DEPTHS := [0.0, 0.0, 0.0, 25.0, 26.0, 39.0, 46.0]
const LADDER_EXIT_FRAMES := 7
const LADDER_EXIT_SECONDS := 0.49
const LADDER_EXIT_CELL := Vector2(104.0, 172.0)
const LADDER_EXIT_ANCHOR := Vector2(38.0, 104.0)
const LADDER_EXIT_STEP_X := 16.0
const LADDER_EXIT_DEPTHS := [62.0, 42.0, 40.0, 38.0, 0.0, 0.0, 0.0]

# CA16 lever pull. Contact is the first frame of the handle's final position.
const LEVER_PULL_FRAMES := 6
const LEVER_PULL_FRAME_SECONDS := 0.10
const LEVER_PULL_SECONDS := LEVER_PULL_FRAMES * LEVER_PULL_FRAME_SECONDS
const LEVER_CONTACT_AT := 3.0 * LEVER_PULL_FRAME_SECONDS

static func lever_pull_frame(remaining: float) -> int:
	return clampi(floori((LEVER_PULL_SECONDS-remaining)/LEVER_PULL_FRAME_SECONDS+0.00001),0,LEVER_PULL_FRAMES-1)

static func lever_contact_crossed(before: float, after: float) -> bool:
	var threshold := LEVER_PULL_SECONDS-LEVER_CONTACT_AT
	return before>threshold and after<=threshold

# CA16 valve: eight poses, contact while the grip completes the turn.
const VALVE_TURN_SECONDS := 0.80
const VALVE_FRAME_SECONDS := 0.10
const VALVE_CONTACT_AT := 0.50

static func valve_turn_frame(remaining:float)->int:
	return clampi(floori((VALVE_TURN_SECONDS-remaining)/VALVE_FRAME_SECONDS+0.00001),0,7)

static func valve_contact_crossed(before:float,after:float)->bool:
	var threshold:=VALVE_TURN_SECONDS-VALVE_CONTACT_AT
	return before>threshold and after<=threshold

static func valve_turn_angle(remaining:float)->float:
	var elapsed:=VALVE_TURN_SECONDS-remaining
	return PI*0.5*clampf((elapsed-0.20)/0.30,0.0,1.0)

# CA16 panel-button press: same atlas, two calibrated reaches.
const BUTTON_PRESS_SECONDS:=0.60
const BUTTON_FRAME_SECONDS:=0.10
const BUTTON_CONTACT_AT:=0.30
const BUTTON_SHORT_SECONDS:=0.50
const BUTTON_SHORT_CONTACT_AT:=0.20
const BUTTON_SHORT_FRAMES:=[0,1,2,4,5]

static func button_short_reach(distance:float)->bool:
	return distance<38.0

static func button_press_duration(short_reach:bool=false)->float:
	return BUTTON_SHORT_SECONDS if short_reach else BUTTON_PRESS_SECONDS

static func button_press_frame(remaining:float,short_reach:bool=false)->int:
	var duration:=button_press_duration(short_reach)
	var frame:=floori((duration-remaining)/BUTTON_FRAME_SECONDS+0.00001)
	if short_reach:
		return BUTTON_SHORT_FRAMES[clampi(frame,0,BUTTON_SHORT_FRAMES.size()-1)]
	return clampi(frame,0,5)

static func button_contact_crossed(before:float,after:float,short_reach:bool=false)->bool:
	var threshold:=button_press_duration(short_reach)-(BUTTON_SHORT_CONTACT_AT if short_reach else BUTTON_CONTACT_AT)
	return before>threshold and after<=threshold

const CHAPOLIN := {
	"button_press":{"path":"res://assets/chapolin/ca16_interactions/button_press.png","first":0,"frames":6,"atlas_frames":6,"fps":10.0,"loop":false},
	"lever_push":{"path":"res://assets/chapolin/ca16_interactions/lever_push.png","first":0,"frames":6,"atlas_frames":6,"fps":10.0,"loop":false},
	"valve_turn":{"path":"res://assets/chapolin/ca16_interactions/valve_turn.png","first":0,"frames":8,"atlas_frames":8,"fps":10.0,"loop":false},
	"lever_pull": {"path":"res://assets/chapolin/ca16_interactions/lever_pull.png","first":0,"frames":6,"atlas_frames":6,"fps":10.0,"loop":false},
	"love": {"path": "res://assets/chapolin/love.webp", "first": 0, "frames": 8, "atlas_frames": 8, "fps": 10.0, "loop": false},
	"idle": {"path": "res://assets/chapolin_idle.png", "first": 0, "frames": 8, "atlas_frames": 8, "fps": 4.35, "loop": true},
	"walk": {"path": "res://assets/chapolin/walk.png", "first": 0, "frames": 8, "atlas_frames": 8, "fps": 8.3, "loop": true},
	"run": {"path": "res://assets/chapolin/run.png", "first": 0, "frames": 8, "atlas_frames": 8, "fps": 11.8, "loop": true},
	"jump": {"path": "res://assets/chapolin/jump.png", "first": 0, "frames": 8, "atlas_frames": 8, "fps": 10.0, "loop": false},
	"fall": {"path": "res://assets/chapolin/fall.webp", "first": 0, "frames": 4, "atlas_frames": 4, "fps": 12.5, "loop": true},
	"land_approach": {"path": "res://assets/chapolin/land.webp", "first": 0, "frames": 2, "atlas_frames": 8, "fps": 20.0, "loop": false},
	"land": {"path": "res://assets/chapolin/land.webp", "first": 2, "frames": 6, "atlas_frames": 8, "fps": 25.0, "loop": false},
	"run_start": {"path": "res://assets/chapolin/run_start.webp", "first": 0, "frames": 4, "atlas_frames": 4, "fps": 20.0, "loop": false},
	"run_stop": {"path": "res://assets/chapolin/run_stop.webp", "first": 0, "frames": 6, "atlas_frames": 6, "fps": 25.0, "loop": false},
	"attack_1": {"path": "res://assets/chapolin/attack_1.webp", "first": 0, "frames": 6, "atlas_frames": 6, "fps": 20.0, "loop": false},
	"attack_2": {"path": "res://assets/chapolin/attack_2.webp", "first": 0, "frames": 6, "atlas_frames": 6, "fps": 20.0, "loop": false},
	"attack_3": {"path": "res://assets/chapolin/attack_3.webp", "first": 0, "frames": 8, "atlas_frames": 8, "fps": 20.0, "loop": false},
	"hammer_call": {"path": "res://assets/chapolin/hammer_call.webp", "first": 0, "frames": 12, "atlas_frames": 12, "fps": 12.5, "loop": false},
	"hammer_attack": {"path": "res://assets/chapolin/hammer_attack.webp", "first": 0, "frames": 8, "atlas_frames": 8, "fps": 12.5, "loop": false},
	"hammer_release": {"path": "res://assets/chapolin/hammer_release.webp", "first": 0, "frames": 12, "atlas_frames": 12, "fps": 12.5, "loop": false},
	"hammer": {"path": "res://assets/chapolin/hammer_attack.webp", "first": 0, "frames": 8, "atlas_frames": 8, "fps": 12.5, "loop": false},
	# The separate aerial-kick art is archived; normal airborne controls remain.
	"air_attack": {"path": "res://assets/chapolin/air_attack.webp", "first": 0, "frames": 6, "atlas_frames": 6, "fps": 10.0, "loop": false},
	"stomp_rebound": {"path":"res://assets/chapolin/ca16_interactions/stomp_rebound.png","first":0,"frames":10,"atlas_frames":10,"fps":12.0,"loop":false},

	# Estes estados exigem artes proprias. Enquanto os arquivos nao existirem,
	# o catalogo acusa pendencia em vez de reutilizar jump/idle.
	"crawl": {"path": "res://assets/chapolin/crawl.webp", "first": 0, "frames": CRAWL_FRAMES, "atlas_frames": CRAWL_FRAMES, "fps": 12.0, "loop": true},
	"crouch": {"path": "res://assets/chapolin/crouch.webp", "first": 0, "frames": 8, "atlas_frames": 8, "fps": 24.0, "loop": false},
	"push": {"path": "res://assets/chapolin/push.webp", "first": 0, "frames": 8, "atlas_frames": 8, "fps": 8.0, "loop": true},
	"ladder": {"path": "res://assets/chapolin/ladder.webp", "first": 0, "frames": LADDER_FRAME_COUNT, "atlas_frames": LADDER_FRAME_COUNT, "fps": LADDER_CLIMB_SPEED / LADDER_CYCLE_DISTANCE * LADDER_FRAME_COUNT, "loop": true},
	"ladder_enter": {"path": "res://assets/chapolin/ladder_enter.webp", "first": 0, "frames": LADDER_ENTER_FRAMES, "atlas_frames": LADDER_ENTER_FRAMES, "fps": 1.0 / LADDER_ENTER_FRAME_SECONDS, "loop": false},
	"ladder_exit": {"path": "res://assets/chapolin/ladder_exit.webp", "first": 0, "frames": LADDER_EXIT_FRAMES, "atlas_frames": LADDER_EXIT_FRAMES, "fps": 14.285714, "loop": false},
	"rope": {"path": "res://assets/chapolin/rope.webp", "first": 0, "frames": 8, "atlas_frames": 8, "fps": 8.0, "loop": true},
	"ledge": {"path": "res://assets/chapolin/ledge.webp", "first": 0, "frames": 4, "atlas_frames": 4, "fps": 5.0, "loop": true},
	"ledge_climb": {"path": "res://assets/chapolin/ledge_climb.webp", "first": 0, "frames": LEDGE_CLIMB_FRAMES, "atlas_frames": LEDGE_CLIMB_FRAMES, "fps": float(LEDGE_CLIMB_FRAMES) / LEDGE_CLIMB_SECONDS, "loop": false},
	"horn": {"path": "res://assets/chapolin/horn.webp", "first": 0, "frames": HORN_FRAMES, "atlas_frames": HORN_FRAMES, "fps": 1.0 / HORN_FRAME_SECONDS, "loop": false},
	"eat_sandwich": {"path": "res://assets/chapolin/sandwich_eat.webp", "first": 0, "frames": SANDWICH_FRAMES, "atlas_frames": SANDWICH_FRAMES, "fps": 1.0 / SANDWICH_FRAME_SECONDS, "loop": false},
	"nano_grow": {"path": "res://assets/chapolin/nano_grow.webp", "first": 0, "frames": NANO_GROW_FRAMES, "atlas_frames": NANO_GROW_FRAMES, "fps": float(NANO_GROW_FRAMES) / NANO_RESIZE_SECONDS, "loop": false},
	"nano_shrink": {"path": "res://assets/chapolin/nano_shrink.webp", "first": 0, "frames": NANO_SHRINK_FRAMES, "atlas_frames": NANO_SHRINK_FRAMES, "fps": float(NANO_SHRINK_FRAMES) / NANO_RESIZE_SECONDS, "loop": false},
	"nano": {"path": "res://assets/chapolin/nano.webp", "first": 0, "frames": NANO_DRINK_FRAMES, "atlas_frames": NANO_DRINK_FRAMES, "fps": 1.0 / NANO_DRINK_FRAME_SECONDS, "loop": false},
	"knockback": {"path": "res://assets/chapolin/knockback.webp", "first": 0, "frames": THROW_FRAMES, "atlas_frames": THROW_FRAMES, "fps": 1.0 / THROW_FRAME_SECONDS, "loop": false},
	"hurt": {"path": "res://assets/chapolin/hurt.webp", "first": 0, "frames": HURT_FRAMES, "atlas_frames": HURT_FRAMES, "fps": 1.0 / HURT_FRAME_SECONDS, "loop": false},
	"get_up": {"path": "res://assets/chapolin/get_up.webp", "first": 0, "frames": GET_UP_FRAMES, "atlas_frames": GET_UP_FRAMES, "fps": 1.0 / GET_UP_FRAME_SECONDS, "loop": false},
	"death": {"path": "res://assets/chapolin/death.webp", "first": 0, "frames": DEFEAT_FRAMES, "atlas_frames": DEFEAT_FRAMES, "fps": 1.0 / DEFEAT_FRAME_SECONDS, "loop": false},
	"victory": {"path": "res://assets/chapolin/victory.webp", "first": 0, "frames": 8, "atlas_frames": 8, "fps": 8.0, "loop": true}
}

const ENEMIES := {
	"tripa_seca": {
		"idle": {"path": "res://assets/enemies/tripa_seca/idle.webp", "first": 0, "frames": 6, "atlas_frames": 6, "fps": 4.0, "loop": true},
		"walk": {"path": "res://assets/enemies/tripa_seca/walk.webp", "first": 0, "frames": 8, "atlas_frames": 8, "fps": 7.0, "loop": true},
		"run": {"path": "res://assets/enemies/tripa_seca/run.webp", "first": 0, "frames": 8, "atlas_frames": 8, "fps": 11.8, "loop": true},
		"alert": {"path": "res://assets/enemies/tripa_seca/alert.webp", "first": 0, "frames": 4, "atlas_frames": 4, "fps": 7.0, "loop": false},
		"draw": {"path": "res://assets/enemies/tripa_seca/draw.webp", "first": 0, "frames": 6, "atlas_frames": 6, "fps": 10.0, "loop": false},
		"attack": {"path": "res://assets/enemies/tripa_seca/attack.webp", "first": 0, "frames": 6, "atlas_frames": 6, "fps": 10.0, "loop": false},
		"hurt": {"path": "res://assets/enemies/tripa_seca/hurt.webp", "first": 0, "frames": 4, "atlas_frames": 4, "fps": 10.0, "loop": false},
		"stun": {"path": "res://assets/enemies/tripa_seca/stun.webp", "first": 0, "frames": 4, "atlas_frames": 4, "fps": 5.0, "loop": true},
		"death": {"path": "res://assets/enemies/tripa_seca/death.webp", "first": 0, "frames": 8, "atlas_frames": 8, "fps": 8.0, "loop": false}
	},
	"capanga": {
		"idle": {"path": "res://assets/enemies/capanga/idle.webp", "first": 0, "frames": 6, "atlas_frames": 6, "fps": 4.0, "loop": true},
		"walk": {"path": "res://assets/enemies/capanga/walk.webp", "first": 0, "frames": 8, "atlas_frames": 8, "fps": 7.0, "loop": true},
		"attack": {"path": "res://assets/enemies/capanga/attack.webp", "first": 0, "frames": 6, "atlas_frames": 6, "fps": 9.0, "loop": false},
		"hurt": {"path": "res://assets/enemies/capanga/hurt.webp", "first": 0, "frames": 4, "atlas_frames": 4, "fps": 10.0, "loop": false},
		"death": {"path": "res://assets/enemies/capanga/death.webp", "first": 0, "frames": 8, "atlas_frames": 8, "fps": 8.0, "loop": false}
	}
}

static func chapolin_spec(state: String) -> Dictionary:
	return CHAPOLIN.get(state, {})

static func chapolin_states() -> Array:
	return CHAPOLIN.keys()

static func enemy_spec(kind: String, state: String) -> Dictionary:
	var actor: Dictionary = ENEMIES.get(kind, {})
	return actor.get(state, {})

static func enemy_states(kind: String) -> Array:
	var actor: Dictionary = ENEMIES.get(kind, {})
	return actor.keys()

static func enemy_kinds() -> Array:
	return ENEMIES.keys()

static func missing_planned_assets() -> Array[String]:
	var missing: Array[String] = []
	for state in CHAPOLIN.keys():
		var path: String = String(CHAPOLIN[state].get("path", ""))
		if not path.is_empty() and not FileAccess.file_exists(path) and not ResourceLoader.exists(path):
			missing.append("chapolin/%s -> %s" % [state, path])
	for kind in ENEMIES.keys():
		var actor: Dictionary = ENEMIES[kind]
		for state in actor.keys():
			var path: String = String(actor[state].get("path", ""))
			if not path.is_empty() and not FileAccess.file_exists(path) and not ResourceLoader.exists(path):
				missing.append("%s/%s -> %s" % [kind, state, path])
	return missing

# Compatibilidade com chamadas antigas; estes arquivos sao planejados, nao
# requisitos para a fase iniciar.
static func missing_required_assets() -> Array[String]:
	return missing_planned_assets()

# Validacao compartilhada por carregamento e testes. Atlas horizontal,
# celulas inteiras e intervalo de quadros dentro dos limites do arquivo.
static func valid_spec(spec: Dictionary) -> bool:
	var frames := int(spec.get("frames", 0))
	var first := int(spec.get("first", -1))
	var atlas := int(spec.get("atlas_frames", 0))
	return frames > 0 and first >= 0 and atlas > 0 and first + frames <= atlas and float(spec.get("fps", 0.0)) > 0.0

static func valid_texture(texture: Texture2D, spec: Dictionary) -> bool:
	if texture == null or not valid_spec(spec):
		return false
	var atlas := int(spec["atlas_frames"])
	return texture.get_width() >= atlas and texture.get_height() > 0 and texture.get_width() % atlas == 0

static func frame_at(spec: Dictionary, elapsed: float, duration: float = 0.0) -> int:
	if not valid_spec(spec):
		return 0
	var count := int(spec["frames"])
	var local := int(floor(maxf(0.0, elapsed) * float(spec["fps"])))
	if duration > 0.0:
		local = int(floor(clampf(elapsed / duration, 0.0, 1.0) * count))
	if bool(spec.get("loop", false)) and duration <= 0.0:
		local %= count
	else:
		local = mini(count - 1, local)
	return int(spec["first"]) + local

# Atlas aprovado de agachamento: entrada 0-3, permanencia 4-5,
# saida 6-7. Nunca reproduzir a folha inteira em loop.
static func crouch_frame(amount: float, held: bool, reached_bottom: bool, hold_time: float) -> int:
	var progress := clampf(amount, 0.0, 1.0)
	if held:
		if progress >= 1.0:
			return 4 + int(floor(maxf(0.0, hold_time) * 2.5)) % 2
		return clampi(int(floor(progress * 5.0)), 0, 4)
	if reached_bottom:
		if progress > 0.65:
			return 5
		return 6 if progress > 0.25 else 7
	return clampi(int(floor(progress * 5.0)), 0, 4)

# Os dois primeiros quadros pertencem ao ar; o impacto comeca no terceiro.
static func landing_approach_frame(distance: float) -> int:
	return 0 if distance > 12.0 else 1

# Queda: entrada em dois quadros, depois alternancia das poses aereas.
static func fall_frame(elapsed: float) -> int:
	var time := maxf(0.0, elapsed)
	if time < 0.08:
		return 0
	if time < 0.16:
		return 1
	return 2 + int(floor((time - 0.16) / 0.12)) % 2

# Frear ao soltar o direcional depois da corrida; nao ao inverter,
# saltar ou agachar. A animacao nunca bloqueia os comandos.
static func should_start_run_stop(was_running: bool, is_running: bool, on_ground: bool, direction: int, crouching: bool, miniaturized: bool) -> bool:
	return was_running and not is_running and on_ground and direction == 0 and not crouching and not miniaturized

# Preparacao e contato ocorrem uma vez; a expressao de esforco continua
# enquanto o jogador empurra, mesmo se a caixa estiver bloqueada.
static func push_frame(elapsed: float) -> int:
	var time := maxf(0.0, elapsed)
	if time < 0.10:
		return 0
	if time < 0.20:
		return 1
	return 2 + int(floor((time - 0.20) * 8.0)) % 6

static func can_show_push(on_ground: bool, direction: int, travel: float, crouching: bool, miniaturized: bool, in_combat: bool) -> bool:
	return on_ground and direction != 0 and float(direction) * travel > 0.0 and not crouching and not miniaturized and not in_combat

# Quatro poses: braco direito/perna esquerda, transicao, braco esquerdo/
# perna direita, transicao oposta. Um ciclo corresponde a dois degraus.
# A descida percorre
# os mesmos quadros ao contrario e a pausa preserva o ponto de apoio.
static func ladder_phase(phase: float, displacement_y: float) -> float:
	return fposmod(phase - displacement_y / LADDER_CYCLE_DISTANCE, 1.0)

static func ladder_frame(phase: float) -> int:
	return clampi(int(floor(fposmod(phase, 1.0) * LADDER_FRAME_COUNT)), 0, LADDER_FRAME_COUNT - 1)

# Seleciona a expressao pela amplitude e velocidade reais do pendulo.
static func rope_frame(angle: float, angular_velocity: float, max_angle: float) -> int:
	var amplitude := clampf(absf(angle) / maxf(0.01, max_angle), 0.0, 1.0)
	var intensity := maxf(amplitude, clampf(absf(angular_velocity) / 3.0, 0.0, 1.0))
	if intensity < 0.12:
		return 0
	var step := clampi(int(floor(intensity * 4.0)), 0, 3)
	var returning := angle * angular_velocity < 0.0
	return 7 - step if returning else step

static func rope_grip_offset(cell_size: Vector2, drawn_size: Vector2) -> Vector2:
	return Vector2(64.0 / 112.0, 29.0 / 112.0) * drawn_size if cell_size.x > 0.0 and cell_size.y > 0.0 else Vector2.ZERO

# A escada curta inicia na segunda pose: evita pes abaixo do piso.
static func ladder_exit_first_frame(ladder_height: float) -> int:
	for i in range(4):
		if ladder_height >= float(LADDER_EXIT_DEPTHS[i]) + 4.0:
			return i
	return -1

static func ladder_exit_duration(first: int) -> float:
	return LADDER_EXIT_SECONDS * float(LADDER_EXIT_FRAMES - first) / float(LADDER_EXIT_FRAMES)

static func ladder_exit_frame(first: int, elapsed: float) -> int:
	var progress := clampf(elapsed / ladder_exit_duration(first), 0.0, 1.0)
	return mini(LADDER_EXIT_FRAMES - 1, first + int(floor(progress * float(LADDER_EXIT_FRAMES - first))))

static func ladder_exit_depth(first: int, elapsed: float) -> float:
	var cursor := float(first) + clampf(elapsed / ladder_exit_duration(first), 0.0, 1.0) * float(LADDER_EXIT_FRAMES - first)
	var i := mini(LADDER_EXIT_FRAMES - 1, int(floor(cursor)))
	return lerpf(float(LADDER_EXIT_DEPTHS[i]), float(LADDER_EXIT_DEPTHS[mini(i + 1, LADDER_EXIT_FRAMES - 1)]), clampf(cursor - float(i), 0.0, 1.0))

static func ladder_exit_travel(first: int, elapsed: float) -> float:
	var cursor := float(first) + clampf(elapsed / ladder_exit_duration(first), 0.0, 1.0) * float(LADDER_EXIT_FRAMES - first)
	return LADDER_EXIT_STEP_X * smoothstep(3.0, 6.0, cursor)

# Entrada no topo: sete poses independentes da saida aprovada.
# Escadas curtas terminam na sexta pose para manter os pes acima do piso.
static func ladder_enter_count(height: float) -> int:
	for i in range(LADDER_ENTER_FRAMES - 1, 2, -1):
		if height >= float(LADDER_ENTER_DEPTHS[i]) + 5.0:
			return i + 1
	return 0

static func ladder_enter_duration(count: int) -> float:
	return float(count) * LADDER_ENTER_FRAME_SECONDS

static func ladder_enter_frame(count: int, elapsed: float) -> int:
	return clampi(int(floor(maxf(0.0, elapsed) / LADDER_ENTER_FRAME_SECONDS)), 0, maxi(0, count - 1))

static func ladder_enter_depth(count: int, elapsed: float) -> float:
	var cursor := clampf(elapsed / LADDER_ENTER_FRAME_SECONDS, 0.0, float(count - 1))
	var i := int(floor(cursor))
	return lerpf(float(LADDER_ENTER_DEPTHS[i]), float(LADDER_ENTER_DEPTHS[mini(i + 1, count - 1)]), cursor - float(i))

static func ladder_enter_offset(initial_offset: float, elapsed: float) -> float:
	return initial_offset * (1.0 - smoothstep(0.0, 0.21, elapsed))

# Os seis/oito quadros sao independentes do atlas legado da Marreta.
static func is_ground_combo(state: String) -> bool:
	return state in ["attack_1", "attack_2", "attack_3"]

static func combo_duration(state: String, fallback: float) -> float:
	if not is_ground_combo(state):
		return fallback
	return float(chapolin_spec(state)["frames"]) * COMBO_FRAME_SECONDS

static func combo_impact_frame(state: String) -> int:
	return 4 if state == "attack_3" else 3

static func combo_hit_remaining(state: String, fallback: float) -> float:
	if not is_ground_combo(state):
		return fallback * 0.48
	return combo_duration(state, fallback) - float(combo_impact_frame(state)) * COMBO_FRAME_SECONDS

# CA-16: six aerial-kick poses over the existing 230 ms attack window.
# Collision/impact timing is unchanged; full extension is frame 3 (zero based).
static func air_attack_frame(remaining: float, duration: float) -> int:
	return frame_at(chapolin_spec("air_attack"), maxf(0.0,duration-remaining),duration)

# Existing automatic stomp physics is authoritative; artwork only follows it.
const STOMP_REBOUND_SECONDS := 0.30
const STOMP_APPROACH_DISTANCE := 48.0

static func stomp_approach_frame(gap: float) -> int:
	if gap < 0.0 or gap > STOMP_APPROACH_DISTANCE:
		return -1
	return 0 if gap>32.0 else (1 if gap>16.0 else 2)

static func stomp_rebound_frame(remaining: float) -> int:
	var elapsed := clampf(STOMP_REBOUND_SECONDS-remaining,0.0,STOMP_REBOUND_SECONDS)
	if elapsed<0.033333: return 3
	if elapsed<0.066666: return 4
	if elapsed<0.10: return 5
	if elapsed<0.15: return 6
	if elapsed<0.20: return 7
	if elapsed<0.25: return 8
	return 9

static func combo_frame(state: String, remaining: float) -> int:
	var duration := combo_duration(state, 0.23)
	return frame_at(chapolin_spec(state), duration - remaining, duration)

# Agarra uma vez, estende o corpo e alterna as pernas sem mover as maos.
static func ledge_hang_frame(elapsed: float) -> int:
	if elapsed < LEDGE_GRAB_SECONDS:
		return 0
	var phase := int(floor((elapsed - LEDGE_GRAB_SECONDS) / LEDGE_SWAY_SECONDS)) % 4
	return [1, 2, 1, 3][phase]

static func ledge_hang_rect(cell: Vector2) -> Rect2:
	return Rect2(-LEDGE_HANG_ANCHOR, cell)

static func ledge_climb_frame(elapsed: float) -> int:
	return clampi(int(floor(clampf(elapsed / LEDGE_CLIMB_SECONDS, 0.0, 1.0) * float(LEDGE_CLIMB_FRAMES))), 0, LEDGE_CLIMB_FRAMES - 1)

static func ledge_climb_offset(elapsed: float, side: int) -> Vector2:
	var cursor := clampf(elapsed / LEDGE_CLIMB_SECONDS * float(LEDGE_CLIMB_FRAMES), 0.0, float(LEDGE_CLIMB_FRAMES - 1))
	var index := int(floor(cursor))
	var start: Vector2 = LEDGE_CLIMB_OFFSETS[index]
	var finish: Vector2 = LEDGE_CLIMB_OFFSETS[mini(index + 1, LEDGE_CLIMB_FRAMES - 1)]
	var offset := start.lerp(finish, cursor - float(index))
	return Vector2(offset.x * float(side), offset.y)

static func ledge_climb_rect(cell: Vector2) -> Rect2:
	return Rect2(-LEDGE_CLIMB_ANCHOR, cell)

static func hammer_special_state(elapsed: float) -> String:
	if elapsed < HAMMER_CALL_SECONDS:
		return "hammer_call"
	if elapsed < HAMMER_CALL_SECONDS + HAMMER_ATTACK_SECONDS:
		return "hammer_attack"
	return "hammer_release"

static func hammer_special_frame(elapsed: float) -> int:
	var state := hammer_special_state(elapsed)
	var local := elapsed
	if state == "hammer_attack":
		local -= HAMMER_CALL_SECONDS
	elif state == "hammer_release":
		local -= HAMMER_CALL_SECONDS + HAMMER_ATTACK_SECONDS
	var spec := chapolin_spec(state)
	# Epsilon apenas para limites exatos representados em ponto flutuante.
	return clampi(int(floor(maxf(0.0, local) / HAMMER_SPECIAL_FRAME_SECONDS + 0.00001)), 0, int(spec["frames"]) - 1)

static func hammer_crossed(previous: float, elapsed: float, moment: float) -> bool:
	return previous < moment and elapsed >= moment

static func hammer_flight_position(elapsed: float, hero: Vector2, side: int) -> Vector2:
	if elapsed >= HAMMER_FALL_START and elapsed < HAMMER_FALL_END:
		var p := clampf((elapsed - HAMMER_FALL_START) / (HAMMER_FALL_END - HAMMER_FALL_START), 0.0, 1.0)
		return Vector2(hero.x + float(side) * 28.0, lerpf(-42.0, hero.y - 73.0, p * p))
	if elapsed >= HAMMER_THROW_START and elapsed < HAMMER_THROW_END:
		var p := clampf((elapsed - HAMMER_THROW_START) / (HAMMER_THROW_END - HAMMER_THROW_START), 0.0, 1.0)
		return Vector2(hero.x + float(side) * (20.0 + 12.0 * p), lerpf(hero.y - 94.0, -42.0, 1.0 - (1.0 - p) * (1.0 - p)))
	return Vector2(INF, INF)

static func horn_frame(remaining: float) -> int:
	return clampi(int(floor((HORN_SECONDS - clampf(remaining, 0.0, HORN_SECONDS)) / HORN_FRAME_SECONDS + 0.00001)), 0, HORN_FRAMES - 1)

static func horn_press_crossed(previous: float, remaining: float) -> bool:
	var threshold := HORN_SECONDS - HORN_PRESS_AT
	return previous > threshold and remaining <= threshold

static func horn_bell_position(feet: Vector2, side: int) -> Vector2:
	return feet + Vector2(HORN_BELL_OFFSET.x * float(side), HORN_BELL_OFFSET.y)

static func nano_drink_frame(remaining: float) -> int:
	return clampi(int(floor((NANO_DRINK_SECONDS - clampf(remaining, 0.0, NANO_DRINK_SECONDS)) / NANO_DRINK_FRAME_SECONDS + 0.00001)), 0, NANO_DRINK_FRAMES - 1)

static func nano_resize(current: float, target: float, small_scale: float, delta: float) -> float:
	return move_toward(current, target, (1.0 - small_scale) * maxf(delta, 0.0) / NANO_RESIZE_SECONDS)

static func nano_zoom(body_scale: float, small_scale: float) -> float:
	var progress := clampf((1.0 - body_scale) / maxf(0.001, 1.0 - small_scale), 0.0, 1.0)
	return lerpf(1.0, NANO_CAMERA_MAX_ZOOM, smoothstep(0.0, 1.0, progress))

# O fundo deve aproximar menos que o plano fisico. Preserva a identidade
# quando zoom == 1, e impede que o fundo distante seja ampliado 2.5x.
static func nano_parallax_zoom(world_zoom: float, depth: float) -> float:
	return lerpf(1.0, maxf(1.0, world_zoom), clampf(depth, 0.0, 1.0))

# Transforma somente a cena: os controles permanecem em coordenadas de tela.
static func nano_camera_offset(zoom: float, hero_screen: Vector2, _camera_x: float, _world_width: float, screen: Vector2) -> Vector2:
	if zoom <= 1.0:
		return Vector2.ZERO
	var progress := clampf((zoom - 1.0) / (NANO_CAMERA_MAX_ZOOM - 1.0), 0.0, 1.0)
	var focus := hero_screen.lerp(Vector2(screen.x * 0.5, screen.y * 0.60), progress)
	var offset := focus - hero_screen * zoom
	# A camera pode mostrar as coxias decorativas alem dos limites jogaveis.
	# O foco horizontal permanece no heroi inclusive nas extremidades.
	offset.y = clampf(offset.y, screen.y * (1.0 - zoom), 0.0)
	return offset

# Atlas normalizado: a escala corporal e aplicada exatamente uma vez no mundo.
static func nano_shrink_frame(elapsed: float) -> int:
	var progress := clampf(elapsed / NANO_RESIZE_SECONDS, 0.0, 1.0)
	return clampi(int(floor(progress * float(NANO_SHRINK_FRAMES) + 0.00001)), 0, NANO_SHRINK_FRAMES - 1)

static func nano_shrink_scale(elapsed: float, small_scale: float) -> float:
	return lerpf(1.0, small_scale, clampf(elapsed / NANO_RESIZE_SECONDS, 0.0, 1.0))

# A arte tem escala normalizada: somente a transformacao do mundo muda o tamanho.
static func nano_grow_frame(elapsed: float) -> int:
	var progress := clampf(elapsed / NANO_RESIZE_SECONDS, 0.0, 1.0)
	return clampi(int(floor(progress * float(NANO_GROW_FRAMES) + 0.00001)), 0, NANO_GROW_FRAMES - 1)

static func nano_grow_scale(elapsed: float, small_scale: float) -> float:
	return lerpf(small_scale, 1.0, clampf(elapsed / NANO_RESIZE_SECONDS, 0.0, 1.0))

static func nano_growth_ready(has_support: bool, clear_space: bool, busy: bool) -> bool:
	return has_support and clear_space and not busy

static func sandwich_frame(remaining: float) -> int:
	var elapsed := SANDWICH_SECONDS - clampf(remaining, 0.0, SANDWICH_SECONDS)
	return clampi(int(floor(elapsed / SANDWICH_FRAME_SECONDS + 0.00001)), 0, SANDWICH_FRAMES - 1)

static func sandwich_bite_crossed(previous: float, remaining: float) -> bool:
	var threshold := SANDWICH_SECONDS - SANDWICH_BITE_AT
	return previous > threshold and remaining <= threshold

# A mesma contagem controla a pose e a janela de recuperacao.
static func hurt_frame(remaining: float) -> int:
	var elapsed := HURT_SECONDS - clampf(remaining, 0.0, HURT_SECONDS)
	return clampi(int(floor(elapsed / HURT_FRAME_SECONDS + 0.00001)), 0, HURT_FRAMES - 1)

static func hurt_facing(hero_x: float, source_x: float, previous_facing: int) -> int:
	if is_equal_approx(hero_x, source_x):
		return previous_facing
	return 1 if source_x > hero_x else -1

# O ultimo quadro permanece durante quedas longas; a aterrissagem encerra a pose.
static func throw_frame(remaining: float) -> int:
	var elapsed := THROW_SECONDS - clampf(remaining, 0.0, THROW_SECONDS)
	return clampi(int(floor(elapsed / THROW_FRAME_SECONDS + 0.00001)), 0, THROW_FRAMES - 1)

static func throw_remaining(remaining: float, delta: float) -> float:
	return maxf(0.001, remaining - delta)

static func defeat_frame(elapsed: float) -> int:
	return clampi(int(floor(maxf(0.0, elapsed) / DEFEAT_FRAME_SECONDS + 0.00001)), 0, DEFEAT_FRAMES - 1)

static func defeat_advance(elapsed: float, delta: float, supported: bool) -> float:
	var limit := DEFEAT_SECONDS if supported else DEFEAT_IMPACT_AT - 0.0001
	return minf(limit, elapsed + maxf(0.0, delta))

static func defeat_impact_crossed(previous: float, elapsed: float) -> bool:
	return previous < DEFEAT_IMPACT_AT and elapsed >= DEFEAT_IMPACT_AT

# Recuperacao sem loop; a ultima pose devolve o controle ao jogador.
static func get_up_frame(elapsed: float) -> int:
	return clampi(int(floor(maxf(0.0, elapsed) / GET_UP_FRAME_SECONDS + 0.00001)), 0, GET_UP_FRAMES - 1)

static func get_up_advance(elapsed: float, delta: float) -> float:
	return minf(GET_UP_SECONDS, maxf(0.0, elapsed) + maxf(0.0, delta))

# Ciclo por distancia real: nao caminha no lugar contra uma parede.
static func crawl_frame(distance: float) -> int:
	return clampi(int(floor(fposmod(distance, CRAWL_CYCLE_DISTANCE) / CRAWL_CYCLE_DISTANCE * float(CRAWL_FRAMES) + 0.000001)), 0, CRAWL_FRAMES - 1)

static func crawl_advance(distance: float, actual_travel: float) -> float:
	return fposmod(distance + absf(actual_travel), CRAWL_CYCLE_DISTANCE)

# Janela continua de captura: coordenadas locais a borda, espelhadas
# pelo lado. A intersecao do trajeto evita perder o agarre entre frames.
static func ledge_capture_swept(previous: Vector2, current: Vector2, edge: Vector2, side: int, vertical_speed: float, gravity: float, toward: bool) -> bool:
	if side != 1 and side != -1:
		return false
	if not toward or gravity <= 0.0:
		return false
	var start := Vector2((edge.x - previous.x) * float(side), previous.y - edge.y)
	var finish := Vector2((edge.x - current.x) * float(side), current.y - edge.y)
	# Nao puxa o heroi de dentro da plataforma para o canto.
	if start.x < -8.0:
		return false
	# Se o salto ainda pode atingir o topo, deixe o pouso normal acontecer.
	if vertical_speed < 0.0 and finish.y - vertical_speed * vertical_speed / (2.0 * gravity) <= 3.0:
		return false
	var motion := finish - start
	var lower := Vector2(-8.0, 24.0)
	var upper := Vector2(32.0, 94.0)
	var enter := 0.0
	var leave := 1.0
	for axis in range(2):
		if absf(motion[axis]) < 0.0001:
			if start[axis] < lower[axis] or start[axis] > upper[axis]:
				return false
			continue
		var a: float = (lower[axis] - start[axis]) / motion[axis]
		var b: float = (upper[axis] - start[axis]) / motion[axis]
		enter = maxf(enter, minf(a, b))
		leave = minf(leave, maxf(a, b))
		if enter > leave:
			return false
	return true

# Camera livre nas extremidades: as coxias completam a imagem sem colisao.
static func centered_camera_x(hero_x: float, screen_width: float, _world_width: float) -> float:
	return hero_x - screen_width * 0.5

# O aviso ocupa uma das laterais superiores, distante do corpo do heroi.
# A faixa central de instrucoes e o indicador de salvamento ficam livres.
static func combat_notice_anchor(hero_screen_x: float, screen_width: float) -> Vector2:
	var left := 14.0 if hero_screen_x >= screen_width * 0.28 else screen_width - 122.0
	return Vector2(left, 88.0)

# A camera sobe gradualmente antes de o heroi tocar na faixa da HUD.
# Curva com derivada continua: saltos baixos deslocam pouco a tela;
# acima da transicao, os pes ficam na linha de 235px (viewport 360).
static func vertical_camera_y(hero_feet_y: float, screen_height: float) -> float:
	var follow_start := screen_height * (260.0 / 360.0)
	var blend_height := screen_height * (50.0 / 360.0)
	var rise := maxf(0.0, follow_start - hero_feet_y)
	if rise < blend_height:
		return -rise * rise / (2.0 * blend_height)
	return -rise + blend_height * 0.5
