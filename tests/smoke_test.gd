extends SceneTree

const Stage = preload("res://scripts/stage_test.gd")
const CombatProfiles = preload("res://scripts/combat_profiles.gd")
const Progression = preload("res://scripts/progression.gd")
const RegressionGuard = preload("res://scripts/regression_guard.gd")
const CombatGeometry = preload("res://scripts/combat_geometry.gd")
const CharacterScale = preload("res://scripts/character_scale.gd")
const ItemProfiles = preload("res://scripts/item_profiles.gd")
const BossDirector = preload("res://scripts/boss_director.gd")

var failures: Array[String] = []

func _init() -> void:
	_check_stage()
	_check_combat()
	_check_combat_geometry()
	_check_official_rules()
	_check_boss_director()
	_check_progression()
	_check_assets()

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
