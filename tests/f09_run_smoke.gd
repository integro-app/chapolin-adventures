extends SceneTree
const ContextDriver=preload("res://tests/ca16_context_test_driver.gd")

# Real scene and normal input path: keyboard to open the stage selector,
# gamepad events to move, jump, crouch and interact.
const Stage = preload("res://scripts/stage_f09.gd")
const Selector = preload("res://scripts/stage_selector.gd")
const DT := 1.0/60.0
var game
var ticks := 0
var label := "seletor"
var attack_tick := -100
var jumps := 0
var saw_crawl := false
var saw_rope := false

func _initialize() -> void:
	call_deferred("_run")

func tick() -> void:
	game._physics_process(DT)
	ticks+=1

func key(code: int) -> void:
	var e := InputEventKey.new()
	e.keycode=code
	e.pressed=true
	game._input(e)

func axis(control: int,value: float) -> void:
	var e := InputEventJoypadMotion.new()
	e.axis=control
	e.axis_value=value
	game._input(e)

func button(control: int,pressed := true) -> void:
	var e := InputEventJoypadButton.new()
	e.button_index=control
	e.pressed=pressed
	game._input(e)

func stop() -> void:
	axis(JOY_AXIS_LEFT_X,0.0)
	axis(JOY_AXIS_LEFT_Y,0.0)
	button(JOY_BUTTON_LEFT_SHOULDER,false)

func fail(detail: String) -> bool:
	print("F09RUN: ",label,": ",detail," • posição=",game.hero_pos," • chão=",game.grounded," • corda=",game.swinging," • checkpoint=",game.checkpoint_active," • objetivos=",game.lever_states," • vidas=",game.lives)
	return false

func combat_if_close(direction: float) -> void:
	if not game.grounded or ticks-attack_tick<16 or game._nearby_lever_index()>=0:
		return
	for i in range(game.enemy_positions.size()):
		if not game.enemy_active[i]:
			continue
		var offset: Vector2=game.enemy_positions[i]-game.hero_pos
		if absf(offset.y)>22.0 or absf(offset.x)>59.0 or offset.x*direction<0.0 or float(game.facing)*offset.x<0.0:
			continue
		button(JOY_BUTTON_X)
		button(JOY_BUTTON_X,false)
		attack_tick=ticks
		return

func go(point: Vector2,context: String,finish := false,crouch := false) -> bool:
	label=context
	var initial_lives: int=game.lives
	for _frame in range(2000):
		if finish and game.stage_complete:
			stop()
			return true
		var ahead: float=point.x-game.hero_pos.x
		if game.grounded and absf(ahead)<=7.0 and absf(game.hero_pos.y-point.y)<2.0:
			stop()
			return true
		var direction := signf(ahead) if absf(ahead)>3.0 else 0.0
		axis(JOY_AXIS_LEFT_X,direction)
		axis(JOY_AXIS_LEFT_Y,1.0 if crouch or game.ledge_hanging else 0.0)
		if direction!=0.0 and not crouch:
			combat_if_close(direction)
		tick()
		saw_crawl=saw_crawl or game.crawling
		if game.game_over or game.lives<initial_lives:
			break
	stop()
	return fail("não chegou a %s" % point)

func climb(y: float,up: bool,context: String) -> bool:
	label=context
	axis(JOY_AXIS_LEFT_X,0.0)
	axis(JOY_AXIS_LEFT_Y,-1.0 if up else 1.0)
	var attached := false
	for _frame in range(500):
		tick()
		attached=attached or game.climbing
		if not game.climbing and game.grounded and absf(game.hero_pos.y-y)<2.0:
			stop()
			return attached or fail("atingiu o piso sem tocar na escada")
	stop()
	return fail("não alcançou nível %.0f pela escada" % y)

func jump(takeoff: Vector2,target: Vector2,context: String,approach_frames := 8) -> bool:
	if not go(takeoff,context+" / aproximação"):
		return false
	var direction := signf(target.x-takeoff.x)
	button(JOY_BUTTON_LEFT_SHOULDER)
	axis(JOY_AXIS_LEFT_X,direction)
	for _frame in range(approach_frames):
		tick()
	button(JOY_BUTTON_A)
	var rose := false
	for _frame in range(250):
		if game.ledge_hanging:
			button(JOY_BUTTON_A)
		var gap: float=target.x-game.hero_pos.x
		axis(JOY_AXIS_LEFT_X,direction if gap*direction>7 else 0.0)
		tick()
		rose=rose or game.hero_pos.y<takeoff.y-12.0
		if rose and game.grounded and absf(game.hero_pos.y-target.y)<2.0 and absf(gap)<36.0:
			stop()
			button(JOY_BUTTON_A,false)
			jumps+=1
			return true
		if game.hero_pos.y>maxf(target.y,takeoff.y)+100.0:
			break
	stop()
	button(JOY_BUTTON_A,false)
	return fail("salto não alcançou %s" % target)

func use_station(index: int,context: String) -> bool:
	var p: Vector3=Stage.levers()[index]
	if not go(Vector2(p.x,p.y),context):
		return false
	if not ContextDriver.position_for(game,index,tick):
		return fail("posição de AÇÃO não alcançada")
	button(JOY_BUTTON_RIGHT_STICK)
	for frame in range(150):
		if not game._context_action_active():break
		tick()
	return game.lever_states[index] or fail("estação não marcou conclusão")

func push_onto_plate(index: int) -> bool:
	label="acionar a placa com o apoio"
	var plate := Stage.pressure_plates()[index]
	var block: Rect2=game.crates[index]
	var direction:=signf(plate.get_center().x-block.get_center().x)
	var start_x:=block.position.x-60.0 if direction>0.0 else block.end.x+60.0
	if not go(Vector2(start_x,block.end.y),label+" / aproximação"):
		return false
	for _frame in range(700):
		axis(JOY_AXIS_LEFT_X,direction)
		tick()
		if game.puzzle_gate_open:
			stop()
			return (block.position.distance_to(game.crates[index].position)>30.0 and game._is_plate_pressed()) or fail("placa acionada sem apoio real")
	stop()
	return fail("caixa não alcançou a placa")

func skip_story() -> void:
	if game.story_active:
		button(JOY_BUTTON_START)
		tick()

func open_stage() -> bool:
	key(KEY_F2)
	game._pointer_pressed(Selector.NEXT.get_center(),1)
	game._pointer_pressed(game.phase_selector.stage_rect(0).get_center(),1)
	return game.stage_data.number==9 and game.test_run and game.hero_pos==Stage.RESPAWN

func signature(path: String) -> Array:
	return [true,FileAccess.get_sha256(path)] if FileAccess.file_exists(path) else [false,""]

func cross_roof_rope() -> bool:
	if not go(Vector2(3408,300),"escada do primeiro telhado") or not climb(150.0,true,"subida ao telhado"):
		return false
	if not go(Vector2(3895,150),"beiral da corda"):
		return false
	label="corda entre os dois telhados"
	button(JOY_BUTTON_LEFT_SHOULDER)
	var launched := false
	var aired := false
	var caught := false
	for _frame in range(420):
		axis(JOY_AXIS_LEFT_X,1.0 if game.hero_pos.x<4180.0 else 0.0)
		if not launched and game.hero_pos.x>3952.0:
			launched=true # the cape steps from the ledge and grabs the rope in midair
		if game.swinging:
			caught=true
			axis(JOY_AXIS_LEFT_Y,-1.0 if game.hero_pos.y>164.0 else 0.0)
			if game.hero_pos.x>=4044.0 and game.hero_pos.y<=178.0 and game.rope_angular_velocity>0.45:
				button(JOY_BUTTON_A)
				aired=true
				axis(JOY_AXIS_LEFT_Y,0.0)
		elif game.ledge_hanging and caught:
			button(JOY_BUTTON_A)
		tick()
		if aired and game.grounded and game.hero_pos.x>4095.0 and (absf(game.hero_pos.y-120.0)<2.0 or absf(game.hero_pos.y-219.0)<2.0):
			stop()
			button(JOY_BUTTON_A,false)
			saw_rope=caught
			jumps+=1
			if absf(game.hero_pos.y-219.0)<2.0:
				return go(Vector2(4234,219),"varanda de recepção da corda") and climb(120.0,true,"escada da varanda ao telhado")
			return true
		if launched and game.hero_pos.y>240.0:
			break
	stop()
	button(JOY_BUTTON_A,false)
	return fail("corda não permitiu a travessia; agarrada=%s, soltou=%s" % [caught,aired])

func route() -> bool:
	if not game.story_active or game.story_scene_id!="intro" or game.story_pages[0].speaker!="MORADORA":
		return fail("falta abertura contextual da Moradora")
	skip_story()
	if game._tutorial_exit_ready() or game.checkpoint_active or game.puzzle_gate_open:
		return fail("estado inicial já liberou a fase")
	if not go(Vector2(1078,300),"corredor com goteira"):
		return false
	if not go(Vector2(1299,300),"rastejo sob o armário baixo",false,true) or not saw_crawl:
		return fail("a passagem baixa não foi vencida com rastejo")
	if not go(Vector2(1711,300),"acesso à galeria") or not climb(500.0,false,"descida à galeria"):
		return false
	if not push_onto_plate(0):
		return false
	var plate_exit := Stage.pressure_plates()[0].end.x+33.0
	if not jump(game.hero_pos,Vector2(plate_exit,500),"salto sobre a caixa",0):
		return false
	if not jump(Vector2(2540,500),Vector2(2588,482),"subida ao cavalete",0):
		return false
	if not jump(Vector2(2588,482),Vector2(2655,422),"subida ao armário",0) or not use_station(0,"válvula alta da galeria"):
		return false
	if game.checkpoint_active or game._tutorial_exit_ready():
		return fail("a válvula não deve encerrar a fase ou ativar checkpoint remotamente")
	if not go(Vector2(3053,500),"escada de retorno") or not climb(300.0,true,"retorno à rua"):
		return false
	if not go(Stage.checkpoint(),"ponto seguro") or not game.checkpoint_active or game.respawn_point!=Stage.checkpoint():
		return fail("ponto seguro não foi registrado")
	if not cross_roof_rope():
		return false
	if not climb_repair() or game._tutorial_exit_ready():
		return fail("reparo deve abrir a vistoria, não encerrar a fase")
	if not go(Vector2(4698,120),"escada do telhado à rua") or not climb(300.0,false,"descida para vistoria"):
		return false
	if not use_station(2,"vistoria com o senhorio") or not game._tutorial_exit_ready():
		return fail("vistoria não liberou a saída")
	var door := Stage.exit_door()
	if not go(Vector2(door.get_center().x,door.end.y),"saída da casa",true) or not game.stage_complete or not game.story_active or game.story_scene_id!="rescue":
		return fail("saída não exibiu a resolução narrativa")
	skip_story()
	return game.stage_result_recorded and game.stage_records.has(Stage.metadata().id) and not game.story_active or fail("resultado não foi registrado")

func climb_repair() -> bool:
	return jump(Vector2(4335,120),Vector2(4430,82),"primeiro patamar do sótão",0) and jump(Vector2(4460,82),Vector2(4550,40),"patamar do reparo",0) and use_station(1,"reparo alto do telhado")

func alternate_roof_proof() -> bool:
	# Shorten only the already validated opening; keep true inputs through
	# the entire alternate ascent and real interact input at the repair.
	game._restart_stage()
	skip_story()
	game.hero_pos=Stage.checkpoint()
	game.grounded=true
	game.puzzle_gate_open=true
	game.lever_states[0]=true
	return go(Vector2(4320,300),"rota alternativa / rua") and climb(120.0,true,"rota alternativa / escada") and climb_repair() or fail("rota à escada elimina uma recuperação segura")

func nano_secret_proof() -> bool:
	# Reproduce the optional niche only, starting on its roof tile. No
	# fabricated charge or item state: collect, shrink, cross, grow, strike.
	game._restart_stage()
	skip_story()
	var dose := Stage.nano_pickups()[0]
	game.hero_pos=Vector2(dose.x-32.0,120)
	game.grounded=true
	if not go(Vector2(dose.x,120),"segredo / coleta da Nanicolina") or game.nano_charges<=0:
		return fail("cápsula real não se tornou disponível")
	button(JOY_BUTTON_RIGHT_SHOULDER)
	if game.ability_animation_state!="nano":
		return fail("botão da Nanicolina não iniciou a animação de beber")
	for _frame in range(160):
		tick()
		if game._nano_active() and not game._nano_shrinking():
			break
	if not game._nano_active():
		return fail("bebeu a Nanicolina sem transformação")
	var hatch: Rect2=Stage.NANO_HATCH
	if not go(Vector2(hatch.end.x+52.0,120),"segredo / túnel baixo") or not game._nano_active():
		return fail("túnel não é alcançável com o efeito ativo")
	for _frame in range(840):
		tick()
		if not game._nano_active():
			break
	if game._nano_active() or not game.grounded:
		return fail("não voltou ao tamanho normal em piso livre")
	var wall := Stage.fragile_walls()[0]
	if not go(Vector2(wall.position.x-52.0,120),"segredo / veneziana escondida"):
		return false
	for _attempt in range(4):
		if game.fragile_broken[0]:
			break
		button(JOY_BUTTON_X)
		button(JOY_BUTTON_X,false)
		for _frame in range(40):
			tick()
	if not game.fragile_broken[0]:
		return fail("veneziana não quebrou com golpes comuns")
	var secret := Stage.secret_rewards()[0]
	if not go(Vector2(secret.x,120),"segredo / sanduíche"):
		return false
	for _frame in range(90):
		tick()
	if game.secret_count!=1 or not game.secret_collected[0]:
		return fail("recompensa do nicho não entrou")
	if not go(Vector2(secret.x+30.0,120),"segredo / sair") or not go(Vector2(secret.x,120),"segredo / revisita"):
		return false
	return game.secret_count==1 or fail("segredo recompensado duas vezes")

func platform_proof() -> bool:
	# Isolated approach on the left endpoint; board and leave through the
	# normal input path while the platform moves under the actor's feet.
	game._restart_stage()
	skip_story()
	var spec: Dictionary=Stage.moving_platforms()[0]
	var y:=float(spec.y)
	game.hero_pos=Vector2(float(spec.min_x)-47.0,y)
	game.grounded=true
	if not go(Vector2(float(spec.min_x)+17.0,y),"estrado / embarque"):
		return false
	var before: float=game.hero_pos.x
	var reached := false
	for _frame in range(190):
		tick()
		if not game.grounded or absf(game.hero_pos.y-y)>2.0:
			return fail("estrado perdeu o passageiro durante a travessia")
		if game.moving_platform_rects[0].position.x>=float(spec.max_x)-0.9:
			reached=true
			break
	if not reached or game.hero_pos.x<before+39.0:
		return fail("estrado não carregou o passageiro até a outra ponta")
	return go(Vector2(4886,y),"estrado / saída no beiral") or fail("não desembarcou do estrado")

func special_tools_proof() -> bool:
	# Short combat fixtures to keep the mission route separate. Both tools
	# are physically collected before calling the real buttons.
	game._restart_stage()
	skip_story()
	var h: Vector3=Stage.combat_pickups()[0]
	game.hero_pos=Vector2(h.x+13.0,500)
	game.grounded=true
	tick()
	if not game.hammer_unlocked:
		return fail("marreta física não entrou no inventário")
	game.facing=1
	game.enemy_positions[1]=game.hero_pos+Vector2(39,0)
	var initial_hp: int=game.enemy_health[1]
	button(JOY_BUTTON_Y)
	for _frame in range(210):
		tick()
		if game.enemy_health[1]<initial_hp:
			break
	if game.enemy_health[1]!=maxi(0,initial_hp-2):
		return fail("marreta não causou o dano previsto")
	game._restart_stage()
	skip_story()
	var horn: Vector3=Stage.combat_pickups()[1]
	game.hero_pos=Vector2(horn.x,150)
	game.grounded=true
	tick()
	if not game.horn_unlocked or game.horn_charges<=0:
		return fail("corneta física não entrou no inventário")
	var charges: int=game.horn_charges
	game.hero_pos=Vector2(5076,300)
	game.grounded=true
	game.facing=1
	game.enemy_positions[2]=Vector2(5158,300)
	var before_hp: int=game.enemy_health[2]
	button(JOY_BUTTON_B)
	for _frame in range(100):
		tick()
		if game.horn_charges<charges:
			return (game.enemy_stun[2]>0.0 and game.enemy_active[2] and game.enemy_health[2]==before_hp) or fail("corneta deve atordoar sem eliminar ou dar dano")
	return fail("corneta não disparou")

func respawn_proof() -> bool:
	# Separate scenarios deliberately place the player at the expected
	# checkpoint after verifying ordinary input acquisition in route().
	game._restart_stage()
	skip_story()
	var lives: int=game.lives
	game._lose_life(true)
	for _frame in range(195):
		tick()
	if game.lives!=lives-1 or not game.hero_pos.is_equal_approx(Stage.RESPAWN) or game.checkpoint_active:
		return fail("queda antes do checkpoint não voltou ao começo")
	if not go(Vector2(310,300),"coleta antes da prova de respawn") or game.medal_count<1:
		return fail("prova de respawn sem item coletado")
	var medal_counter: int=game.medal_count
	var medal_flags: Array=game.medal_collected.duplicate()
	game.puzzle_gate_open=true
	game.lever_states[0]=true
	game.hero_pos=Stage.checkpoint()
	game.grounded=true
	game._update_level_progress()
	game._lose_life(true)
	for _frame in range(205):
		tick()
	if not game.hero_pos.is_equal_approx(Stage.checkpoint()) or game.lives!=lives-2 or not game.lever_states[0] or not game.puzzle_gate_open or game.medal_count!=medal_counter or game.medal_collected!=medal_flags:
		return fail("respawn pós-checkpoint perdeu a posição, missão ou pontuação")
	return true

func _run() -> void:
	game=(load("res://scenes/main.tscn") as PackedScene).instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game.sound_enabled=false
	var before: Dictionary={}
	for suffix in ["",".bak",".tmp"]:
		var path: String=game.SAVE_PATH+suffix
		before[path]=signature(path)
	var ok: bool=open_stage() and route()
	var result := "flags=%s • CH=%d • segredos=%d • vidas=%d • corações=%d • danos=%d • checkpoint=%s • saltos=%d • rastejo=%s • corda=%s • ticks=%d" % [game.lever_states,game.medal_count,game.secret_count,game.lives,game.health,game.damage_taken_count,game.checkpoint_active,jumps,saw_crawl,saw_rope,ticks]
	ok=ok and respawn_proof() and alternate_roof_proof() and nano_secret_proof() and platform_proof() and special_tools_proof()
	game.queue_free()
	await process_frame
	for path in before:
		ok=ok and signature(path)==before[path]
	print("CA-F09-RUN: ","OK" if ok else "FALHA"," ",result)
	if ok:
		print("F09 QA adicional: respawn mantém CH e missão; rota pela escada; Nanicolina, segredo único, estrado, marreta com dano e corneta com atordoamento.")
	quit(0 if ok else 1)
