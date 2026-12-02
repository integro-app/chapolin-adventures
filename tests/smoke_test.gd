extends SceneTree

const Stage = preload("res://scripts/stage_test.gd")
const RopePhysics = preload("res://scripts/rope_physics.gd")
const TutorialCast = preload("res://scripts/tutorial_cast.gd")
const CheckpointLove = preload("res://scripts/checkpoint_love.gd")
const FinalEnvironment = preload("res://scripts/final_environment.gd")
const PremiumTiles = preload("res://scripts/premium_tiles.gd")
const PremiumParallax = preload("res://scripts/premium_parallax.gd")
const PremiumLighting = preload("res://scripts/premium_lighting.gd")
const PremiumVfx = preload("res://scripts/premium_vfx.gd")
const PremiumEnemies = preload("res://scripts/premium_enemies.gd")
const PremiumHazards = preload("res://scripts/premium_hazards.gd")
const PremiumHud = preload("res://scripts/premium_hud.gd")
const AnimCatalog = preload("res://scripts/animation_catalog.gd")
const Feedback = preload("res://scripts/game_feedback.gd")
const CombatProfiles = preload("res://scripts/combat_profiles.gd")
const Progression = preload("res://scripts/progression.gd")
const RegressionGuard = preload("res://scripts/regression_guard.gd")
const CombatGeometry = preload("res://scripts/combat_geometry.gd")
const CharacterScale = preload("res://scripts/character_scale.gd")
const ItemProfiles = preload("res://scripts/item_profiles.gd")
const BossDirector = preload("res://scripts/boss_director.gd")
const TripaAI = preload("res://scripts/tripa_seca_ai.gd")
const TripaFrames = preload("res://scripts/tripa_seca_frames.gd")
const TripaShots = preload("res://scripts/tripa_seca_shots.gd")

var failures: Array[String] = []

func _init() -> void:
	_check_stage()
	_check_tutorial_layout()
	_check_studio_art()
	_check_final_environment()
	_check_modern_retro_environment()
	_check_premium_tiles()
	_check_premium_parallax()
	_check_premium_lighting()
	_check_premium_vfx()
	_check_premium_enemies()
	_check_premium_hazards()
	_check_hazard_render_bounds()
	_check_premium_hud()
	_check_combat()
	_check_combat_geometry()
	_check_official_rules()
	_check_boss_director()
	_check_progression()
	_check_assets()
	_check_animation_catalog()
	_check_checkpoint_love()
	_check_tripa_locomotion()
	_check_tripa_frame_rendering()
	_check_tripa_projectiles()
	_check_ground_combo_animation()
	_check_hammer_special_animation()
	_check_horn_animation()
	_check_nanicolina_animation()
	_check_nano_shrink_animation()
	_check_nano_grow_animation()
	_check_sandwich_animation()
	_check_hero_hurt_animation()
	_check_throw_animation()
	_check_defeat_animation()
	_check_get_up_animation()
	_check_ledge_hang_animation()
	_check_ledge_climb_animation()
	_check_ledge_capture()
	_check_crouch_animation()
	_check_crawl_animation()
	_check_landing_animation()
	_check_fall_animation()
	_check_run_start_animation()
	_check_run_stop_animation()
	_check_push_animation()
	_check_ladder_animation()
	_check_ladder_exit_animation()
	_check_ladder_enter_animation()
	_check_rope_animation()
	_check_rope_physics()
	_check_feedback_limits()
	_check_centered_camera_and_combat_notice()
	_check_vertical_camera()

	if failures.is_empty():
		print("CHAPOLIN_SMOKE_OK")
		quit(0)
		return

	for failure in failures:
		push_error("CHAPOLIN_SMOKE_FAIL: %s" % failure)
	quit(1)

func _expect(condition: bool, message: String) -> void:
	if not condition:
		failures.append(message)

func _check_stage() -> void:
	var meta: Dictionary = Stage.metadata()
	_expect(String(meta.get("id", "")).length() > 0, "stage id ausente")
	_expect(String(meta.get("world_id", "")).length() > 0, "world id ausente")
	_expect(Stage.sections().size() == 4, "prologo deve manter quatro atos")
	_expect(Stage.crates().size() == 3, "baseline de 3 caixas alterada")
	_expect(Stage.pressure_plates().size() >= 1, "placa de pressao ausente")
	_expect(Stage.golden_hearts().size() >= 10, "coracoes dourados abaixo da baseline")
	_expect(Stage.puzzle_gates().size() >= 1, "grade de puzzle ausente")
	_expect(Stage.levers().size() >= 2, "alavancas obrigatorias ausentes")
	_expect(Stage.moving_platforms().size() >= 2, "plataformas moveis ausentes")
	_expect(Stage.ropes().size() >= 2, "cordas abaixo da baseline")
	_expect(Stage.ladders().size() >= 4, "escadas abaixo da baseline")
	_expect(Stage.ledge_grab_points().size() >= 2, "agarras de borda ausentes")
	_expect(Stage.enemy_patrols().size() == Stage.enemy_types().size(), "tipos de inimigo nao correspondem as patrulhas")

func _check_combat() -> void:
	var tripa: Dictionary = CombatProfiles.enemy("tripa_seca")
	_expect(int(tripa.get("max_health", 0)) >= 5, "Tripa Seca sem vida de duelo")
	_expect(String(tripa.get("actor_id", "")) == "ramon_valdes", "Tripa Seca deve usar escala oficial de Ramon Valdes")
	_expect(float(tripa.get("attack_windup", 0.0)) > 0.0, "ataque do Tripa sem telegraph")
	_expect(float(tripa.get("post_attack_recovery", 0.0)) > 0.0, "Tripa sem recuperacao pos-ataque")
	_expect(float(tripa.get("horn_resistance", 0.0)) > 0.0, "resistencia a Corneta invalida")

	for attack in ["attack_1", "attack_2", "attack_3", "air_attack", "hammer"]:
		var profile: Dictionary = CombatProfiles.hero_attack(attack)
		_expect(int(profile.get("damage", 0)) > 0, "%s sem dano" % attack)
		_expect(float(profile.get("reach", 0.0)) > 0.0, "%s sem alcance" % attack)

func _check_combat_geometry() -> void:
	var hero := CombatGeometry.hurtbox(Vector2(100.0, 300.0), 11.0, 101.0)
	var hit_right := CombatGeometry.melee_hitbox(Vector2(100.0, 300.0), 1, 70.0, 54.0, 4.0, 12.0)
	var target_right := CombatGeometry.hurtbox(Vector2(145.0, 300.0), 15.0, 115.0)
	var target_left := CombatGeometry.hurtbox(Vector2(55.0, 300.0), 15.0, 115.0)
	_expect(hero.size.x > 0.0 and hero.size.y > 0.0, "hurtbox do heroi invalida")
	_expect(CombatGeometry.overlaps(hit_right, target_right), "hitbox frontal deveria atingir alvo a direita")
	_expect(not CombatGeometry.overlaps(hit_right, target_left), "hitbox frontal nao deveria atingir alvo atras")

func _check_official_rules() -> void:
	var scale_errors: Array[String] = CharacterScale.validate()
	_expect(scale_errors.is_empty(), "escala oficial dos atores invalida")
	_expect(absf(CharacterScale.meters("chapolin") - 1.55) < 0.001, "Chapolin deve manter 1,55 m")
	_expect(absf(CharacterScale.meters("ramon_valdes") - 1.77) < 0.001, "Ramon deve manter 1,77 m")
	var calibrated_ramon: float = CharacterScale.calibrated_pixels_for_actor("ramon_valdes", 101.0)
	var calibrated_ruben: float = CharacterScale.calibrated_pixels_for_actor("ruben_aguirre", 101.0)
	_expect(absf(calibrated_ramon / CharacterScale.pixels_for_actor("ramon_valdes", 101.0) - 1.77 / 1.95) < 0.001, "Tripa: reducao visual proporcional")
	_expect(absf(calibrated_ruben - CharacterScale.pixels_for_actor("ramon_valdes", 101.0)) < 0.001, "Ruben: manter antiga altura visual do Tripa")
	_expect(absf(calibrated_ramon / calibrated_ruben - 1.77 / 1.95) < 0.001, "escala relativa entre atores alterada")
	_expect(ItemProfiles.golden_hearts_per_life() == 100, "100 coracoes dourados devem conceder uma vida")
	_expect(ItemProfiles.heal_amount("sandwich_common", 1, 3) == 2, "sanduiche comum deve curar um coracao")
	_expect(ItemProfiles.heal_amount("sandwich_rare", 1, 3) == 3, "sanduiche raro deve restaurar toda a energia")
	var hammer: Dictionary = ItemProfiles.profile("hammer")
	_expect(int(hammer.get("shield_hits", 0)) == 1, "Marreta deve absorver exatamente um dano")
	var horn: Dictionary = ItemProfiles.profile("horn")
	_expect(int(horn.get("max_charges", 0)) == 3, "cargas da Corneta divergiram da baseline")
	var nano: Dictionary = ItemProfiles.profile("nanicolina")
	_expect(absf(float(nano.get("duration_seconds", 0.0)) - 9.0) < 0.001, "duracao da Nanicolina divergente")

func _check_boss_director() -> void:
	_expect(BossDirector.phase_from_thresholds(5, 5, [0.40]) == 1, "fase inicial de duelo invalida")
	_expect(BossDirector.phase_from_thresholds(2, 5, [0.40]) == 2, "segunda fase deveria iniciar em 40%")
	_expect(BossDirector.phase_changed(1, 2), "transicao de fase deveria ser detectada")
	var camera_x := BossDirector.duel_camera_x(900.0, 980.0, 640.0, Stage.WORLD_WIDTH)
	_expect(camera_x >= 0.0 and camera_x <= Stage.WORLD_WIDTH - 640.0, "camera de duelo fora dos limites")

func _check_progression() -> void:
	var perfect: Dictionary = Progression.evaluate({
		"medals": 6,
		"medals_total": 6,
		"enemies": 3,
		"enemies_total": 3,
		"secrets": 2,
		"secrets_total": 2,
		"perfect_health": true,
		"time_seconds": 100.0,
		"damage_taken": 0,
		"lives_lost": 0
	})
	_expect(String(perfect.get("rank", "")) == "S", "resultado perfeito deveria ser rank S")

	var record: Dictionary = Progression.merge_record({}, perfect)
	_expect(int(record.get("clears", 0)) == 1, "primeiro clear nao registrado")
	_expect(String(record.get("best_rank", "")) == "S", "melhor rank nao registrado")
	_expect(absf(float(record.get("best_time_seconds", 0.0)) - 100.0) < 0.01, "melhor tempo nao registrado")

func _check_assets() -> void:
	var errors: Array[String] = RegressionGuard.validate(Stage, Stage.enemy_types())
	for error in errors:
		failures.append(error)

func _check_animation_catalog() -> void:
	for state in AnimCatalog.chapolin_states():
		var spec: Dictionary = AnimCatalog.chapolin_spec(String(state))
		_expect(AnimCatalog.valid_spec(spec), "catalogo Chapolin invalido: %s" % state)
		_expect(AnimCatalog.frame_at(spec, 0.0) == int(spec["first"]), "quadro inicial incorreto: %s" % state)
		_expect(AnimCatalog.frame_at(spec, 2.0, 0.2) == int(spec["first"]) + int(spec["frames"]) - 1, "quadro final incorreto: %s" % state)
		var path := String(spec["path"])
		if ResourceLoader.exists(path):
			_expect(AnimCatalog.valid_texture(load(path) as Texture2D, spec), "atlas Chapolin invalido: %s" % state)
	for kind in AnimCatalog.enemy_kinds():
		for state in AnimCatalog.enemy_states(String(kind)):
			var spec: Dictionary = AnimCatalog.enemy_spec(String(kind), String(state))
			_expect(AnimCatalog.valid_spec(spec), "catalogo inimigo invalido: %s/%s" % [kind, state])
			if ResourceLoader.exists(String(spec["path"])):
				_expect(AnimCatalog.valid_texture(load(String(spec["path"])) as Texture2D, spec), "atlas inimigo invalido: %s/%s" % [kind, state])
	_expect(not AnimCatalog.valid_spec({"frames": 9, "first": 0, "atlas_frames": 8, "fps": 8}), "atlas fora dos limites aceito")

func _check_feedback_limits() -> void:
	var fx = Feedback.new()
	for i in range(100):
		fx.burst(Vector2.ZERO, "checkpoint", "TESTE")
	_expect(fx.sparks.size() <= Feedback.PARTICLE_LIMIT, "particulas ultrapassaram limite")
	_expect(fx.labels.size() <= Feedback.LABEL_LIMIT, "legendas ultrapassaram limite")
	fx.tick(2.0)
	_expect(fx.sparks.is_empty() and fx.labels.is_empty(), "efeitos expirados nao removidos")
	for i in range(100):
		fx.footstep(Vector2.ZERO, 290.0, 0.1)
	_expect(fx.sparks.size() <= Feedback.TRAIL_LIMIT, "poeira de corrida ultrapassou limite")
	fx.reset()
	_expect(fx.sparks.is_empty() and fx.labels.is_empty(), "reset de efeitos incompleto")

func _check_crouch_animation() -> void:
	var spec: Dictionary = AnimCatalog.chapolin_spec("crouch")
	_expect(int(spec["frames"]) == 8 and int(spec["atlas_frames"]) == 8, "agachamento deve ter oito quadros")
	var path := String(spec["path"])
	_expect(ResourceLoader.exists(path), "atlas aprovado de agachamento ausente")
	if ResourceLoader.exists(path):
		var tex := load(path) as Texture2D
		_expect(AnimCatalog.valid_texture(tex, spec), "atlas de agachamento invalido")
		if tex != null:
			_expect(tex.get_width() == 448 and tex.get_height() == 104, "celulas do agachamento devem ter 56x104")
	_expect(AnimCatalog.crouch_frame(0.0, true, false, 0.0) == 0, "entrada de agachamento invalida")
	_expect(AnimCatalog.crouch_frame(0.6, true, false, 0.0) == 3, "transicao de agachamento invalida")
	for i in range(100):
		var frame := AnimCatalog.crouch_frame(1.0, true, true, float(i) * 0.1)
		_expect(frame == 4 or frame == 5, "agachamento mantido nao pode levantar o heroi")
	_expect(AnimCatalog.crouch_frame(0.8, false, true, 0.0) == 5, "inicio de saida invalido")
	_expect(AnimCatalog.crouch_frame(0.5, false, true, 0.0) == 6, "saida de agachamento invalida")
	_expect(AnimCatalog.crouch_frame(0.1, false, true, 0.0) == 7, "fim de saida invalido")
	_expect(AnimCatalog.crouch_frame(0.3, false, false, 0.0) <= 2, "toque curto deve retornar sem saltar para a pose profunda")

func _check_landing_animation() -> void:
	var approach: Dictionary = AnimCatalog.chapolin_spec("land_approach")
	var impact: Dictionary = AnimCatalog.chapolin_spec("land")
	_expect(int(approach["first"]) == 0 and int(approach["frames"]) == 2, "aproximacao deve usar dois quadros aereos")
	_expect(int(impact["first"]) == 2 and int(impact["frames"]) == 6, "pouso deve usar seis quadros no solo")
	_expect(AnimCatalog.landing_approach_frame(25.0) == 0 and AnimCatalog.landing_approach_frame(5.0) == 1, "aproximacao fora de ordem")
	_expect(AnimCatalog.frame_at(impact, 0.0, 0.24) == 2, "pouso deve iniciar no contato")
	_expect(AnimCatalog.frame_at(impact, 0.24, 0.24) == 7, "pouso deve terminar na pose final")
	_expect(AnimCatalog.frame_at(impact, 1.0, 0.24) == 7, "pouso nao pode repetir")
	var path := String(impact["path"])
	_expect(ResourceLoader.exists(path), "atlas aprovado de aterrissagem ausente")
	if ResourceLoader.exists(path):
		var tex := load(path) as Texture2D
		_expect(AnimCatalog.valid_texture(tex, impact), "atlas de aterrissagem invalido")
		if tex != null:
			_expect(tex.get_width() == 576 and tex.get_height() == 104, "celulas de aterrissagem devem ter 72x104")

func _check_fall_animation() -> void:
	var spec: Dictionary = AnimCatalog.chapolin_spec("fall")
	_expect(int(spec["frames"]) == 4 and int(spec["atlas_frames"]) == 4, "queda deve ter quatro quadros")
	var path := String(spec["path"])
	_expect(ResourceLoader.exists(path), "atlas aprovado de queda ausente")
	if ResourceLoader.exists(path):
		var tex := load(path) as Texture2D
		_expect(AnimCatalog.valid_texture(tex, spec), "atlas de queda invalido")
		if tex != null:
			_expect(tex.get_width() == 352 and tex.get_height() == 104, "celulas de queda devem ter 88x104")
	_expect(AnimCatalog.fall_frame(0.0) == 0, "entrada de queda invalida")
	_expect(AnimCatalog.fall_frame(0.10) == 1, "segundo quadro de queda invalido")
	_expect(AnimCatalog.fall_frame(0.20) == 2, "primeira pose de queda sustentada invalida")
	_expect(AnimCatalog.fall_frame(0.31) == 3, "segunda pose de queda sustentada invalida")
	for i in range(100):
		var frame := AnimCatalog.fall_frame(0.17 + float(i) * 0.1)
		_expect(frame == 2 or frame == 3, "queda sustentada nao deve voltar a entrada")

func _check_run_start_animation() -> void:
	var spec: Dictionary = AnimCatalog.chapolin_spec("run_start")
	_expect(int(spec["frames"]) == 4 and int(spec["atlas_frames"]) == 4, "inicio de corrida deve ter quatro quadros")
	_expect(not bool(spec["loop"]), "inicio de corrida nao pode repetir em loop")
	var path := String(spec["path"])
	_expect(ResourceLoader.exists(path), "atlas aprovado de inicio de corrida ausente")
	if ResourceLoader.exists(path):
		var tex := load(path) as Texture2D
		_expect(AnimCatalog.valid_texture(tex, spec), "atlas de inicio de corrida invalido")
		if tex != null:
			_expect(tex.get_width() == 352 and tex.get_height() == 104, "celulas de inicio de corrida devem ter 88x104")
	for i in range(4):
		_expect(AnimCatalog.frame_at(spec, (float(i) + 0.5) * 0.05, 0.20) == i, "ordem do inicio de corrida invalida")
	_expect(AnimCatalog.frame_at(spec, 1.0, 0.20) == 3, "inicio de corrida deve manter ultimo quadro")

func _check_run_stop_animation() -> void:
	var spec: Dictionary = AnimCatalog.chapolin_spec("run_stop")
	_expect(int(spec["frames"]) == 6 and int(spec["atlas_frames"]) == 6, "frenagem deve ter seis quadros")
	_expect(not bool(spec["loop"]), "frenagem nao pode repetir em loop")
	var path := String(spec["path"])
	_expect(ResourceLoader.exists(path), "atlas aprovado de frenagem ausente")
	if ResourceLoader.exists(path):
		var tex := load(path) as Texture2D
		_expect(AnimCatalog.valid_texture(tex, spec), "atlas de frenagem invalido")
		if tex != null:
			_expect(tex.get_width() == 528 and tex.get_height() == 104, "celulas de frenagem devem ter 88x104")
	for i in range(6):
		_expect(AnimCatalog.frame_at(spec, (float(i) + 0.5) * 0.04, 0.24) == i, "ordem dos quadros de frenagem invalida")
	_expect(AnimCatalog.frame_at(spec, 1.0, 0.24) == 5, "frenagem deve terminar no ultimo quadro")
	_expect(AnimCatalog.should_start_run_stop(true, false, true, 0, false, false), "soltar direcional apos corrida deve frear")
	_expect(not AnimCatalog.should_start_run_stop(false, false, true, 0, false, false), "parado nao deve reiniciar frenagem")
	_expect(not AnimCatalog.should_start_run_stop(true, true, true, 1, false, false), "corrida ativa nao deve frear")
	_expect(not AnimCatalog.should_start_run_stop(true, false, true, -1, false, false), "inversao deve responder imediatamente")
	_expect(not AnimCatalog.should_start_run_stop(true, false, false, 0, false, false), "salto nao deve frear")
	_expect(not AnimCatalog.should_start_run_stop(true, false, true, 0, true, false), "agachamento nao deve frear")
	_expect(not AnimCatalog.should_start_run_stop(true, false, true, 0, false, true), "nanicolina nao deve frear")

func _check_push_animation() -> void:
	var spec: Dictionary = AnimCatalog.chapolin_spec("push")
	_expect(int(spec["frames"]) == 8 and int(spec["atlas_frames"]) == 8, "empurrar deve ter oito quadros")
	var path := String(spec["path"])
	_expect(ResourceLoader.exists(path), "atlas aprovado de empurrar ausente")
	if ResourceLoader.exists(path):
		var tex := load(path) as Texture2D
		_expect(AnimCatalog.valid_texture(tex, spec), "atlas de empurrar invalido")
		if tex != null:
			_expect(tex.get_width() == 704 and tex.get_height() == 104, "celulas de empurrar devem ter 88x104")
	_expect(AnimCatalog.push_frame(0.0) == 0, "preparacao de empurrar invalida")
	_expect(AnimCatalog.push_frame(0.15) == 1, "contato de empurrar invalido")
	for i in range(100):
		var frame := AnimCatalog.push_frame(0.21 + float(i) * 0.1)
		_expect(frame >= 2 and frame <= 7, "esforco nao deve voltar a preparacao")
	_expect(AnimCatalog.can_show_push(true, 1, 1.0, false, false, false), "empurrar a direita deve animar")
	_expect(AnimCatalog.can_show_push(true, -1, -1.0, false, false, false), "empurrar a esquerda deve animar")
	_expect(not AnimCatalog.can_show_push(true, 0, 1.0, false, false, false), "soltar comando deve encerrar esforco")
	_expect(not AnimCatalog.can_show_push(true, -1, 1.0, false, false, false), "inversao deve encerrar esforco")
	_expect(not AnimCatalog.can_show_push(false, 1, 1.0, false, false, false), "salto nao deve empurrar")
	_expect(not AnimCatalog.can_show_push(true, 1, 1.0, true, false, false), "agachamento nao deve usar pose alta")
	_expect(not AnimCatalog.can_show_push(true, 1, 1.0, false, true, false), "nanicolina nao deve usar pose alta")
	_expect(not AnimCatalog.can_show_push(true, 1, 1.0, false, false, true), "combate nao deve usar pose de empurrar")

func _check_ladder_animation() -> void:
	var spec: Dictionary = AnimCatalog.chapolin_spec("ladder")
	_expect(int(spec["frames"]) == 4 and int(spec["atlas_frames"]) == 4, "escada deve ter quatro quadros")
	var path := String(spec["path"])
	_expect(ResourceLoader.exists(path), "atlas aprovado de escada ausente")
	if ResourceLoader.exists(path):
		var tex := load(path) as Texture2D
		_expect(AnimCatalog.valid_texture(tex, spec), "atlas de escada invalido")
		if tex != null:
			_expect(tex.get_width() == 224 and tex.get_height() == 104, "celulas de escada devem ter 56x104")
	_expect(is_equal_approx(float(spec["fps"]), 8.0), "cadencia de escada deve ser oito quadros por segundo")
	_expect(is_equal_approx(AnimCatalog.LADDER_CLIMB_SPEED, 48.0), "velocidade de escada deve ser 48 pixels por segundo")
	_expect(is_equal_approx(AnimCatalog.LADDER_CYCLE_DISTANCE / AnimCatalog.LADDER_CLIMB_SPEED, 0.5), "ciclo completo deve durar meio segundo")
	_expect(is_equal_approx(AnimCatalog.LADDER_CYCLE_DISTANCE / float(AnimCatalog.LADDER_FRAME_COUNT), 6.0), "cada pose deve avancar seis pixels")
	# Simula deslocamento real com diferentes taxas de atualizacao.
	for hz in [30, 60, 120]:
		var phase := 0.25
		for step in range(hz):
			phase = AnimCatalog.ladder_phase(phase, -AnimCatalog.LADDER_CLIMB_SPEED / float(hz))
		_expect(is_equal_approx(phase, 0.25), "ciclo de subida depende da taxa de quadros")
		for step in range(hz):
			phase = AnimCatalog.ladder_phase(phase, AnimCatalog.LADDER_CLIMB_SPEED / float(hz))
		_expect(is_equal_approx(phase, 0.25), "ciclo de descida depende da taxa de quadros")
	_expect(AnimCatalog.ladder_frame(0.25) == 1, "escada inicia na pose de transicao")
	_expect(is_equal_approx(AnimCatalog.ladder_phase(0.25, 0.0), 0.25), "parar deve congelar a pose")
	_expect(is_equal_approx(AnimCatalog.ladder_phase(0.25, -6.0), 0.5), "subida deve avancar o ciclo")
	_expect(is_equal_approx(AnimCatalog.ladder_phase(0.5, 6.0), 0.25), "descida deve inverter o ciclo")
	_expect(is_equal_approx(AnimCatalog.ladder_phase(0.25, -24.0), 0.25), "dois degraus devem completar o ciclo")
	for i in range(4):
		_expect(AnimCatalog.ladder_frame((float(i) + 0.5) / 4.0) == i, "ordem dos quadros de escada invalida")
	_expect(AnimCatalog.ladder_frame(AnimCatalog.ladder_phase(0.125, -12.0)) == 2, "um degrau deve inverter os membros")
	_expect(AnimCatalog.ladder_frame(AnimCatalog.ladder_phase(0.625, 12.0)) == 0, "descida deve inverter os membros")

func _check_rope_animation() -> void:
	var spec: Dictionary = AnimCatalog.chapolin_spec("rope")
	_expect(int(spec["frames"]) == 8 and int(spec["atlas_frames"]) == 8, "corda deve ter oito quadros")
	var path := String(spec["path"])
	_expect(ResourceLoader.exists(path), "atlas aprovado de corda ausente")
	if ResourceLoader.exists(path):
		var tex := load(path) as Texture2D
		_expect(AnimCatalog.valid_texture(tex, spec), "atlas de corda invalido")
		if tex != null:
			_expect(tex.get_width() == 896 and tex.get_height() == 112, "celulas de corda devem ter 112x112")
	_expect(AnimCatalog.rope_frame(0.0, 0.0, 0.78) == 0, "corda parada deve usar pose neutra")
	_expect(AnimCatalog.rope_frame(0.75, 0.2, 0.78) == 3, "amplitude alta deve usar pose de panico")
	_expect(AnimCatalog.rope_frame(0.75, -0.2, 0.78) == 4, "retorno deve usar pose de recuperacao")
	_expect(AnimCatalog.rope_frame(-0.75, -0.2, 0.78) == 3, "balanco deve ser simetrico")
	_expect(AnimCatalog.rope_grip_offset(Vector2(112, 112), Vector2(112, 112)).is_equal_approx(Vector2(64, 29)), "ancora da corda incorreta")

func _check_ladder_exit_animation() -> void:
	var spec := AnimCatalog.chapolin_spec("ladder_exit")
	_expect(int(spec["frames"]) == 7 and not bool(spec["loop"]), "saida de escada deve ter sete quadros sem repeticao")
	var path := String(spec["path"])
	_expect(ResourceLoader.exists(path), "atlas de saida de escada ausente")
	if ResourceLoader.exists(path):
		var tex := load(path) as Texture2D
		_expect(AnimCatalog.valid_texture(tex, spec), "atlas de saida de escada invalido")
		if tex != null:
			_expect(tex.get_width() == 728 and tex.get_height() == 172, "atlas de saida deve ter celulas 104x172")
	_expect(AnimCatalog.ladder_exit_first_frame(48.0) == 1, "escada curta deve iniciar na segunda pose")
	_expect(AnimCatalog.ladder_exit_first_frame(88.0) == 0, "escada longa deve usar todas as poses")
	_expect(AnimCatalog.ladder_exit_first_frame(20.0) == -1, "escada pequena demais deve manter comportamento anterior")
	for first in [0, 1, 2, 3]:
		var duration := AnimCatalog.ladder_exit_duration(first)
		_expect(AnimCatalog.ladder_exit_frame(first, 0.0) == first, "quadro inicial de saida incorreto")
		_expect(AnimCatalog.ladder_exit_frame(first, duration) == 6, "quadro final de saida incorreto")
		_expect(is_zero_approx(AnimCatalog.ladder_exit_depth(first, duration)), "pes devem terminar no topo")
		_expect(is_equal_approx(AnimCatalog.ladder_exit_travel(first, duration), 16.0), "deslocamento final incorreto")
		var previous := AnimCatalog.ladder_exit_depth(first, 0.0)
		for step in range(1, 101):
			var depth := AnimCatalog.ladder_exit_depth(first, duration * float(step) / 100.0)
			_expect(depth <= previous + 0.001 and depth >= 0.0, "saida nao deve voltar a descer")
			previous = depth
	for ladder in Stage.ladders():
		var supported := false
		for platform in Stage.platforms():
			if is_equal_approx(ladder.position.y, platform.position.y) and platform.position.x <= ladder.get_center().x - 16.0 and platform.end.x >= ladder.get_center().x + 16.0:
				supported = true
		_expect(supported, "escada tutorial deve terminar sobre plataforma")

func _check_ladder_enter_animation() -> void:
	var spec := AnimCatalog.chapolin_spec("ladder_enter")
	_expect(int(spec["frames"]) == 7 and not bool(spec["loop"]), "entrada deve ter sete quadros sem repeticao")
	var path := String(spec["path"])
	_expect(ResourceLoader.exists(path), "atlas de entrada na escada ausente")
	if ResourceLoader.exists(path):
		var tex := load(path) as Texture2D
		_expect(AnimCatalog.valid_texture(tex, spec), "atlas de entrada invalido")
		if tex != null:
			_expect(tex.get_width() == 560 and tex.get_height() == 156, "atlas deve ter celulas 80x156")
	_expect(AnimCatalog.ladder_enter_count(48.0) == 6, "escada curta deve usar seis poses")
	_expect(AnimCatalog.ladder_enter_count(88.0) == 7, "escada longa deve usar sete poses")
	_expect(AnimCatalog.ladder_enter_count(20.0) == 0, "escada pequena demais deve usar fallback")
	for ladder in Stage.ladders():
		var count := AnimCatalog.ladder_enter_count(ladder.size.y)
		var duration := AnimCatalog.ladder_enter_duration(count)
		_expect(AnimCatalog.ladder_enter_frame(count, 0.0) == 0, "entrada inicia na plataforma")
		_expect(AnimCatalog.ladder_enter_frame(count, duration) == count - 1, "entrada termina na pose de escalada")
		_expect(AnimCatalog.ladder_enter_depth(count, duration) <= ladder.size.y - 5.0, "pes nao podem cruzar piso")
		var previous := 0.0
		for step in range(101):
			var depth := AnimCatalog.ladder_enter_depth(count, duration * float(step) / 100.0)
			_expect(depth >= previous - 0.001, "entrada nao deve voltar a subir")
			previous = depth
	_expect(is_equal_approx(AnimCatalog.ladder_enter_offset(-24.0, 0.0), -24.0), "preservar lado de chegada")
	_expect(is_zero_approx(AnimCatalog.ladder_enter_offset(24.0, 0.21)), "centralizar na escada")

func _check_ground_combo_animation() -> void:
	for i in range(1, 4):
		var state := "attack_%d" % i
		var spec := AnimCatalog.chapolin_spec(state)
		var count := 8 if i == 3 else 6
		_expect(int(spec["frames"]) == count and int(spec["atlas_frames"]) == count, "quantidade de quadros do combo incorreta")
		_expect(not bool(spec["loop"]), "golpe nao deve repetir")
		var path := String(spec["path"])
		_expect(ResourceLoader.exists(path), "atlas de combo ausente: " + state)
		if ResourceLoader.exists(path):
			var tex := load(path) as Texture2D
			_expect(AnimCatalog.valid_texture(tex, spec), "atlas do combo invalido")
			if tex != null:
				_expect(tex.get_width() == count * 112 and tex.get_height() == 104, "celulas do combo devem ter 112x104")
		var duration := AnimCatalog.combo_duration(state, 0.23)
		_expect(is_equal_approx(duration, float(count) * 0.05), "duracao do golpe incorreta")
		for f in range(count):
			_expect(AnimCatalog.combo_frame(state, duration - (float(f) + 0.5) * 0.05) == f, "ordem dos quadros do combo incorreta")
		var hit := AnimCatalog.combo_hit_remaining(state, 0.23)
		_expect(AnimCatalog.combo_frame(state, hit - 0.001) == AnimCatalog.combo_impact_frame(state), "dano deve coincidir com quadro de impacto")
		for hz in [30, 60, 120]:
			var remaining := duration
			var impacts := 0
			while remaining > 0.0:
				var previous := remaining
				remaining = maxf(0.0, remaining - 1.0 / float(hz))
				if previous > hit and remaining <= hit:
					impacts += 1
			_expect(impacts == 1, "cada golpe deve causar apenas um impacto")
	_expect(is_equal_approx(AnimCatalog.combo_duration("hammer", 0.23), 0.23), "duracao da marreta deve permanecer intacta")
	_expect(is_equal_approx(AnimCatalog.combo_hit_remaining("air_attack", 0.23), 0.23 * 0.48), "ataque aereo deve manter o tempo original")

func _check_ledge_hang_animation() -> void:
	var spec := AnimCatalog.chapolin_spec("ledge")
	_expect(int(spec["frames"]) == 4, "agarrar bordas deve ter quatro quadros")
	var path := String(spec["path"])
	_expect(ResourceLoader.exists(path), "atlas de agarrar bordas ausente")
	if ResourceLoader.exists(path):
		var tex := load(path) as Texture2D
		_expect(AnimCatalog.valid_texture(tex, spec), "atlas de borda invalido")
		if tex != null:
			_expect(tex.get_width() == 256 and tex.get_height() == 96, "celulas de borda devem ter 64x96")
	_expect(AnimCatalog.ledge_hang_frame(0.0) == 0, "captura deve iniciar na pose de agarre")
	_expect(AnimCatalog.ledge_hang_frame(0.19) == 1, "captura deve estender o corpo")
	_expect(AnimCatalog.ledge_hang_frame(0.39) == 2, "balanco esquerdo ausente")
	_expect(AnimCatalog.ledge_hang_frame(0.59) == 1, "balanco deve passar pela pose central")
	_expect(AnimCatalog.ledge_hang_frame(0.79) == 3, "balanco direito ausente")
	for step in range(100):
		_expect(AnimCatalog.ledge_hang_frame(0.19 + float(step) * 0.1) in [1, 2, 3], "captura nao deve se repetir")
	var dest := AnimCatalog.ledge_hang_rect(AnimCatalog.LEDGE_HANG_CELL)
	_expect((dest.position + AnimCatalog.LEDGE_HANG_ANCHOR).is_zero_approx(), "maos devem permanecer na ancora")
	_expect(AnimCatalog.LEDGE_HANG_DEPTH <= 86.0, "pose nao deve atravessar piso do tutorial")

func _check_ledge_climb_animation() -> void:
	var spec := AnimCatalog.chapolin_spec("ledge_climb")
	_expect(int(spec["frames"]) == 8 and not bool(spec["loop"]), "escalar bordas deve ter oito quadros sem repetir")
	var path := String(spec["path"])
	_expect(ResourceLoader.exists(path), "atlas de escalar bordas ausente")
	if ResourceLoader.exists(path):
		var tex := load(path) as Texture2D
		_expect(AnimCatalog.valid_texture(tex, spec), "atlas de escalar bordas invalido")
		if tex != null:
			_expect(tex.get_width() == 896 and tex.get_height() == 220, "celulas de escalada devem ter 112x220")
	var duration := AnimCatalog.LEDGE_CLIMB_SECONDS
	var dest := AnimCatalog.ledge_climb_rect(AnimCatalog.LEDGE_CLIMB_CELL)
	_expect((dest.position + AnimCatalog.LEDGE_CLIMB_ANCHOR).is_zero_approx(), "origem da escalada deve coincidir com a borda")
	for side in [-1, 1]:
		_expect(AnimCatalog.ledge_climb_offset(0.0, side).is_equal_approx(Vector2(-14.0 * side, 86.0)), "escalada deve partir da pose pendurada")
		_expect(AnimCatalog.ledge_climb_offset(duration, side).is_equal_approx(Vector2(28.0 * side, 0.0)), "pes devem terminar no patamar")
		var previous := 86.0
		for step in range(101):
			var offset := AnimCatalog.ledge_climb_offset(duration * float(step) / 100.0, side)
			_expect(offset.y <= previous + 0.001 and offset.y >= 0.0, "escalada nao pode descer")
			previous = offset.y
	for i in range(8):
		_expect(AnimCatalog.ledge_climb_frame(duration * (float(i) + 0.5) / 8.0) == i, "ordem dos quadros de escalada invalida")
	_expect(AnimCatalog.ledge_climb_frame(duration) == 7, "ultimo quadro da escalada incorreto")
	for grip in Stage.ledge_grab_points():
		var supported := false
		var x := grip.x + grip.z * AnimCatalog.LEDGE_CLIMB_LANDING_X
		for platform in Stage.platforms():
			if is_equal_approx(grip.y, platform.position.y) and x - 11.0 >= platform.position.x and x + 11.0 <= platform.end.x:
				supported = true
		_expect(supported, "borda precisa terminar com apoio na plataforma")

func _check_hammer_special_animation() -> void:
	var states := ["hammer_call", "hammer_attack", "hammer_release"]
	var counts := [12, 8, 12]
	for i in range(states.size()):
		var state: String = states[i]
		var spec := AnimCatalog.chapolin_spec(state)
		_expect(int(spec["frames"]) == counts[i] and not bool(spec["loop"]), "quadros do especial incorretos: " + state)
		var path := String(spec["path"])
		_expect(ResourceLoader.exists(path), "atlas especial ausente: " + state)
		if ResourceLoader.exists(path):
			var tex := load(path) as Texture2D
			_expect(AnimCatalog.valid_texture(tex, spec), "atlas especial invalido: " + state)
			if tex != null:
				_expect(tex.get_width() == int(counts[i]) * 144 and tex.get_height() == 192, "celulas especiais devem ser 144x192")
	_expect(ResourceLoader.exists("res://assets/chapolin/hammer_flight.webp"), "marreta de voo ausente")
	_expect(is_equal_approx(AnimCatalog.HAMMER_SPECIAL_SECONDS, 2.56), "duracao do especial invalida")
	_expect(AnimCatalog.hammer_special_state(0.0) == "hammer_call", "especial comeca com assovio")
	_expect(AnimCatalog.hammer_special_state(AnimCatalog.HAMMER_IMPACT_AT) == "hammer_attack", "impacto deve acontecer no golpe")
	_expect(AnimCatalog.hammer_special_frame(AnimCatalog.HAMMER_IMPACT_AT) == 5, "impacto deve coincidir com sexto quadro")
	_expect(AnimCatalog.hammer_special_state(AnimCatalog.HAMMER_SPECIAL_SECONDS) == "hammer_release", "especial termina dispensando")
	_expect(AnimCatalog.hammer_special_frame(AnimCatalog.HAMMER_SPECIAL_SECONDS) == 11, "especial termina na ultima pose")
	for hz in [30, 60, 120]:
		var elapsed := 0.0
		var hits := 0
		var whistles := 0
		while elapsed < AnimCatalog.HAMMER_SPECIAL_SECONDS:
			var before := elapsed
			elapsed = minf(AnimCatalog.HAMMER_SPECIAL_SECONDS, elapsed + 1.0 / float(hz))
			if AnimCatalog.hammer_crossed(before, elapsed, AnimCatalog.HAMMER_IMPACT_AT):
				hits += 1
			if AnimCatalog.hammer_crossed(before, elapsed, AnimCatalog.HAMMER_WHISTLE_AT):
				whistles += 1
		_expect(hits == 1 and whistles == 1, "especial deve disparar assovio e impacto exatamente uma vez")
	var hero := Vector2(100, 300)
	var start := AnimCatalog.hammer_flight_position(AnimCatalog.HAMMER_FALL_START, hero, 1)
	var catch_pos := AnimCatalog.hammer_flight_position(AnimCatalog.HAMMER_FALL_END - 0.001, hero, 1)
	_expect(start.y < 0.0 and catch_pos.y > start.y, "marreta deve cair do ceu")
	var throw_pos := AnimCatalog.hammer_flight_position(AnimCatalog.HAMMER_THROW_START, hero, -1)
	var exit_pos := AnimCatalog.hammer_flight_position(AnimCatalog.HAMMER_THROW_END - 0.001, hero, -1)
	_expect(throw_pos.x < hero.x and exit_pos.y < throw_pos.y, "marreta deve voltar ao ceu e respeitar espelhamento")

func _check_horn_animation() -> void:
	var spec := AnimCatalog.chapolin_spec("horn")
	_expect(int(spec["frames"]) == 8 and not bool(spec["loop"]), "corneta deve ter oito quadros sem repetir")
	var path := String(spec["path"])
	_expect(ResourceLoader.exists(path), "atlas de corneta ausente")
	if ResourceLoader.exists(path):
		var tex := load(path) as Texture2D
		_expect(AnimCatalog.valid_texture(tex, spec), "atlas de corneta invalido")
		if tex != null:
			_expect(tex.get_width() == 896 and tex.get_height() == 112, "celulas de corneta devem ter 112x112")
	_expect(is_equal_approx(AnimCatalog.HORN_SECONDS, 0.56), "duracao da corneta incorreta")
	for i in range(8):
		var remaining := AnimCatalog.HORN_SECONDS - (float(i) + 0.5) * AnimCatalog.HORN_FRAME_SECONDS
		_expect(AnimCatalog.horn_frame(remaining) == i, "sequencia de corneta incorreta")
	_expect(AnimCatalog.horn_frame(AnimCatalog.HORN_SECONDS - AnimCatalog.HORN_PRESS_AT) == 5, "paralisia deve coincidir com aperto")
	for hz in [30, 60, 120]:
		var remaining := AnimCatalog.HORN_SECONDS
		var count := 0
		while remaining > 0.0:
			var previous := remaining
			remaining = maxf(0.0, remaining - 1.0 / float(hz))
			if AnimCatalog.horn_press_crossed(previous, remaining):
				count += 1
		_expect(count == 1, "corneta deve disparar apenas uma vez")
	_expect(AnimCatalog.horn_bell_position(Vector2.ZERO, 1).is_equal_approx(Vector2(36, -66)), "origem da onda deve ser a corneta")
	_expect(AnimCatalog.horn_bell_position(Vector2.ZERO, -1).is_equal_approx(Vector2(-36, -66)), "origem deve espelhar com o heroi")

func _check_nanicolina_animation() -> void:
	var spec := AnimCatalog.chapolin_spec("nano")
	_expect(int(spec["frames"]) == 8 and not bool(spec["loop"]), "nanicolina deve ter oito quadros")
	var path := String(spec["path"])
	_expect(ResourceLoader.exists(path), "atlas de nanicolina ausente")
	if ResourceLoader.exists(path):
		var tex := load(path) as Texture2D
		_expect(AnimCatalog.valid_texture(tex, spec), "atlas de nanicolina invalido")
		if tex != null:
			_expect(tex.get_width() == 1024 and tex.get_height() == 112, "celulas de nanicolina devem ter 128x112")
	for i in range(8):
		var remaining := AnimCatalog.NANO_DRINK_SECONDS - (float(i) + 0.5) * AnimCatalog.NANO_DRINK_FRAME_SECONDS
		_expect(AnimCatalog.nano_drink_frame(remaining) == i, "sequencia da nanicolina incorreta")
	for hz in [30, 60, 120]:
		var scale := 1.0
		for step in range(int(ceil(AnimCatalog.NANO_RESIZE_SECONDS * float(hz)))):
			scale = AnimCatalog.nano_resize(scale, 0.34, 0.34, 1.0 / float(hz))
		_expect(is_equal_approx(scale, 0.34), "encolhimento deve terminar na escala oficial")
		_expect(is_equal_approx(AnimCatalog.nano_zoom(scale, 0.34), 2.5), "zoom nano deve ampliar o mundo")
		for step in range(int(ceil(AnimCatalog.NANO_RESIZE_SECONDS * float(hz)))):
			scale = AnimCatalog.nano_resize(scale, 1.0, 0.34, 1.0 / float(hz))
		_expect(is_equal_approx(scale, 1.0), "crescimento deve retornar a escala oficial")
		_expect(is_equal_approx(AnimCatalog.nano_zoom(scale, 0.34), 1.0), "camera deve retornar ao tamanho normal")
	var screen := Vector2(640, 360)
	_expect(AnimCatalog.nano_camera_offset(1.0, Vector2(215, 250), 500.0, 2400.0, screen).is_zero_approx(), "zoom normal nao altera camera")
	var offset := AnimCatalog.nano_camera_offset(2.5, Vector2(215, 250), 500.0, 2400.0, screen)
	_expect((Vector2(215, 250) * 2.5 + offset).is_equal_approx(Vector2(320, 216)), "camera deve focar Chapolin pequeno")

func _check_nano_shrink_animation() -> void:
	var spec := AnimCatalog.chapolin_spec("nano_shrink")
	_expect(int(spec["frames"]) == 8 and not bool(spec["loop"]), "encolhimento deve ter oito quadros sem repetir")
	var path := String(spec["path"])
	_expect(ResourceLoader.exists(path), "atlas de encolhimento ausente")
	if ResourceLoader.exists(path):
		var tex := load(path) as Texture2D
		_expect(AnimCatalog.valid_texture(tex, spec), "atlas de encolhimento invalido")
		if tex != null:
			_expect(tex.get_width() == 1024 and tex.get_height() == 112, "celulas de encolhimento devem ter 128x112")
	var duration := AnimCatalog.NANO_RESIZE_SECONDS
	for i in range(8):
		_expect(AnimCatalog.nano_shrink_frame(duration * (float(i) + 0.5) / 8.0) == i, "ordem do encolhimento incorreta")
	_expect(AnimCatalog.nano_shrink_frame(duration) == 7, "pose final do encolhimento incorreta")
	for hz in [30, 60, 120]:
		var elapsed := 0.0
		var previous_scale := 1.0
		var previous_zoom := 1.0
		var visited := {}
		while elapsed < duration:
			visited[AnimCatalog.nano_shrink_frame(elapsed)] = true
			elapsed = minf(duration, elapsed + 1.0 / float(hz))
			var scale := AnimCatalog.nano_shrink_scale(elapsed, 0.34)
			var zoom := AnimCatalog.nano_zoom(scale, 0.34)
			_expect(scale <= previous_scale + 0.0001 and scale >= 0.3399, "escala deve diminuir sem saltos")
			_expect(zoom >= previous_zoom - 0.0001 and zoom <= 2.5001, "zoom deve acompanhar o encolhimento")
			previous_scale = scale
			previous_zoom = zoom
		_expect(visited.size() == 8, "todos os quadros devem aparecer a 30/60/120 FPS")
		_expect(is_equal_approx(previous_scale, 0.34), "escala final incorreta")
		_expect(is_equal_approx(previous_zoom, 2.5), "zoom final incorreto")

func _check_nano_grow_animation() -> void:
	var spec := AnimCatalog.chapolin_spec("nano_grow")
	_expect(int(spec["frames"]) == 8 and not bool(spec["loop"]), "retorno deve ter oito poses")
	var path := String(spec["path"])
	_expect(ResourceLoader.exists(path), "atlas de crescimento ausente")
	if ResourceLoader.exists(path):
		var tex := load(path) as Texture2D
		_expect(AnimCatalog.valid_texture(tex, spec), "atlas de crescimento invalido")
		if tex != null:
			_expect(tex.get_width() == 1024 and tex.get_height() == 112, "celulas de crescimento devem ter 128x112")
	var duration := AnimCatalog.NANO_RESIZE_SECONDS
	for i in range(8):
		_expect(AnimCatalog.nano_grow_frame(duration * (float(i) + 0.5) / 8.0) == i, "ordem de crescimento incorreta")
	_expect(AnimCatalog.nano_grow_frame(duration) == 7, "pose final deve estar em tamanho normal")
	for hz in [30, 60, 120]:
		var elapsed := 0.0
		var previous_scale := 0.34
		var previous_zoom := 2.5
		var visited := {}
		while elapsed < duration:
			visited[AnimCatalog.nano_grow_frame(elapsed)] = true
			var scale := AnimCatalog.nano_grow_scale(elapsed, 0.34)
			var zoom := AnimCatalog.nano_zoom(scale, 0.34)
			_expect(scale >= previous_scale - 0.001, "crescimento deve ser progressivo")
			_expect(zoom <= previous_zoom + 0.001, "camera deve se afastar progressivamente")
			previous_scale = scale
			previous_zoom = zoom
			elapsed = minf(duration, elapsed + 1.0 / float(hz))
		_expect(visited.size() == 8, "todos os quadros devem ser exibidos")
		_expect(is_equal_approx(AnimCatalog.nano_grow_scale(duration, 0.34), 1.0), "escala normal deve ser restaurada")
		_expect(is_equal_approx(AnimCatalog.nano_zoom(AnimCatalog.nano_grow_scale(duration, 0.34), 0.34), 1.0), "zoom normal deve ser restaurado")
	_expect(AnimCatalog.nano_growth_ready(true, true, false), "crescimento seguro deve ser permitido")
	_expect(not AnimCatalog.nano_growth_ready(true, false, false), "nao crescer dentro de tunel")
	_expect(not AnimCatalog.nano_growth_ready(false, true, false), "aguardar pouso")
	_expect(not AnimCatalog.nano_growth_ready(true, true, true), "aguardar fim do golpe")

func _check_sandwich_animation() -> void:
	var spec := AnimCatalog.chapolin_spec("eat_sandwich")
	_expect(int(spec["frames"]) == 8 and not bool(spec["loop"]), "sanduiche deve ter oito quadros sem repetir")
	var path := String(spec["path"])
	_expect(ResourceLoader.exists(path), "atlas de comer sanduiche ausente")
	if ResourceLoader.exists(path):
		var tex := load(path) as Texture2D
		_expect(AnimCatalog.valid_texture(tex, spec), "atlas de sanduiche invalido")
		if tex != null:
			_expect(tex.get_width() == 1024 and tex.get_height() == 112, "celulas de sanduiche devem ter 128x112")
	for i in range(8):
		var remaining := AnimCatalog.SANDWICH_SECONDS - (float(i) + 0.5) * AnimCatalog.SANDWICH_FRAME_SECONDS
		_expect(AnimCatalog.sandwich_frame(remaining) == i, "sequencia de consumo incorreta")
	_expect(AnimCatalog.sandwich_frame(AnimCatalog.SANDWICH_SECONDS - AnimCatalog.SANDWICH_BITE_AT) == 4, "cura deve coincidir com a mordida")
	for hz in [30, 60, 120]:
		var remaining := AnimCatalog.SANDWICH_SECONDS
		var bites := 0
		while remaining > 0.0:
			var previous := remaining
			remaining = maxf(0.0, remaining - 1.0 / float(hz))
			if AnimCatalog.sandwich_bite_crossed(previous, remaining):
				bites += 1
		_expect(bites == 1, "cura deve acontecer uma unica vez")
	_expect(ItemProfiles.heal_amount("sandwich_common", 1, 3) == 2, "sanduiche comum cura um")
	_expect(ItemProfiles.heal_amount("sandwich_common", 3, 3) == 3, "cura nao ultrapassa limite")
	_expect(ItemProfiles.heal_amount("sandwich_rare", 1, 3) == 3, "sanduiche raro cura tudo")

func _check_hero_hurt_animation() -> void:
	var spec := AnimCatalog.chapolin_spec("hurt")
	_expect(int(spec["frames"]) == 4 and not bool(spec["loop"]), "dano precisa de quatro quadros sem repetir")
	var path := String(spec["path"])
	_expect(ResourceLoader.exists(path), "atlas aprovado de dano ausente")
	if ResourceLoader.exists(path):
		var tex := load(path) as Texture2D
		_expect(AnimCatalog.valid_texture(tex, spec), "atlas de dano invalido")
		if tex != null:
			_expect(tex.get_width() == 512 and tex.get_height() == 112, "celulas de dano devem ter 128x112")
	for i in range(4):
		var remaining := AnimCatalog.HURT_SECONDS - (float(i) + 0.5) * AnimCatalog.HURT_FRAME_SECONDS
		_expect(AnimCatalog.hurt_frame(remaining) == i, "sequencia de dano incorreta")
	for hz in [30, 60, 120]:
		var seen: Array[int] = []
		var remaining := AnimCatalog.HURT_SECONDS
		while remaining > 0.0:
			var frame := AnimCatalog.hurt_frame(remaining)
			if not seen.has(frame):
				seen.append(frame)
			remaining = maxf(0.0, remaining - 1.0 / float(hz))
		_expect(seen == [0, 1, 2, 3], "todos os quadros de dano devem aparecer na ordem")
	_expect(AnimCatalog.hurt_facing(100.0, 120.0, -1) == 1, "dano da direita deve olhar para direita")
	_expect(AnimCatalog.hurt_facing(100.0, 80.0, 1) == -1, "dano da esquerda deve olhar para esquerda")
	_expect(AnimCatalog.hurt_facing(100.0, 100.0, -1) == -1, "sobreposicao deve preservar direcao anterior")

func _check_throw_animation() -> void:
	var spec := AnimCatalog.chapolin_spec("knockback")
	_expect(int(spec["frames"]) == 6 and not bool(spec["loop"]), "arremesso deve ter seis quadros sem repetir")
	var path := String(spec["path"])
	_expect(ResourceLoader.exists(path), "atlas de arremesso ausente")
	if ResourceLoader.exists(path):
		var tex := load(path) as Texture2D
		_expect(AnimCatalog.valid_texture(tex, spec), "atlas de arremesso invalido")
		if tex != null:
			_expect(tex.get_width() == 960 and tex.get_height() == 144, "celulas devem ter 160x144")
	for i in range(6):
		var remaining := AnimCatalog.THROW_SECONDS - (float(i) + 0.5) * AnimCatalog.THROW_FRAME_SECONDS
		_expect(AnimCatalog.throw_frame(remaining) == i, "ordem de arremesso incorreta")
	for hz in [30, 60, 120]:
		var remaining := AnimCatalog.THROW_SECONDS
		var seen: Array[int] = []
		for step in range(int(ceil(float(hz) * 1.2))):
			var frame := AnimCatalog.throw_frame(remaining)
			if not seen.has(frame):
				seen.append(frame)
			remaining = AnimCatalog.throw_remaining(remaining, 1.0 / float(hz))
		_expect(seen.size() == 6, "todos os quadros devem aparecer")
		_expect(AnimCatalog.throw_frame(remaining) == 5 and remaining > 0.0, "queda longa deve manter ultimo quadro ate pousar")

func _check_defeat_animation() -> void:
	var spec := AnimCatalog.chapolin_spec("death")
	_expect(int(spec["frames"]) == 8 and not bool(spec["loop"]), "derrota: oito poses sem loop")
	var path := String(spec["path"])
	_expect(ResourceLoader.exists(path), "atlas de derrota ausente")
	if ResourceLoader.exists(path):
		var tex := load(path) as Texture2D
		_expect(AnimCatalog.valid_texture(tex, spec), "atlas de derrota invalido")
		if tex != null:
			_expect(tex.get_width() == 1280 and tex.get_height() == 144, "celulas de derrota devem ter 160x144")
	for i in range(8):
		_expect(AnimCatalog.defeat_frame((float(i) + 0.5) * AnimCatalog.DEFEAT_FRAME_SECONDS) == i, "ordem dos quadros da derrota")
	_expect(AnimCatalog.defeat_frame(10.0) == 7, "mantem a pose final")
	for hz in [30, 60, 120]:
		var elapsed := 0.0
		var impacts := 0
		for step in range(hz * 2):
			var previous := elapsed
			elapsed = AnimCatalog.defeat_advance(elapsed, 1.0 / float(hz), false)
			if AnimCatalog.defeat_impact_crossed(previous, elapsed):
				impacts += 1
		_expect(impacts == 0 and AnimCatalog.defeat_frame(elapsed) == 3, "nao encena impacto no ar")
		for step in range(hz * 2):
			var previous := elapsed
			elapsed = AnimCatalog.defeat_advance(elapsed, 1.0 / float(hz), true)
			if AnimCatalog.defeat_impact_crossed(previous, elapsed):
				impacts += 1
		_expect(impacts == 1 and is_equal_approx(elapsed, AnimCatalog.DEFEAT_SECONDS), "derrota termina apos impacto unico")

func _check_get_up_animation() -> void:
	var spec := AnimCatalog.chapolin_spec("get_up")
	_expect(int(spec["frames"]) == 7 and not bool(spec["loop"]), "recuperacao deve ter sete quadros sem repetir")
	var path := String(spec["path"])
	_expect(ResourceLoader.exists(path), "atlas de recuperacao ausente")
	if ResourceLoader.exists(path):
		var tex := load(path) as Texture2D
		_expect(AnimCatalog.valid_texture(tex, spec), "atlas de recuperacao invalido")
		if tex != null:
			_expect(tex.get_width() == 1120 and tex.get_height() == 144, "celulas de recuperacao devem ter 160x144")
	_expect(AnimCatalog.GET_UP_ANCHOR == AnimCatalog.DEFEAT_ANCHOR, "recuperacao e derrota devem compartilhar apoio")
	for i in range(7):
		_expect(AnimCatalog.get_up_frame((float(i) + 0.5) * AnimCatalog.GET_UP_FRAME_SECONDS) == i, "ordem dos quadros de recuperacao")
	_expect(AnimCatalog.get_up_frame(10.0) == 6, "recuperacao nao deve repetir")
	for hz in [30, 60, 120]:
		var elapsed := 0.0
		var visited: Array[int] = []
		for step in range(int(ceil(AnimCatalog.GET_UP_SECONDS * float(hz))) + 1):
			var frame := AnimCatalog.get_up_frame(elapsed)
			if not visited.has(frame):
				visited.append(frame)
			elapsed = AnimCatalog.get_up_advance(elapsed, 1.0 / float(hz))
		_expect(visited.size() == 7, "todos os quadros devem aparecer")
		_expect(is_equal_approx(elapsed, AnimCatalog.GET_UP_SECONDS), "recuperacao deve terminar no tempo previsto")

func _check_crawl_animation() -> void:
	var spec := AnimCatalog.chapolin_spec("crawl")
	_expect(int(spec["frames"]) == 8 and bool(spec["loop"]), "engatinhar precisa de oito quadros em ciclo")
	var path := String(spec["path"])
	_expect(ResourceLoader.exists(path), "atlas de engatinhar ausente")
	if ResourceLoader.exists(path):
		var tex := load(path) as Texture2D
		_expect(AnimCatalog.valid_texture(tex, spec), "atlas de engatinhar invalido")
		if tex != null:
			_expect(tex.get_width() == 1024 and tex.get_height() == 112, "celulas de engatinhar precisam de 128x112")
	for i in range(8):
		_expect(AnimCatalog.crawl_frame((float(i) + 0.5) * 6.0) == i, "ordem do ciclo incorreta")
	_expect(AnimCatalog.crawl_frame(48.0) == 0, "ciclo deve repetir")
	_expect(is_equal_approx(AnimCatalog.crawl_advance(10.0, 0.0), 10.0), "nao animar sem deslocamento")
	_expect(is_equal_approx(AnimCatalog.crawl_advance(10.0, -6.0), 16.0), "ciclo funciona para esquerda")
	_expect(AnimCatalog.CRAWL_HEIGHT < 83.0 and AnimCatalog.CRAWL_HEIGHT > 36.0, "preserva passagem exclusiva da Nanicolina")
	for hz in [30, 60, 120]:
		var distance := 0.0
		for step in range(hz):
			distance = AnimCatalog.crawl_advance(distance, 92.0 / float(hz))
		_expect(is_equal_approx(distance, 44.0), "ciclo deve independer da taxa de quadros")

func _check_tutorial_layout() -> void:
	_expect(Stage.WORLD_WIDTH == 4800.0, "mapa tutorial ampliado")
	_expect(Stage.lessons().size() == 16, "sequencia de 16 instrucoes")
	_expect(Stage.checkpoints().size() == 1, "CA-CP-SYSTEM-001: checkpoint unico")
	_expect(Stage.checkpoint() == Stage.checkpoints()[0], "checkpoint principal coerente")
	_expect(Stage.checkpoint().x / Stage.WORLD_WIDTH >= 0.40 and Stage.checkpoint().x / Stage.WORLD_WIDTH <= 0.60, "checkpoint na faixa central")
	_expect(Stage.STORY_EVENT.x > Stage.checkpoint().x and Stage.STORY_EVENT != Stage.checkpoint(), "evento narrativo independente")
	for previous in [-1, 0, 1, 2, 3, 4]:
		_expect(Stage.checkpoint_index_from_save({"tutorial_checkpoint_index": previous}) == (0 if previous >= 2 else -1), "migracao de checkpoint antigo")
	for previous in [-1, 0]:
		_expect(Stage.checkpoint_index_from_save({"checkpoint_layout_version": 2, "tutorial_checkpoint_index": previous}) == previous, "save novo preserva checkpoint")
	_expect(TutorialCast.checkpoint_texture(0) != TutorialCast.checkpoint_texture(1), "duas figurantes distintas")
	_expect(TutorialCast.REACTION_DURATION > 0.0 and TutorialCast.REACTION_DURATION <= 1.5, "reacao curta")
	_expect(int(CombatProfiles.enemy("capanga_leve")["max_health"]) == 1, "inimigo tutorial de um golpe")
	_expect(Stage.enemy_types().front() == "capanga_leve", "primeiro capanga facil")
	for pos in TutorialCast.extras():
		var safe_extra := false
		for floor in Stage.ground():
			if floor.has_point(pos + Vector2(0.0, 1.0)):
				safe_extra = true
		_expect(safe_extra, "figurante em piso seguro")
	_expect(Stage.lesson_at(0.0)["number"] == 1, "primeira licao")
	_expect(Stage.lesson_at(4799.0)["number"] == 16, "ultima licao")
	var last_x := -1.0
	for lesson in Stage.lessons():
		_expect(float(lesson["x"]) > last_x and float(lesson["x"]) < Stage.WORLD_WIDTH, "ordem das licoes")
		last_x = float(lesson["x"])
	for mark in Stage.checkpoints():
		var safe := false
		for floor in Stage.ground():
			if mark.x - 20.0 >= floor.position.x and mark.x + 20.0 <= floor.end.x and is_equal_approx(mark.y, floor.position.y):
				safe = true
		_expect(safe, "checkpoint em piso seguro")
		for patrol in Stage.enemy_patrols():
			_expect(mark.x < patrol.x - 25.0 or mark.x > patrol.y + 25.0, "checkpoint fora de patrulha")
	var ground := Stage.ground()
	_expect(ground[1].position.x - ground[0].end.x <= 140.0, "primeiro salto acessivel")
	_expect(ground[2].position.x - ground[1].end.x > 230.0, "corda ensina travessia longa")
	_expect(Stage.ropes()[0].x > ground[1].end.x and Stage.ropes()[0].x < ground[2].position.x, "corda no vao")
	_expect(300.0 - Stage.low_beams()[0].end.y >= 64.0 and 300.0 - Stage.low_beams()[0].end.y < 83.0, "passagem de engatinhar")
	_expect(300.0 - Stage.nano_tunnels()[0].end.y >= 35.0 and 300.0 - Stage.nano_tunnels()[0].end.y < 64.0, "tunel exclusivamente nano")
	_expect(Stage.nano_pickups().size() >= 2, "recarga nos dois lados do tunel")
	for grip in Stage.ledge_grab_points():
		_expect(Stage.FLOOR_Y - grip.y > AnimCatalog.LEDGE_HANG_DEPTH, "borda com espaco para pendurar")
	_expect(Stage.enemy_types().back() == "tripa_seca", "chefe no encerramento")
	_expect(int(CombatProfiles.enemy("capanga")["max_health"]) == 2, "capanga ensina combo")
	_expect(float(CombatProfiles.enemy("capanga")["attack_windup"]) >= 0.5, "ataque iniciante legivel")

func _check_studio_art() -> void:
	var paths := ["studio_ensaio.svg", "studio_armadilhas.svg", "studio_figurantes.svg", "studio_resgate.svg"]
	var widths := [860, 1180, 1280, 1480]
	var total := 0
	for i in range(paths.size()):
		var path := "res://assets/stage/" + String(paths[i])
		_expect(ResourceLoader.exists(path), "ala cenografica ausente: " + path)
		if ResourceLoader.exists(path):
			var tex := load(path) as Texture2D
			_expect(tex != null, "ala cenografica nao importada")
			if tex != null:
				_expect(tex.get_width() == widths[i] and tex.get_height() == 300, "dimensoes do painel incorretas")
		total += int(widths[i])
	_expect(float(total) == Stage.WORLD_WIDTH, "cenografia precisa cobrir todos os atos")

func _check_ledge_capture() -> void:
	var grips := Stage.ledge_grab_points()
	_expect(grips.size() == 8, "quatro plataformas altas com duas bordas cada")
	for platform in Stage.platforms():
		if Stage.FLOOR_Y - platform.position.y < 90.0:
			continue
		_expect(Vector3(platform.position.x, platform.position.y, 1.0) in grips, "borda esquerda ausente")
		_expect(Vector3(platform.end.x, platform.position.y, -1.0) in grips, "borda direita ausente")
	for side in [-1, 1]:
		var edge := Vector2(500.0, 200.0)
		var before := edge + Vector2(-40.0 * side, 70.0)
		var after := edge + Vector2(2.0 * side, 78.0)
		_expect(AnimCatalog.ledge_capture_swept(before, after, edge, side, 120.0, 900.0, true), "captura continua em ambos os lados")
		_expect(AnimCatalog.ledge_capture_swept(edge + Vector2(-18.0 * side, 94.0), edge + Vector2(-12.0 * side, 85.0), edge, side, -100.0, 900.0, true), "captura na subida sem altura para pousar")
		_expect(not AnimCatalog.ledge_capture_swept(before, after, edge, side, 120.0, 900.0, false), "nao captura sem intencao")
		_expect(not AnimCatalog.ledge_capture_swept(edge + Vector2(30.0 * side, 70.0), after, edge, side, 100.0, 900.0, true), "nao captura pelo interior")
		_expect(not AnimCatalog.ledge_capture_swept(edge + Vector2(-20.0 * side, 60.0), edge + Vector2(-14.0 * side, 54.0), edge, side, -350.0, 900.0, true), "salto com altura suficiente preserva pouso")
		for hz in [30, 60, 120]:
			var pos := edge + Vector2(-75.0 * side, 60.0)
			var captured := false
			for step in range(hz):
				var next := pos + Vector2(190.0 * side, 70.0) / float(hz)
				if AnimCatalog.ledge_capture_swept(pos, next, edge, side, 70.0, 900.0, true):
					captured = true
					break
				pos = next
			_expect(captured, "captura nao pode depender do FPS")

	# Saltos reais a partir de diferentes distancias, incluindo o apice.
	for side in [-1, 1]:
		for hz in [30, 60, 120]:
			for height in [90.0, 93.0, 100.0, 120.0]:
				for distance in [35.0, 60.0, 85.0]:
					var edge := Vector2(500.0, 300.0 - float(height))
					var pos := Vector2(edge.x - float(distance) * float(side), 300.0)
					var speed := -350.0
					var captured := false
					for step in range(hz):
						speed += 900.0 / float(hz)
						var next_pos := pos + Vector2(190.0 * float(side), speed) / float(hz)
						if AnimCatalog.ledge_capture_swept(pos, next_pos, edge, side, speed, 900.0, true):
							captured = true
							break
						pos = next_pos
					_expect(captured, "salto para borda deve capturar antes de atravessar")

func _check_centered_camera_and_combat_notice() -> void:
	var width := 640.0
	for x in [0.0, 120.0, 320.0, 500.0, 860.0, 1910.0, 3200.0, 4480.0, 4700.0, 4800.0]:
		var camera := AnimCatalog.centered_camera_x(float(x), width, Stage.WORLD_WIDTH)
		_expect(camera >= -width * 0.5 and camera <= Stage.WORLD_WIDTH - width * 0.5, "camera dentro das coxias")
		_expect(is_equal_approx(float(x) - camera, width * 0.5), "heroi centrado inclusive nas extremidades")
		for zoom in [1.0, 1.5, 2.5]:
			var pivot := Vector2(float(x) - camera, 250.0)
			var offset := AnimCatalog.nano_camera_offset(float(zoom), pivot, camera, Stage.WORLD_WIDTH, Vector2(width, 360.0))
			_expect(is_equal_approx(pivot.x * float(zoom) + offset.x, width * 0.5), "zoom mantem centro horizontal")
		var hero_screen := float(x) - camera
		var notice := AnimCatalog.combat_notice_anchor(hero_screen, width)
		_expect(notice.x >= 0.0 and notice.x + 108.0 <= width, "aviso dentro da tela")
		_expect(notice.x + 108.0 < hero_screen - 24.0 or notice.x > hero_screen + 24.0, "aviso longe do heroi")
	_expect(AnimCatalog.centered_camera_x(100.0, 640.0, 320.0) == -220.0, "fase menor que viewport com coxias")
	_expect(AnimCatalog.centered_camera_x(121.0, width, Stage.WORLD_WIDTH) - AnimCatalog.centered_camera_x(120.0, width, Stage.WORLD_WIDTH) == 1.0, "camera acompanha o primeiro pixel do movimento")
	var fx = Feedback.new()
	fx.show_combat_caption("PA!")
	_expect(fx.combat_caption == "PA!" and fx.labels.is_empty(), "golpe nao cria texto no mundo")
	fx.show_combat_caption("POF!")
	_expect(fx.combat_caption == "POF!", "aviso novo substitui o anterior")
	fx.tick(Feedback.LABEL_LIFETIME + 0.1)
	_expect(fx.combat_caption.is_empty(), "aviso expira")
	fx.show_combat_caption("TUM!")
	fx.reset()
	_expect(fx.combat_caption.is_empty(), "aviso limpa no reset")

func _check_vertical_camera() -> void:
	var screen_height := 360.0
	var previous := AnimCatalog.vertical_camera_y(300.0, screen_height)
	_expect(is_zero_approx(previous), "camera normal no chao")
	_expect(is_zero_approx(AnimCatalog.vertical_camera_y(435.0, screen_height)), "camera nao segue a queda no abismo")
	for feet in range(299, 69, -1):
		var offset := AnimCatalog.vertical_camera_y(float(feet), screen_height)
		_expect(offset <= previous and previous - offset <= 1.001, "subida de camera continua sem saltos")
		_expect(float(feet) - offset - 101.0 >= 133.9, "cabeca fora da HUD")
		previous = offset
	for platform in Stage.platforms():
		var feet: float = platform.position.y
		var offset := AnimCatalog.vertical_camera_y(feet, screen_height)
		_expect(feet - offset >= 235.0 and feet - offset <= 300.0, "plataforma na area visivel")
		_expect(Stage.FLOOR_Y - offset <= 355.01, "piso visivel no topo das plataformas do tutorial")
		var pivot := Vector2(320.0, feet - offset - 101.0 * 0.34 * 0.5)
		var zoom_offset := AnimCatalog.nano_camera_offset(2.5, pivot, 0.0, Stage.WORLD_WIDTH, Vector2(640.0, screen_height))
		_expect(is_equal_approx(pivot.x * 2.5 + zoom_offset.x, 320.0), "zoom preserva centro horizontal")
	_expect(absf(AnimCatalog.vertical_camera_y(234.0, screen_height)) < 8.0, "pulo do chao desloca pouco a camera")

func _check_tripa_locomotion() -> void:
	var profile: Dictionary = CombatProfiles.enemy("tripa_seca")
	for state in ["idle", "walk", "run"]:
		var spec: Dictionary = AnimCatalog.enemy_spec("tripa_seca", state)
		var expected_frames: int = 6 if state == "idle" else 8
		_expect(int(spec.get("frames", 0)) == expected_frames, "Tripa: quadros de %s incorretos" % state)
		var path: String = String(spec.get("path", ""))
		_expect(ResourceLoader.exists(path), "Tripa: atlas ausente %s" % state)
		if ResourceLoader.exists(path):
			var tex: Texture2D = load(path) as Texture2D
			_expect(AnimCatalog.valid_texture(tex, spec), "Tripa: atlas invalido %s" % state)
			if tex != null:
				_expect(tex.get_width() == expected_frames * 160 and tex.get_height() == 160, "Tripa: celulas divergentes em %s" % state)
	var patrol := Vector3(0.0, 260.0, 300.0)
	var idle: Dictionary = TripaAI.step(0.0, 1.0, "idle", 0.1, 500.0, false, patrol, profile, 1.0, 0.1)
	_expect(idle["state"] == "idle" and idle["x"] == 0.0, "Tripa: pausa inicial")
	var walk: Dictionary = TripaAI.step(0.0, 1.0, "idle", 1.0, 500.0, false, patrol, profile, 1.0, 0.1)
	_expect(walk["state"] == "walk" and float(walk["x"]) > 0.0, "Tripa: patrulha")
	var run: Dictionary = TripaAI.step(100.0, 1.0, "walk", 0.5, 140.0, true, patrol, profile, 1.0, 0.1)
	_expect(run["state"] == "run" and float(run["x"]) > 100.0, "Tripa: perseguicao")
	var near: Dictionary = TripaAI.step(100.0, 1.0, "run", 0.5, 110.0, true, patrol, profile, 1.0, 0.1)
	_expect(near["state"] == "idle" and near["x"] == 100.0, "Tripa: distancia preferida")
	var retreat: Dictionary = TripaAI.step(100.0, 1.0, "idle", 0.5, 20.0, true, patrol, profile, 1.0, 0.1)
	_expect(retreat["state"] == "walk" and float(retreat["x"]) < 100.0 and retreat["direction"] == -1.0, "Tripa: recuo")
	var edge: Dictionary = TripaAI.step(259.0, 1.0, "walk", 0.5, 500.0, false, patrol, profile, 1.0, 1.0)
	_expect(edge["state"] == "idle" and edge["x"] == 260.0 and edge["direction"] == -1.0, "Tripa: limite da patrulha")
	var lost: Dictionary = TripaAI.step(100.0, -1.0, "run", 0.5, -500.0, false, patrol, profile, 1.0, 0.1)
	_expect(lost["state"] == "walk" and float(lost["x"]) < 100.0, "Tripa: retorno a patrulha")

func _check_tripa_frame_rendering() -> void:
	for state in ["idle", "walk", "run", "draw", "attack"]:
		var spec: Dictionary = AnimCatalog.enemy_spec("tripa_seca", state)
		var count: int = int(spec["frames"])
		var atlas: Image = TripaFrames.read_atlas(String(spec["path"]))
		var split: Dictionary = TripaFrames.split_atlas(atlas, count)
		_expect(not split.is_empty(), "Tripa: nao foi possivel recortar %s" % state)
		if split.is_empty():
			continue
		var right: Array = split["right"]
		var left: Array = split["left"]
		_expect(right.size() == count and left.size() == count, "Tripa: quadros ausentes em %s" % state)
		for i in range(count):
			var normal: Image = right[i]
			var flipped: Image = left[i]
			_expect(normal.get_used_rect().size.x > 0 and flipped.get_used_rect().size.x > 0, "Tripa: quadro invisivel %s/%d" % [state, i])
			var expected := normal.duplicate() as Image
			expected.flip_x()
			_expect(expected.get_data() == flipped.get_data(), "Tripa: espelhamento incorreto %s/%d" % [state, i])

func _check_tripa_projectiles() -> void:
	var scale_factor: float = CharacterScale.calibrated_pixels_for_actor("ramon_valdes", 101.0) / TripaFrames.BODY_HEIGHT
	var feet := Vector2(100.0, 300.0)
	var right: Vector2 = TripaShots.muzzle(feet, 1.0, scale_factor)
	var left: Vector2 = TripaShots.muzzle(feet, -1.0, scale_factor)
	_expect(absf(right.x + left.x - 2.0 * feet.x) < 0.01 and right.y == left.y, "Tripa: cano espelhado")
	var high: Dictionary = TripaShots.projectile(right, feet.y, 1.0, 240.0, false)
	var v: Vector2 = high["vel"]
	_expect(absf(v.length() - TripaShots.SPEED) < 0.01 and v.y == 0.0, "Tripa: tiro alto visivel")
	var standing := CombatGeometry.hurtbox(Vector2(240.0, 300.0), 11.0, 101.0)
	var crouched := CombatGeometry.hurtbox(Vector2(240.0, 300.0), 11.0, TripaShots.CROUCH_PROJECTILE_HEIGHT)
	_expect(TripaShots.hit_fraction(right, Vector2(260.0, right.y), standing) >= 0.0, "Tripa: tiro alto atinge em pe")
	_expect(TripaShots.hit_fraction(right, Vector2(260.0, right.y), crouched) < 0.0, "Tripa: agachar evita tiro alto")
	var low: Dictionary = TripaShots.projectile(right, feet.y, 1.0, 240.0, true)
	var low_vel: Vector2 = low["vel"]
	var before := Vector2(220.0, right.y + low_vel.y * (220.0 - right.x) / low_vel.x)
	var after := Vector2(260.0, right.y + low_vel.y * (260.0 - right.x) / low_vel.x)
	var airborne := CombatGeometry.hurtbox(Vector2(240.0, 244.0), 11.0, 101.0)
	_expect(TripaShots.hit_fraction(before, after, airborne) < 0.0, "Tripa: pulo evita tiro baixo")
	_expect(TripaShots.hit_fraction(before, after, standing) >= 0.0, "Tripa: tiro baixo atinge em pe")
	_expect(TripaShots.hit_fraction(right, Vector2(260.0, right.y), Rect2(180.0, 190.0, 10.0, 110.0)) >= 0.0, "Tripa: obstaculo intercepta")
	for phase in [1, 2]:
		for i in range(16):
			var pattern: Array[bool] = TripaShots.pattern(phase)
			_expect(pattern.size() >= (2 if phase == 2 else 1) and pattern.size() <= 3, "Tripa: quantidade de tiros")

func _check_checkpoint_love() -> void:
	var state: Dictionary = {}
	for i in range(60):
		state = CheckpointLove.advance(state, 0, false, 1.0 / 60.0)
	_expect(float(state["remaining"]) == 0.0 and not bool(state["played"]), "Love: passagem sem animacao")
	state = CheckpointLove.advance(state, 0, true, 0.20)
	_expect(float(state["remaining"]) == 0.0, "Love: aguarda parada minima")
	state = CheckpointLove.advance(state, 0, true, 0.09)
	_expect(absf(float(state["remaining"]) - CheckpointLove.DURATION) < 0.001, "Love: inicia apos 0,28 s")
	state = CheckpointLove.advance(state, 0, false, 0.01)
	_expect(float(state["remaining"]) == 0.0, "Love: movimento cancela imediatamente")
	state = CheckpointLove.advance(state, 0, true, 1.0)
	_expect(float(state["remaining"]) == 0.0, "Love: nao repete na mesma visita")
	state = CheckpointLove.advance(state, -1, false, 0.01)
	state = CheckpointLove.advance(state, 0, true, 0.30)
	_expect(float(state["remaining"]) > 0.0, "Love: nova visita permite reacao")
	state = CheckpointLove.advance(state, 0, true, CheckpointLove.DURATION + 0.01)
	_expect(float(state["remaining"]) == 0.0, "Love: encerra automaticamente")
	_expect(CheckpointLove.hero_frame(0.29) == -1, "Beijo: heroi aguarda o contato")
	_expect(CheckpointLove.girl_frame(CheckpointLove.KISS_AT) == 3 and CheckpointLove.hero_frame(CheckpointLove.KISS_AT) == 0, "Beijo: contato e reacao sincronizados")
	_expect(CheckpointLove.hero_frame(1.05) == 7 and CheckpointLove.girl_frame(1.05) == 5, "Beijo: finaliza os dois atores")
	# A zona de reacao tem 22 px; nunca afastar a garota para uma distancia
	# fixa maior do que a separacao original. Os pes ficam no mesmo ponto.
	var mark := Vector2(450.0, 300.0)
	var feet: Vector2 = CheckpointLove.girl_feet(mark)
	_expect(feet == Vector2(450.0, 299.0), "Beijo: pes fixos no checkpoint")
	for height in [105.04, 109.08]:
		var dest: Rect2 = CheckpointLove.girl_rect(feet, height)
		var anchor: Vector2 = dest.position + CheckpointLove.GIRL_ANCHOR * (height / CheckpointLove.GIRL_BODY_HEIGHT)
		_expect(anchor.is_equal_approx(feet), "Beijo: ancora corporal preservada")
		_expect(dest.size.x > 0.0 and dest.size.y > 0.0, "Beijo: destino positivo")
	for time in [0.0, 0.15, 0.25, 0.35, 0.48, 0.60, 1.05]:
		var right: Rect2 = CheckpointLove.girl_source(time, 1.0)
		var left: Rect2 = CheckpointLove.girl_source(time, -1.0)
		_expect(right.size == left.size and right.size.x > 0.0, "Beijo: recorte positivo nos dois lados")
		_expect(is_equal_approx(right.position.x + left.position.x, 5.0 * CheckpointLove.GIRL_CELL.x), "Beijo: ordem do atlas espelhado")
	for index in range(2):
		var atlas: Image = TutorialCast.kiss_texture(index).get_image()
		if atlas.is_compressed():
			atlas.decompress()
		atlas.convert(Image.FORMAT_RGBA8)
		for frame in range(6):
			var pose: Image = atlas.get_region(Rect2i(frame * 144, 0, 144, 128))
			var feet_rect: Rect2i = pose.get_region(Rect2i(0, 115, 144, 8)).get_used_rect()
			_expect(feet_rect.size.x > 0 and absf(feet_rect.get_center().x - 72.0) <= 3.0, "Beijo: pes alinhados quadro %d" % frame)
	for index in range(2):
		var kiss_tex: Texture2D = TutorialCast.kiss_texture(index)
		_expect(kiss_tex != null and kiss_tex.get_width() == 864 and kiss_tex.get_height() == 128, "Beijo: atlas seis quadros")
	_expect(TutorialCast.kiss_texture(0) != TutorialCast.kiss_texture(1), "Beijo: dois figurinos")
	var spec: Dictionary = AnimCatalog.chapolin_spec("love")
	_expect(int(spec["frames"]) == 8 and not bool(spec["loop"]), "Love: oito quadros sem loop")
	var path: String = String(spec["path"])
	_expect(ResourceLoader.exists(path), "Love: atlas ausente")
	if ResourceLoader.exists(path):
		var tex: Texture2D = load(path) as Texture2D
		_expect(tex != null and tex.get_width() == 896 and tex.get_height() == 112, "Love: atlas 896x112")

func _check_final_environment() -> void:
	_expect(FinalEnvironment.FLOOR.get_size() == Vector2(384, 60), "Final ENV: atlas piso")
	_expect(FinalEnvironment.DECK.get_size() == Vector2(384, 18), "Final ENV: atlas plataformas")
	_expect(FinalEnvironment.PROPS.get_size() == Vector2(240, 64), "Final ENV: atlas aderecos")
	_expect(FinalEnvironment.CRATE.get_size() == Vector2(36, 36), "Final ENV: caixa")
	_expect(FinalEnvironment.FRAGILE.get_size() == Vector2(22, 44), "Final ENV: painel fragil")
	for i in range(4):
		_expect(FinalEnvironment.act_at(float(FinalEnvironment.ACT_STARTS[i])) == i, "Final ENV: paleta por ato")
		var src: Rect2 = FinalEnvironment.tile_source(i, 13.0, true)
		_expect(src.position.x == float(i) * 96.0 and src.size == Vector2(13, 60), "Final ENV: recorte final sem transbordar")
	for prop in FinalEnvironment.DRESSING:
		_expect(prop.x >= 0.0 and prop.x <= Stage.WORLD_WIDTH and prop.y >= 0.0 and prop.y < 5.0, "Final ENV: adereco dentro do set")
	_expect(Stage.ground().size() == 4 and Stage.platforms().size() == 6 and Stage.checkpoints().size() == 1, "Final ENV: geometria original")

func _check_modern_retro_environment() -> void:
	_expect(FinalEnvironment.FLOOR_VARIANTS.get_size() == Vector2(1152, 60), "ENV 001A: 12 variantes de piso")
	_expect(FinalEnvironment.DECK_VARIANTS.get_size() == Vector2(1152, 18), "ENV 001A: 12 variantes de plataforma")
	_expect(FinalEnvironment.HORIZON.get_size() == Vector2(2048, 120), "ENV 001A: horizonte")
	_expect(FinalEnvironment.CITY_STRIP.get_size() == Vector2(3072, 190), "ENV 001A: cidade continua")
	_expect(FinalEnvironment.DRESSING_V2.get_size() == Vector2(512, 96), "ENV 001A: oito aderecos")
	_expect(FinalEnvironment.EXIT.get_size() == Vector2(130, 100), "ENV 001A: porta com dois estados")
	_expect(FinalEnvironment.GLOW.get_size() == Vector2(128, 128), "ENV 001A: luz")
	_expect(FinalEnvironment.CONTACT_SHADOW.get_size() == Vector2(128, 32), "ENV 001A: sombra")
	for a in range(4):
		for i in range(15):
			var src: Rect2 = FinalEnvironment.variant_source(a, i, 13.0, true)
			_expect(src.position.x >= float(a * 288) and src.end.x <= float((a + 1) * 288) and src.size == Vector2(13, 60), "ENV 001A: recorte por ato")
	for item in FinalEnvironment.ARCHITECTURE:
		_expect(item.x >= 0.0 and item.x <= Stage.WORLD_WIDTH and item.y >= 0.0 and item.y < 8.0, "ENV 001A: arquitetura")
	_expect(Stage.ropes().size() == 2 and Stage.ladders().size() == 4 and Stage.moving_platforms().size() == 2 and Stage.fragile_walls().size() == 2, "ENV 001A: estrutura preservada")

func _check_premium_tiles() -> void:
	_expect(PremiumTiles.ATLAS.get_size() == Vector2(1024, 675), "CA-ART-TILE: atlas original")
	_expect(PremiumTiles.PANORAMA.get_size() == Vector2(529, 164), "CA-ART-TILE: panorama")
	_expect(PremiumTiles.REGIONS.size() == 53, "CA-ART-TILE: regioes registradas")
	var atlas_bounds := Rect2(Vector2.ZERO, PremiumTiles.ATLAS.get_size())
	for key in PremiumTiles.REGIONS:
		var src: Rect2 = PremiumTiles.region(String(key))
		_expect(atlas_bounds.encloses(src) and src.size.x > 0.0 and src.size.y > 0.0, "CA-ART-TILE: recorte %s" % key)
	for i in range(48):
		var full: Rect2 = PremiumTiles.surface_region(true, i, 48.0, 48.0)
		var partial: Rect2 = PremiumTiles.surface_region(true, i, 13.0, 48.0)
		_expect(full.encloses(partial) and is_equal_approx(partial.size.x, full.size.x * 13.0 / 48.0), "CA-ART-TILE: recorte sem alterar colisao")
	_expect(Stage.ground().size() == 4 and Stage.platforms().size() == 6 and Stage.checkpoints().size() == 1, "CA-ART-TILE: mapa preservado")

func _check_premium_hud() -> void:
	_expect(PremiumHud.ATLAS.get_size() == Vector2(512, 326), "HUD premium: atlas")
	var bounds := Rect2(Vector2.ZERO, PremiumHud.ATLAS.get_size())
	for key in PremiumHud.REGIONS:
		_expect(bounds.encloses(PremiumHud.region(String(key))), "HUD premium: recorte " + String(key))
	var layout := [PremiumHud.PORTRAIT, PremiumHud.LIFE_RECT, PremiumHud.BAR, PremiumHud.HAMMER_RECT, PremiumHud.HORN_RECT, PremiumHud.NANO_RECT, PremiumHud.MEDAL_RECT, PremiumHud.COLLECT_RECT, PremiumHud.MENU_RECT, PremiumHud.PAUSE_RECT]
	for i in range(3):
		layout.append(PremiumHud.heart_rect(i))
	for i in range(layout.size()):
		var current: Rect2 = layout[i]
		_expect(Rect2(0, 0, 640, 60).encloses(current), "HUD premium: zona superior")
		for j in range(i + 1, layout.size()):
			_expect(not current.intersects(layout[j]), "HUD premium: sem sobreposicao")
	_expect(PremiumHud.recharge(false, 0.0, 3.0) == 0.0, "HUD premium: ferramenta bloqueada")
	_expect(is_equal_approx(PremiumHud.recharge(true, 1.5, 3.0), 0.5), "HUD premium: recarga")
	_expect(PremiumHud.recharge(true, 0.0, 3.0) == 1.0, "HUD premium: pronta")

func _check_premium_parallax() -> void:
	_expect(PremiumParallax.ATLAS.get_size() == Vector2(528, 984), "PARALLAX: atlas 6 camadas")
	var bounds := Rect2(Vector2.ZERO, PremiumParallax.ATLAS.get_size())
	for i in range(PremiumParallax.NAMES.size()):
		_expect(bounds.encloses(PremiumParallax.region(i)), "PARALLAX: recorte valido")
		if i > 0:
			_expect(PremiumParallax.factor(i) > PremiumParallax.factor(i - 1), "PARALLAX: profundidade ordenada")
		for cam in [0.0, 630.0, 2040.0, 3320.0, 4160.0]:
			var v: float = PremiumParallax.view_offset(i, cam, 100.0)
			var panels: Vector2i = PremiumParallax.panel_range(v, 640.0)
			_expect(float(panels.x) * PremiumParallax.PANEL_WIDTH - v <= 0.0 and float(panels.y + 1) * PremiumParallax.PANEL_WIDTH - v >= 640.0, "PARALLAX: cobertura horizontal")
			for panel in range(panels.x, panels.y):
				var start: float = PremiumParallax.panel_origin(panel, v)
				var next: float = PremiumParallax.panel_origin(panel + 1, v)
				var right: float = start if PremiumParallax.panel_mirrored(panel) else start + PremiumParallax.PANEL_WIDTH
				var left: float = next - PremiumParallax.PANEL_WIDTH if PremiumParallax.panel_mirrored(panel + 1) else next
				_expect(is_equal_approx(right, left), "PARALLAX: paineis sem vao")
	_expect(is_equal_approx(PremiumParallax.cloud_drift(10.0), 12.5), "PARALLAX: nuvem animada")
	_expect(PremiumParallax.FOREGROUND_TOP > Stage.FLOOR_Y, "PARALLAX: primeiro plano abaixo do piso")
	for item in PremiumParallax.FOREGROUND:
		var x: float = float(item[0])
		var in_ground := false
		for ground in Stage.ground():
			if x - 40.0 >= ground.position.x and x + 40.0 <= ground.end.x:
				in_ground = true
		_expect(in_ground, "PARALLAX: adereco fora de vao")

func _check_premium_lighting() -> void:
	_expect(PremiumLighting.ATLAS.get_size() == Vector2(512, 256), "LIGHT: atlas")
	var bounds := Rect2(Vector2.ZERO, PremiumLighting.ATLAS.get_size())
	for key in PremiumLighting.REGIONS:
		_expect(bounds.encloses(PremiumLighting.region(String(key))), "LIGHT: recorte valido")
	for i in range(4):
		_expect(PremiumLighting.act_at(float(PremiumLighting.ACT_STARTS[i])) == i, "LIGHT: atmosfera por ato")
	for lamp in PremiumLighting.LAMPS:
		_expect(lamp.x >= 0.0 and lamp.x <= Stage.WORLD_WIDTH and lamp.y + lamp.w <= Stage.FLOOR_Y, "LIGHT: feixe dentro da fase")
		for elapsed in [0.0, 1.0, 15.0, 120.0]:
			var pulse: float = PremiumLighting.intensity(elapsed, lamp.x)
			_expect(pulse >= 0.87 and pulse <= 1.01, "LIGHT: intensidade sem estrobo")
	var src := Rect2(0, 0, 128, 128)
	var dest := Rect2(0, 0, 100, 20)
	var partial := PremiumLighting.clipped_region(src, dest, Rect2(50, 10, 100, 20))
	_expect(partial.is_equal_approx(Rect2(64, 64, 64, 64)), "LIGHT: recorte no piso")
	_expect(PremiumLighting.clipped_region(src, dest, Rect2(110, 0, 20, 20)).size == Vector2.ZERO, "LIGHT: nao iluminar vao")
	_expect(PremiumLighting.visible(100.0, 50.0, 0.0, 640.0) and not PremiumLighting.visible(4000.0, 50.0, 0.0, 640.0), "LIGHT: culling")

func _check_premium_vfx() -> void:
	_expect(PremiumVfx.ATLAS.get_size() == Vector2(768, 576), "VFX: atlas 48 quadros")
	var bounds := Rect2(Vector2.ZERO, PremiumVfx.ATLAS.get_size())
	for i in range(PremiumVfx.FRAME_NAMES.size()):
		_expect(bounds.encloses(PremiumVfx.region(i)) and bounds.encloses(PremiumVfx.region(i, true)), "VFX: recorte normal/espelho")
	for key in PremiumVfx.SPECS:
		var data: Dictionary = PremiumVfx.spec(String(key))
		_expect(float(data["duration"]) > 0.0, "VFX: duracao")
		for frame in data["frames"]:
			_expect(int(frame) >= 0 and int(frame) < PremiumVfx.FRAME_NAMES.size(), "VFX: frame existente")
		_expect(PremiumVfx.frame_at(String(key), 0.0) == int(data["frames"][0]), "VFX: quadro inicial")
		_expect(PremiumVfx.frame_at(String(key), 1.0) == int(data["frames"][-1]), "VFX: quadro final")
	var fx = Feedback.new()
	for i in range(100):
		fx.visual("punch", Vector2.ZERO)
	_expect(fx.visuals.size() == Feedback.VISUAL_LIMIT, "VFX: limite")
	fx.tick(2.0)
	_expect(fx.visuals.is_empty(), "VFX: expiracao")
	fx.visual("horn", Vector2.ZERO)
	fx.reset()
	_expect(fx.visuals.is_empty(), "VFX: reset")

func _check_premium_enemies() -> void:
	_expect(PremiumEnemies.ATLAS.get_size() == Vector2(2880, 320), "ENEMY: atlas de 30 poses")
	var bounds := Rect2(Vector2.ZERO, PremiumEnemies.ATLAS.get_size())
	for row in range(2):
		for frame in range(15):
			_expect(bounds.encloses(PremiumEnemies.region(row, frame)) and bounds.encloses(PremiumEnemies.region(row, frame, true)), "ENEMY: recortes positivos")
	var feet := Vector2(100.0, 300.0)
	var dest: Rect2 = PremiumEnemies.destination(feet, 103.95)
	_expect((dest.position + PremiumEnemies.ANCHOR * (103.95 / PremiumEnemies.BODY_HEIGHT)).is_equal_approx(feet), "ENEMY: apoio constante")
	_expect(PremiumEnemies.frame_at("attack", 0.0, 0.0, 0.58, 0.0, 0.55) == 8, "ENEMY: golpe no impacto")
	_expect(PremiumEnemies.frame_at("death", 0.0, 0.0, 0.58, 0.55, 0.55) == 11, "ENEMY: inicio de queda")
	_expect(PremiumEnemies.frame_at("death", 0.5, 0.0, 0.58, 0.01, 0.55) == 14, "ENEMY: fim de queda")
	_expect(Stage.enemy_types() == ["capanga_leve", "capanga", "capanga", "tripa_seca"], "ENEMY: elenco original")

func _check_premium_hazards() -> void:
	_expect(PremiumHazards.ATLAS.get_size() == Vector2(1024, 794), "HAZARD: atlas")
	_expect(PremiumHazards.REGIONS.size() == 40, "HAZARD: biblioteca de recortes")
	var bounds := Rect2(Vector2.ZERO, PremiumHazards.ATLAS.get_size())
	for key in PremiumHazards.REGIONS:
		var src: Rect2 = PremiumHazards.region(String(key))
		_expect(src.size.x > 0.0 and src.size.y > 0.0 and bounds.encloses(src), "HAZARD: recorte " + String(key))
	_expect(PremiumHazards.barrel_frame(0.0) == "barrel" and PremiumHazards.barrel_frame(0.2) == "barrel_roll", "HAZARD: quadros do barril")
	_expect(Stage.ladders().size() == 4 and Stage.ropes().size() == 2 and Stage.moving_platforms().size() == 2, "HAZARD: estrutura original")
	_expect(Stage.crates().size() == 3 and Stage.fragile_walls().size() == 2 and Stage.puzzle_gates().size() == 1, "HAZARD: mecanismos originais")

func _check_rope_physics() -> void:
	var slow := RopePhysics.capture_omega(Vector2(100.0, 0.0), 0.0, 100.0, 0.0)
	var fast := RopePhysics.capture_omega(Vector2(290.0, 0.0), 0.0, 100.0, 0.0)
	_expect(fast > slow * 2.0, "corda: corrida transfere mais impulso que caminhada")
	_expect(is_equal_approx(-fast, RopePhysics.capture_omega(Vector2(-290.0, 0.0), 0.0, 100.0, 0.0)), "corda: captura simetrica")
	_expect(is_zero_approx(RopePhysics.capture_omega(Vector2(0.0, 300.0), 0.0, 100.0, 0.0)), "corda: impacto radial nao cria velocidade lateral")
	_expect(RopePhysics.capture_omega(Vector2(0.0, 300.0), 0.45, 100.0, 0.0) < 0.0, "corda: queda inclinada transfere componente tangencial")
	_expect(RopePhysics.change_grip(1.0, 100.0, 80.0) > 1.0, "corda: subir acelera o pendulo")
	_expect(RopePhysics.change_grip(1.0, 80.0, 100.0) < 1.0, "corda: descer desacelera o pendulo")
	var rising := RopePhysics.launch(0.55, 2.0, 100.0)
	var falling := RopePhysics.launch(-0.55, 2.0, 100.0)
	_expect(rising.x > 0.0 and rising.y < falling.y, "corda: soltar na subida ganha altura")
	_expect(RopePhysics.launch(-0.55, -2.0, 100.0).x < 0.0, "corda: impulso de soltura para esquerda")
	var state := Vector2(0.0, fast)
	var peak := 0.0
	for i in range(120):
		state = RopePhysics.step(state, 100.0, 0.0, 1.0 / 60.0, true)
		peak = maxf(peak, absf(state.x))
	_expect(peak > 0.35 and peak <= RopePhysics.MAX_ANGLE, "corda: impulso inicial balanca sem joystick")
	var powered := RopePhysics.step(Vector2.ZERO, 100.0, 1.0, 0.1, true)
	var braking := RopePhysics.step(Vector2(0.0, 1.0), 100.0, -1.0, 0.1, true)
	_expect(powered.y > 0.0 and braking.y < 1.0, "corda: comando acelera e freia")
	var free := RopePhysics.step(Vector2(0.65, 0.8), 146.0, 0.0, 1.0 / 60.0, false)
	_expect(absf(free.x) > 0.5, "corda: nao volta ao centro instantaneamente ao soltar")
	for i in range(720):
		free = RopePhysics.step(free, 146.0, 0.0, 1.0 / 60.0, false)
	_expect(free.length() < 0.03, "corda: amortecimento livre converge ao repouso")
	var a := Vector2(0.1, fast)
	var b := a
	for i in range(30):
		a = RopePhysics.step(a, 100.0, 0.35, 1.0 / 30.0, true)
	for i in range(60):
		b = RopePhysics.step(b, 100.0, 0.35, 1.0 / 60.0, true)
	_expect(a.distance_to(b) < 0.01, "corda: integracao equivalente a 30 e 60 FPS")

func _check_hazard_render_bounds() -> void:
	# A grade fechada de 198 px precisa de somente sete chamadas de desenho.
	_expect(PremiumHazards.segment_count(198.0, 30.0) == 7, "FREEZE: grade fechada tem sete segmentos")
	_expect(PremiumHazards.segment_count(180.0, 30.0) == 6, "FREEZE: grade sem segmento vazio")
	_expect(PremiumHazards.segment_count(1.0, 30.0) == 1, "FREEZE: grade parcial")
	_expect(PremiumHazards.segment_count(0.0, 30.0) == 0, "FREEZE: altura zero")
	_expect(PremiumHazards.segment_count(198.0, 0.0) == 0, "FREEZE: passo zero")
	_expect(PremiumHazards.segment_count(198.0, -1.0) == 0, "FREEZE: passo negativo")
	_expect(PremiumHazards.segment_count(INF, 30.0) == 0, "FREEZE: altura infinita")
	_expect(PremiumHazards.segment_count(198.0, NAN) == 0, "FREEZE: passo invalido")
	_expect(PremiumHazards.segment_count(100000.0, 1.0) == PremiumHazards.MAX_DRAW_SEGMENTS, "FREEZE: limite absoluto")
	var gate := Stage.puzzle_gates()[0]
	var total := 0.0
	for i in range(PremiumHazards.segment_count(gate.size.y, 30.0)):
		total += minf(30.0, gate.size.y - float(i) * 30.0)
	_expect(is_equal_approx(total, gate.size.y), "FREEZE: arte cobre grade inteira")
