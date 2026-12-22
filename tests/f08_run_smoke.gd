extends SceneTree
const ContextDriver=preload("res://tests/ca16_context_test_driver.gd")
# F08 from the real selector and input handlers, then step the normal physics.
# Only the separate respawn fixtures below place the actor outside a route.
const Stage = preload("res://scripts/stage_f08.gd")
const Shots = preload("res://scripts/tripa_seca_shots.gd")
const Hazards = preload("res://scripts/f08_bairro_hazards.gd")
const DT := 1.0 / 60.0
var game
var ticks := 0
var roof_jumps := 0
var waypoint := "seletor"
var last_attack := -100

func _initialize() -> void:
	call_deferred("_run")

func tick() -> void:
	game._physics_process(DT)
	ticks += 1

func axis(control: int, value: float) -> void:
	var event := InputEventJoypadMotion.new()
	event.axis = control
	event.axis_value = value
	game._input(event)

func button(control: int, pressed := true) -> void:
	var event := InputEventJoypadButton.new()
	event.button_index = control
	event.pressed = pressed
	game._input(event)

func fail(what: String) -> bool:
	print("F08RUN: ",waypoint, " / ",what," / hero=",game.hero_pos," / checkpoint=",game.checkpoint_active," / flags=",game.lever_states," / hp=",game.health," / lives=",game.lives)
	return false

func try_combat(direction: float) -> void:
	if not game.grounded or ticks-last_attack < 16 or game._nearby_lever_index()>=0:
		return
	for i in range(game.enemy_positions.size()):
		if not game.enemy_active[i]:
			continue
		var separation: Vector2 = game.enemy_positions[i]-game.hero_pos
		if absf(separation.y)>18.0 or separation.x*direction<0.0 or absf(separation.x)>65.0:
			continue
		button(JOY_BUTTON_X)
		button(JOY_BUTTON_X,false)
		last_attack=ticks
		return

func walk_to(x: float,y: float,what: String,finish := false) -> bool:
	waypoint=what
	for _frame in range(2300):
		if what=="entrada da cantina" and game.story_active and game.story_scene_id=="cantina":
			axis(JOY_AXIS_LEFT_X,0.0)
			return true
		if finish and game.stage_complete:
			axis(JOY_AXIS_LEFT_X,0.0)
			return true
		var gap: float = x-game.hero_pos.x
		if absf(gap)<=7.5 and game.grounded and absf(game.hero_pos.y-y)<2.0:
			axis(JOY_AXIS_LEFT_X,0.0)
			axis(JOY_AXIS_LEFT_Y,0.0)
			return true
		var direction := signf(gap) if absf(gap)>4.0 else 0.0
		axis(JOY_AXIS_LEFT_X,direction)
		axis(JOY_AXIS_LEFT_Y,1.0 if game.ledge_hanging else 0.0)
		if direction!=0.0:
			try_combat(direction)
		tick()
		if game.game_over:
			break
	return fail("trajeto não alcançou %s" % Vector2(x,y))

func duel(index: int) -> bool:
	waypoint="combate da rua"
	for _frame in range(380):
		if not game.enemy_active[index]:
			axis(JOY_AXIS_LEFT_X,0.0)
			return true
		var gap: float=game.enemy_positions[index].x-game.hero_pos.x
		axis(JOY_AXIS_LEFT_X,signf(gap) if absf(gap)>57.0 or float(game.facing)*gap<0.0 else 0.0)
		try_combat(signf(gap))
		tick()
	return fail("capanga não derrotado pelo ataque normal")

func cross_hazard(spec: Dictionary,label: String) -> bool:
	var x: float=spec.x
	var y: float=spec.floor
	if not walk_to(x-75.0,y,label+" / aviso"):
		return false
	for _frame in range(ceili(float(spec.period)/DT)+4):
		var signal_state := Hazards.state(spec,game.hazard_clock)
		if signal_state.phase=="settle" or (signal_state.phase=="quiet" and float(signal_state.age)<0.24):
			var damaged: int=game.damage_taken_count
			if not walk_to(x+65.0,y,label+" / janela segura"):
				return false
			return game.damage_taken_count==damaged or fail("dano durante travessia anunciada como segura")
		tick()
	return fail("nenhuma janela segura")

func climb_to(y: float,up: bool,what: String) -> bool:
	waypoint=what
	axis(JOY_AXIS_LEFT_X,0.0)
	axis(JOY_AXIS_LEFT_Y,-1.0 if up else 1.0)
	var grabbed := false
	for _frame in range(500):
		tick()
		grabbed=grabbed or game.climbing
		if not game.climbing and game.grounded and absf(game.hero_pos.y-y)<2.0:
			axis(JOY_AXIS_LEFT_Y,0.0)
			return grabbed
	axis(JOY_AXIS_LEFT_Y,0.0)
	return fail("escada não alcançou %.0f" % y)

func use_station(index: int) -> bool:
	var target: Vector3=Stage.levers()[index]
	if not walk_to(target.x,target.y,"posto %d" % index):
		return false
	if not ContextDriver.position_for(game,index,tick):
		return fail("posição de AÇÃO não alcançada")
	button(JOY_BUTTON_RIGHT_STICK)
	for frame in range(150):
		if not game._context_action_active():break
		tick()
	return game.lever_states[index] or fail("posto não ativou")

func jump_to(takeoff: Vector2,land: Vector2,what: String) -> bool:
	if not walk_to(takeoff.x,takeoff.y,what+" — aproximação"):
		return false
	var on_right := land.x>takeoff.x
	var direction := 1.0 if on_right else -1.0
	axis(JOY_AXIS_LEFT_X,direction)
	button(JOY_BUTTON_LEFT_SHOULDER)
	for _frame in range(14):
		tick()
	button(JOY_BUTTON_A)
	var rose := false
	for _frame in range(220):
		if game.ledge_hanging:
			button(JOY_BUTTON_A)
		var gap: float = land.x-game.hero_pos.x
		axis(JOY_AXIS_LEFT_X,direction if gap*direction>8.0 else 0.0)
		tick()
		rose=rose or game.hero_pos.y<takeoff.y-20.0
		if rose and game.grounded and absf(game.hero_pos.y-land.y)<2.0 and absf(gap)<40.0:
			button(JOY_BUTTON_A,false)
			button(JOY_BUTTON_LEFT_SHOULDER,false)
			axis(JOY_AXIS_LEFT_X,0.0)
			roof_jumps+=1
			return true
		if game.hero_pos.y>maxf(takeoff.y,land.y)+65.0:
			break
	button(JOY_BUTTON_A,false)
	button(JOY_BUTTON_LEFT_SHOULDER,false)
	axis(JOY_AXIS_LEFT_X,0.0)
	return fail("salto não chegou a %s" % land)

func secret(index: int) -> bool:
	var wall := Stage.fragile_walls()[index]
	if not walk_to(wall.position.x-51.0,wall.end.y,"painel do segredo %d" % index):
		return false
	if game.fragile_broken[index] or game.secret_collected[index]:
		return fail("segredo apareceu antes do golpe")
	for _strike in range(4):
		if game.fragile_broken[index]:
			break
		button(JOY_BUTTON_X)
		button(JOY_BUTTON_X,false)
		for _frame in range(44):
			tick()
	if not game.fragile_broken[index]:
		return fail("golpes não revelaram o segredo")
	var reward := Stage.secret_rewards()[index]
	var initial_count: int=game.secret_count
	var initial_lives: int=game.lives
	if not walk_to(reward.x,wall.end.y,"coleta do segredo %d" % index):
		return false
	for _frame in range(120):
		tick()
	if not game.secret_collected[index] or game.secret_count!=initial_count+1:
		return fail("prêmio não foi registrado")
	if index==1 and game.lives!=initial_lives+1:
		return fail("vida extra não entrou na contagem")
	if not walk_to(reward.x-39.0,wall.end.y,"revisita ao segredo %d" % index) or not walk_to(reward.x,wall.end.y,"reentrada no segredo %d" % index):
		return false
	for _frame in range(120):
		tick()
	return (game.secret_count==initial_count+1 and game.lives==initial_lives+int(index==1)) or fail("segredo duplicou na revisita")

func open_from_real_selector() -> void:
	game._input(make_key(KEY_F2))
	game._pointer_pressed(game.phase_selector.stage_rect(7).get_center(),1)

func make_key(code: int) -> InputEventKey:
	var event := InputEventKey.new()
	event.keycode = code
	event.pressed = true
	return event

func cantina_intro() -> bool:
	if not walk_to(Stage.BOSS_TRIGGER_X+14.0,300.0,"entrada da cantina"):
		return false
	waypoint="discussão na cantina"
	if not game.story_active or game.story_scene_id!="cantina" or game.story_pages.size()!=3:
		return fail("cena com Tripa, cantineiro e Chapolin não abriu")
	var before: int=game.enemy_health[Stage.BOSS_SLOT]
	for _frame in range(30):
		tick()
	if game.tripa_volleys.size()!=0 or game.enemy_health[Stage.BOSS_SLOT]!=before:
		return fail("duelo avançou enquanto a história está aberta")
	button(JOY_BUTTON_START)
	tick()
	return (not game.story_active and game.f08_boss_awake and not game.f08_boss_captured) or fail("cena não entregou o controle ao duelo")

func fight_boss() -> bool:
	waypoint="duelo na cantina"
	var boss: int=Stage.BOSS_SLOT
	var saw_aim := false
	var saw_shot := false
	var took_damage: int=game.damage_taken_count
	# First volley is scripted high; the nearby stacked coffee crates shield
	# this spot as well, so the player has generous time to read the signal.
	axis(JOY_AXIS_LEFT_Y,1.0)
	for _frame in range(165):
		tick()
		saw_aim=saw_aim or game.enemy_states[boss]=="aim"
		saw_shot=saw_shot or game.enemy_states[boss]=="attack"
		if saw_shot and game.enemy_states[boss]=="idle":
			break
	axis(JOY_AXIS_LEFT_Y,0.0)
	if not saw_aim or not saw_shot or game.damage_taken_count!=took_damage:
		return fail("primeira rajada não avisou ou não permitiu defesa")
	var saw_retreat := false
	var saw_street := false
	for _frame in range(1800):
		if game.f08_boss_captured:
			axis(JOY_AXIS_LEFT_X,0.0)
			return (saw_retreat and saw_street and game.enemy_health[boss]==0 and not game.enemy_active[boss] and game.tripa_projectiles.is_empty()) or fail("captura pulou o segundo ato ou deixou projéteis")
		var gap: float=game.enemy_positions[boss].x-game.hero_pos.x
		saw_retreat=saw_retreat or game.f08_boss_retreating
		saw_street=saw_street or (game.enemy_phase[boss]==2 and not game.f08_boss_retreating and game.enemy_positions[boss].x<5200.0)
		axis(JOY_AXIS_LEFT_X,signf(gap) if absf(gap)>57.0 or float(game.facing)*gap<0.0 else 0.0)
		try_combat(signf(gap))
		tick()
		if game.game_over or (not game.f08_boss_awake and not game.f08_boss_captured):
			break
	return fail("Tripa não foi capturado por golpes comuns")

func route() -> bool:
	if game.stage_data.checkpoints().size()!=1 or game._tutorial_exit_ready():
		return fail("estado inicial inválido")
	if not walk_to(545.0,300.0,"fachada / escada na rua") or not climb_to(142.0,true,"fachada / terraço"):
		return false
	if not secret(0) or not walk_to(1063.0,142.0,"fachada / retorno à rua") or not climb_to(300.0,false,"fachada / descida"):
		return false
	if not duel(0) or not cross_hazard(Stage.LOOSE_SIGNS[0],"letreiro da rua"):
		return false
	if not jump_to(Vector2(1432,300),Vector2(1515,250),"plataforma do comércio") or not use_station(0):
		return false
	if game._lever_gate_open() or game._tutorial_exit_ready() or game.checkpoint_active:
		return fail("o comando do beco não deve liberar a praça nem dar checkpoint")
	if not walk_to(1700,300,"entrada do beco"):
		return false
	if not jump_to(Vector2(1710,300),Vector2(1856,270),"passarela do primeiro beco"):
		return false
	if not jump_to(Vector2(1880,270),Vector2(2010,300),"saída da passarela"):
		return false
	if not jump_to(Vector2(2690,300),Vector2(2838,264),"segunda passagem elevada"):
		return false
	if not jump_to(Vector2(2870,264),Vector2(2990,300),"retorno à rua"):
		return false
	if not walk_to(Stage.checkpoint().x,Stage.checkpoint().y,"checkpoint") or not game.checkpoint_active or game.respawn_point!=Stage.checkpoint():
		return fail("ponto de retorno não foi ativado")
	if not jump_to(Vector2(3330,300),Vector2(3433,280),"banco do mercado"):
		return false
	if not jump_to(Vector2(3422,280),Vector2(3530,222),"passarela do alarme") or not use_station(1):
		return false
	if not game._lever_gate_open() or game._tutorial_exit_ready():
		return fail("alarme deve liberar somente o portão")
	if not walk_to(3628,222,"escada do mercado") or not climb_to(118,true,"subida para segredo opcional"):
		return false
	if not jump_to(Vector2(3880,118),Vector2(4072,118),"travessia alta final"):
		return false
	if not secret(1) or not walk_to(4271.0,118.0,"telhado / escada para a rua") or not climb_to(300.0,false,"descida à praça"):
		return false
	if not cross_hazard(Stage.WATER_JETS[1],"jato da praça") or not walk_to(5170.0,300.0,"portão da praça") or not use_station(2) or game._tutorial_exit_ready():
		return fail("fonte deve liberar a aproximação, mas nunca a saída")
	if not cantina_intro() or not fight_boss() or not game._tutorial_exit_ready():
		return false
	var door := Stage.exit_door()
	if not walk_to(door.get_center().x,door.end.y,"conclusão na saída",true) or not game.stage_complete or not game.story_active or game.story_scene_id!="rescue":
		return fail("captura não abriu a cena de rendição")
	tick()
	button(JOY_BUTTON_START)
	return not game.story_active and game.f08_boss_captured

func route_alt() -> bool:
	# From an explicit post-cellar fixture, take the lower, non-jumping access
	# to the rooftop objective. The primary completion uses no state fixtures.
	game._restart_stage()
	game.hero_pos=Stage.checkpoint()
	game.grounded=true
	game.lever_states[0]=true
	if not walk_to(3698.0,300.0,"rota baixa / escada alternativa",false) or not climb_to(118.0,true,"rota baixa / subida"):
		return false
	return walk_to(3628,118,"descida ao mercado") and climb_to(222,false,"mercado") and use_station(1) and game._lever_gate_open()

func gallery_alternative() -> bool:
	# A separate starting fixture for the optional low route. Walk, climb
	# and collect with normal inputs; no objective or damage bypass.
	game._restart_stage()
	game.hero_pos=Vector2(1640,300)
	game.grounded=true
	game.lever_states[0]=true
	var before: int=game.medal_count
	return walk_to(1744,300,"galeria / acesso") and climb_to(506,false,"galeria / descida") and walk_to(2942,506,"galeria / explorar e combater") and game.medal_count>before and climb_to(300,true,"galeria / saída") and walk_to(Stage.checkpoint().x,300,"galeria / retorno") or fail("rota subterrânea alternativa inviável")

func respawn_proofs() -> bool:
	game._restart_stage()
	game._lose_life(true)
	for _frame in range(200):
		tick()
	if game.hero_pos.distance_to(Stage.RESPAWN)>2.0 or game.lives!=4 or game.checkpoint_active:
		return fail("queda antes do checkpoint não volta ao início")
	game.hero_pos=Stage.checkpoint()
	game.grounded=true
	game.lever_states[0]=true
	game._update_level_progress()
	if not game.checkpoint_active:
		return fail("fixture não ativou checkpoint")
	game._lose_life(true)
	for _frame in range(200):
		tick()
	return (game.hero_pos.distance_to(Stage.checkpoint())<2.0 and game.lives==3 and game.lever_states[0]) or fail("respawn perdeu missão ou ponto de retorno")

func locked_progress_proof() -> bool:
	# The fixture only shortens travel to the blocked entrance. Use normal
	# input to press against its collision; a locked status label is not proof.
	game._restart_stage()
	var gate := Stage.lever_gate()
	game.hero_pos=Vector2(gate.position.x-54.0,gate.end.y)
	game.grounded=true
	axis(JOY_AXIS_LEFT_X,1.0)
	for _frame in range(80):
		tick()
	axis(JOY_AXIS_LEFT_X,0.0)
	if game.hero_pos.x>=gate.position.x or game._lever_gate_open():
		return fail("atravessou portão antes da missão")
	var fountain := Stage.levers()[2]
	game.hero_pos=Vector2(fountain.x,fountain.y)
	game.grounded=true
	button(JOY_BUTTON_RIGHT_STICK)
	tick()
	if game.lever_states[2] or game._tutorial_exit_ready():
		return fail("fonte ativou sem resolver a pressão")
	var door := Stage.exit_door()
	game.hero_pos=Vector2(door.get_center().x,door.end.y)
	game.grounded=true
	tick()
	return not game.stage_complete or fail("saída liberada sem restabelecer a fonte")

func damage_proofs() -> bool:
	# Isolated hazard-contact fixture: the full route above never changes its clock.
	game._restart_stage()
	var jet: Dictionary=Stage.WATER_JETS[0]
	var position := Vector2(jet.x,jet.floor)
	game.hero_pos=position
	game.grounded=true
	game.hurt_grace=0.0
	game.hazard_clock=Hazards.WARN_AT+0.05-float(jet.offset)
	tick()
	if game.damage_taken_count!=0:
		return fail("aviso de jato causou dano prematuro")
	game.hazard_clock=Hazards.LIVE_AT+0.05-float(jet.offset)
	tick()
	if game.damage_taken_count!=1 or game.health!=2:
		return fail("jato ativo não causou um único dano")
	game._restart_stage()
	game.hero_pos=position
	game.grounded=true
	game.hurt_grace=0.0
	game.hazard_clock=Hazards.LIVE_AT+0.05-float(jet.offset)
	game.lever_states[0]=true
	tick()
	return game.damage_taken_count==0 and game.health==3 or fail("jato ainda causou dano depois de fechado")

func duel_coverage() -> bool:
	# Each assertion uses a deliberately isolated, labeled arena fixture.
	game._restart_stage()
	for i in range(3):
		game.lever_states[i]=true
	game.hero_pos=Vector2(5486,300)
	game.grounded=true
	game._update_level_progress()
	if not game.f08_boss_awake:
		return fail("fixture não acionou o chefe")
	button(JOY_BUTTON_START)
	axis(JOY_AXIS_LEFT_X,1.0)
	for _frame in range(80):
		tick()
	axis(JOY_AXIS_LEFT_X,0.0)
	if game.hero_pos.x>=Stage.ARENA_RIGHT.position.x or game.stage_complete:
		return fail("dá para passar pelo chefe sem enfrentá-lo")
	# Aimed shot crossing the cover line must be removed before its hit box
	# reaches the Chapolin. All coordinates derive from the same painted prop.
	var cover: Rect2=Stage.COVERS[1]
	var from:=Vector2(cover.end.x+22,cover.position.y+45)
	game.hero_pos=Vector2(cover.position.x-18,300)
	game.hurt_grace=0.0
	game.tripa_projectiles.clear()
	game.tripa_projectiles.append(Shots.projectile(from,300,-1,game.hero_pos.x,false))
	for _tick in range(35):
		game._tick_tripa_projectiles(DT)
	if not game.tripa_projectiles.is_empty() or game.health!=3:
		return fail("cobertura desenhada não bloqueou o projétil")
	# Fresh arena visit, real collection and Marreta input. No HP edits.
	game._restart_stage()
	for i in range(3):
		game.lever_states[i]=true
	game.hero_pos=Vector2(Stage.HAMMER.x,300)
	game.grounded=true
	tick()
	if not game.hammer_unlocked or not cantina_intro():
		return fail("marreta da praça não entrou no inventário")
	var boss: int=Stage.BOSS_SLOT
	var before: int=game.enemy_health[boss]
	for _frame in range(360):
		var gap: float=game.enemy_positions[boss].x-game.hero_pos.x
		axis(JOY_AXIS_LEFT_X,signf(gap) if absf(gap)>60.0 or float(game.facing)*gap<0.0 else 0.0)
		if absf(gap)<=66.0 and float(game.facing)*gap>0.0 and game.grounded:
			button(JOY_BUTTON_Y)
		tick()
		if game.enemy_health[boss]<before:
			break
	if game.enemy_health[boss]!=before-2:
		return fail("marreta não acertou 2 pontos de dano no chefe")
	game.respawn_point=Stage.checkpoint()
	game.checkpoint_active=true
	game._lose_life(true)
	for _frame in range(200):
		tick()
	if game.hero_pos.distance_to(Stage.checkpoint())>2.0 or game.enemy_health[boss]!=Stage.BOSS_HP or game.f08_boss_awake or not game.lever_states[2] or not game.hammer_unlocked:
		return fail("morte no duelo não resetou só o chefe")
	if not walk_to(Stage.BOSS_TRIGGER_X+25.0,300.0,"reentrada após derrota") or game.story_active or not game.f08_boss_awake:
		return fail("duelo não rearmou após derrota")
	return true

func file_signature(path: String) -> Array:
	return [true,FileAccess.get_sha256(path)] if FileAccess.file_exists(path) else [false,""]

func street_story_proof() -> bool:
	var origin: float=game.f08_street_furthest
	for _i in range(150):
		tick()
	if not is_equal_approx(game.f08_street_furthest,origin) or not is_zero_approx(Stage.street_progress(origin)):
		return fail("a correria começou antes de o jogador sair do ponto inicial")
	if not walk_to(504.0,300.0,"rua em alerta"):
		return false
	var advanced: float=game.f08_street_furthest
	if Stage.street_progress(advanced)<=0.1 or Stage.street_progress(advanced)>=1.0 or game.damage_taken_count!=0:
		return fail("ambientação não acompanhou o avanço ou criou dano")
	if not walk_to(178.0,300.0,"retorno pela rua"):
		return false
	if game.f08_street_furthest<advanced or game.f08_street_furthest>advanced+24.0:
		return fail("a perseguição de fundo voltou para trás")
	game._restart_stage()
	return is_equal_approx(game.f08_street_furthest,Stage.RESPAWN.x)

func _run() -> void:
	game=(load("res://scenes/main.tscn") as PackedScene).instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game.sound_enabled=false
	var saves: Dictionary = {}
	for suffix in ["",".bak",".tmp"]:
		var path: String=game.SAVE_PATH+suffix
		saves[path]=file_signature(path)
	open_from_real_selector()
	var gate_ok: bool=game.stage_data.number==8 and game.test_run and street_story_proof()
	var passed: bool=gate_ok and route()
	var result := "Tripa capturado=%s • missão=%s • saltos=%d • checkpoint=%s • CH=%d • vidas=%d • corações=%d • dano=%d • ticks=%d" % [game.f08_boss_captured,game.lever_states,roof_jumps,game.checkpoint_active,game.medal_count,game.lives,game.health,game.damage_taken_count,ticks]
	if passed:
		passed=roof_jumps>=8 and game.checkpoint_active and game.medal_count>0 and game.secret_count==2 and route_alt() and gallery_alternative() and respawn_proofs() and damage_proofs() and locked_progress_proof() and duel_coverage()
	game.queue_free()
	await process_frame
	for path in saves:
		passed=passed and file_signature(path)==saves[path]
	print("CA-F08-RUN: ","OK" if passed else "FALHA"," ",result)
	quit(0 if passed else 1)
