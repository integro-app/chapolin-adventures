extends RefCounted

# Verificacoes leves executadas na inicializacao. Nao mudam gameplay:
# apenas denunciam regressao estrutural antes que ela vire bug silencioso.

static func validate(stage, enemy_types: Array[String]) -> Array[String]:
	var errors: Array[String] = []

	if stage.ground().size() < 4:
		errors.append("FASE: segmentos de piso abaixo da baseline")
	if stage.sections().size() != 4:
		errors.append("NARRATIVA: Cidade de Papelao deve possuir 4 atos nao bloqueantes")
	if stage.crates().size() != 3:
		errors.append("FASE: quantidade de caixas mudou da baseline (3)")
	if stage.pressure_plates().size() < 1:
		errors.append("FASE: placa de pressao ausente")
	if stage.golden_hearts().size() < 10:
		errors.append("FASE: trilha de coracoes dourados abaixo da baseline")
	if stage.puzzle_gates().size() < 1:
		errors.append("FASE: grade da placa ausente")
	if stage.levers().size() < 2:
		errors.append("FASE: alavancas obrigatorias ausentes")
	if stage.moving_platforms().size() < 2:
		errors.append("FASE: plataformas moveis ausentes")
	if stage.ladders().size() < 4:
		errors.append("FASE: escadas abaixo da baseline")
	if stage.ropes().size() < 2:
		errors.append("FASE: cordas abaixo da baseline")
	if stage.ledge_grab_points().size() < 2:
		errors.append("FASE: pontos de borda abaixo da baseline")
	if stage.nano_pickups().size() < 1 or stage.nano_tunnels().size() < 1:
		errors.append("FASE: fluxo da Nanicolina incompleto")
	if stage.fragile_walls().size() < 2 or stage.secret_rewards().size() < 2:
		errors.append("FASE: segredos da Marreta incompletos")

	if stage.lessons().size() != 16 or stage.checkpoints().size() != 1:
		errors.append("TUTORIAL: roteiro ou checkpoints incompletos")
	var patrols: Array[Vector3] = stage.enemy_patrols()
	if patrols.size() != enemy_types.size():
		errors.append("INIMIGOS: enemy_types nao corresponde a enemy_patrols")
	if stage.metadata().get("environment", "") == "CA-W01-ENV-001":
		if enemy_types.has("tripa_seca") or bool(stage.metadata().get("boss_required", true)):
			errors.append("TUTORIAL: chefe classe A deve ficar reservado para fase 08")

	if stage.platforms().size()!=8 or stage.impulse_pads().size()!=3 or stage.bonus_routes().size()!=2:
		errors.append("LAYOUT: plataformas ou rotas bonus divergentes")
	if stage.golden_hearts().size()!=39 or stage.medals().size()!=6 or stage.secret_rewards().size()!=2:
		errors.append("SAVE: indices de coletaveis divergentes")
	if stage.story_dialogue("intro").size()!=5 or stage.story_dialogue("checkpoint").size()!=3 or stage.story_dialogue("rescue").size()!=4:
		errors.append("HISTORIA: cenas incompletas")
	for route in stage.bonus_routes():
		if int(route["pad"])<0 or int(route["pad"])>=stage.impulse_pads().size() or int(route["platform"])<0 or int(route["platform"])>=stage.platforms().size():
			errors.append("LAYOUT: indice de rota invalido")
	var required_assets := [
		"res://assets/stage/ca_w01_env_001/atlas.webp",
		"res://assets/stage/ca_w01_env_001/parallax.webp",
		"res://assets/chapolin_idle.png",
		"res://assets/stage/ca_final_env_001/floor_atlas.svg",
		"res://assets/stage/ca_final_env_001/deck_atlas.svg",
		"res://assets/stage/ca_final_env_001/props_atlas.svg",
		"res://assets/stage/ca_final_env_001/crate.svg",
		"res://assets/stage/ca_final_env_001/fragile.svg",
		"res://assets/stage/ca_art_tile_001/atlas.webp",
		"res://assets/stage/ca_art_tile_001/panorama.webp",
		"res://assets/stage/ca_final_env_001a/floor_variants.svg",
		"res://assets/stage/ca_final_env_001a/platform_variants.svg",
		"res://assets/stage/ca_final_env_001a/horizon.svg",
		"res://assets/stage/ca_final_env_001a/city_strip.svg",
		"res://assets/stage/ca_final_env_001a/dressing.svg",
		"res://assets/stage/ca_final_env_001a/exit_atlas.svg",
		"res://assets/stage/ca_final_env_001a/lamp_glow.svg",
		"res://assets/stage/ca_final_env_001a/contact_shadow.svg",
		"res://assets/chapolin/love.webp",
		"res://assets/cast/checkpoint_kiss_red.webp",
		"res://assets/cast/checkpoint_kiss_purple.webp",
		"res://assets/chapolin/walk.png",
		"res://assets/chapolin/run.png",
		"res://assets/chapolin/jump.png",
		"res://assets/chapolin/hammer_attack.webp",
		"res://assets/chapolin/attack_1.webp",
		"res://assets/chapolin/attack_2.webp",
		"res://assets/chapolin/attack_3.webp",
		"res://assets/enemies/tripa_seca/idle.webp",
		"res://assets/enemies/tripa_seca/walk.webp",
		"res://assets/enemies/tripa_seca/run.webp",
		"res://assets/enemies/tripa_seca/draw.webp",
		"res://assets/enemies/tripa_seca/attack.webp",
		"res://assets/cast/checkpoint_red.png",
		"res://assets/cast/checkpoint_purple.png",
		"res://assets/cast/enemy_light.png",
		"res://assets/cast/enemy_medium.png",
		"res://assets/cast/npc_worker.png",
		"res://assets/hud/v5/premium_atlas.webp",
		"res://assets/hud/v4/hud_bar_clean.webp",
		"res://assets/hud/v4/hud_status_icons.webp",
		"res://assets/hud/v3/hud_icons.webp",
		"res://assets/hud/v3/hud_controls.webp",
		"res://assets/audio/ca_f01_audio_001/menu.wav",
		"res://assets/audio/ca_f01_audio_001/street.wav",
		"res://assets/audio/ca_f01_audio_001/mischief.wav",
		"res://assets/audio/ca_f01_audio_001/victory.wav",
		"res://assets/audio/ca_f01_audio_001/ambience.wav",
		"res://assets/audio/ca_f01_audio_001/spring.wav",
		"res://assets/audio/ca_f01_audio_001/step_wood.wav",
		"res://assets/audio/ca_f01_audio_001/step_street.wav",
		"res://assets/audio/ca_f01_audio_001/rope.wav"
	]
	for path in required_assets:
		if not FileAccess.file_exists(path) and not ResourceLoader.exists(path):
			errors.append("ASSET ESSENCIAL AUSENTE: %s" % path)

	return errors
