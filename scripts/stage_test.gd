extends RefCounted
# Fase 1 oficial: tutorial em quatro atos, com geometria separada da jogabilidade.
# Mantém cenário e jogabilidade separados para acrescentar fases depois.
const WORLD_WIDTH := 4800.0
const FLOOR_Y := 300.0
const RESPAWN := Vector2(120.0, 300.0)
# CA-CP-SYSTEM-001: unico checkpoint, em piso seguro, apos a primeira corda.
const MAIN_CHECKPOINT := Vector2(2100.0, 300.0)
const CHECKPOINT_LAYOUT_VERSION := 2
const STORY_EVENT := Vector2(2880.0, 300.0)

static func metadata() -> Dictionary:
	return {
		"id": "prologo_cidade_papelao",
		"world_id": "world_01",
		"world_title": "CIDADE DE PAPELAO E ESTUDIOS",
		"stage_number": 1,
		"stage_title": "QUEM PODERA ME DEFENDER?",
		"environment": "CA-W01-ENV-001",
		"boss_required": false,
		"checkpoint_girl_id": "CA-CP-GIRL-BASE-001",
		"checkpoint_variant": "red"
	}

# Atos narrativos nao bloqueantes. Servem apenas para ritmo, HUD e direcao
# cinematografica; nunca criam colisao, grade ou requisito de progressao.
static func sections() -> Array[Dictionary]:
	return [
		{"x": 0.0, "title": "ATO I", "subtitle": "ENSAIO NOS BASTIDORES"},
		{"x": 860.0, "title": "ATO II", "subtitle": "AS ARMADILHAS DO ESTUDIO"},
		{"x": 2040.0, "title": "ATO III", "subtitle": "FIGURANTES EM ACAO"},
		{"x": 3320.0, "title": "ATO FINAL", "subtitle": "O RESGATE"}
	]

static func ground() -> Array[Rect2]:
	return [
		Rect2(0.0, 300.0, 520.0, 60.0),
		Rect2(630.0, 300.0, 1150.0, 60.0),
		Rect2(2040.0, 300.0, 1030.0, 60.0),
		Rect2(3320.0, 300.0, 1480.0, 60.0)
	]

static func platforms() -> Array[Rect2]:
	return [
		Rect2(880.0, 180.0, 240.0, 18.0),
		Rect2(1185.0, 207.0, 180.0, 18.0),
		Rect2(2300.0, 245.0, 116.0, 18.0),
		Rect2(2465.0, 210.0, 90.0, 18.0),
		Rect2(3532.0, 200.0, 228.0, 18.0),
		Rect2(3760.0, 251.0, 155.0, 18.0),
		Rect2(318.0, 160.0, 132.0, 18.0),
		Rect2(4142.0, 168.0, 134.0, 18.0)
	]

static func platform_kind(surface: Rect2) -> String:
	match int(surface.position.x):
		1185, 3760, 318, 4142: return "balcony"
		3532: return "terrace"
		2300, 2465: return "loading"
	return "scaffold"

# Optional bounce surfaces above safe ground. No change to mandatory traversal.
static func impulse_pads() -> Array[Dictionary]:
	return [
		{"rect": Rect2(200, 250, 66, 16), "kind": "awning_red", "speed": 490.0},
		{"rect": Rect2(1136, 250, 48, 16), "kind": "awning_yellow", "speed": 510.0},
		{"rect": Rect2(3934, 264, 108, 12), "kind": "seesaw", "speed": 530.0}
	]

# Optional bonus balconies are reached via the existing bounce props.
# Their geometry is one-way, so the street stays open and no new ledge grabs
# are introduced in these spring routes.
static func bonus_routes() -> Array[Dictionary]:
	return [
		{"pad": 0, "platform": 6, "label": "SACADA BONUS", "hint": "Use o toldo e segure DIREITA para a sacada!"},
		{"pad": 2, "platform": 7, "label": "VARANDA BONUS", "hint": "Quicar na gangorra leva a varanda!"}
	]

# Non-blocking studio jokes, once per attempt, no damage or rewards.
static func comic_cues() -> Array[Dictionary]:
	return [
		{"x": 680.0, "text": "CORTA! ... ERA PRA PULAR?"},
		{"x": 4580.0, "text": "NINGUEM SE AFOBE!"}
	]

static func crates() -> Array[Rect2]:
	return [
		Rect2(1440.0, 264.0, 36.0, 36.0),
		Rect2(3450.0, 266.0, 34.0, 34.0),
		Rect2(4060.0, 266.0, 34.0, 34.0)
	]

static func low_beams() -> Array[Rect2]:
	return [
		Rect2(735.0, 187.0, 100.0, 45.0),
		Rect2(1380.0, 187.0, 32.0, 23.0),
		Rect2(3395.0, 187.0, 34.0, 23.0)
	]

static func ladders() -> Array[Rect2]:
	return [
		Rect2(935.0, 180.0, 22.0, 120.0),
		Rect2(1270.0, 207.0, 22.0, 93.0),
		Rect2(2355.0, 245.0, 22.0, 55.0),
		Rect2(3605.0, 200.0, 22.0, 100.0)
	]

static func ropes() -> Array[Vector3]:
	return [
		Vector3(1910.0, 94.0, 146.0),
		Vector3(3195.0, 94.0, 146.0)
	]

static func pressure_plates() -> Array[Rect2]:
	return [
		Rect2(1540.0, 296.0, 44.0, 4.0)
	]

static func puzzle_gates() -> Array[Rect2]:
	return [
		Rect2(1650.0, 102.0, 18.0, 198.0)
	]

static func medals() -> Array[Vector2]:
	return [
		Vector2(382.0, 126.0),
		Vector2(990.0, 150.0),
		Vector2(1220.0, 176.0),
		Vector2(2490.0, 180.0),
		Vector2(4205.0, 135.0),
		Vector2(3730.0, 172.0)
	]

static func golden_hearts() -> Array[Vector2]:
	return [
		Vector2(190.0, 270.0),
		Vector2(265.0, 169.0),
		Vector2(335.0, 128.0),
		Vector2(426.0, 128.0),
		Vector2(490.0, 255.0),
		Vector2(574.0, 235.0),
		Vector2(650.0, 270.0),
		Vector2(755.0, 274.0),
		Vector2(815.0, 274.0),
		Vector2(895.0, 270.0),
		Vector2(970.0, 152.0),
		Vector2(1090.0, 155.0),
		Vector2(1205.0, 165.0),
		Vector2(1330.0, 177.0),
		Vector2(1515.0, 270.0),
		Vector2(1580.0, 270.0),
		Vector2(1730.0, 270.0),
		Vector2(1908.0, 206.0),
		Vector2(2055.0, 270.0),
		Vector2(2125.0, 270.0),
		Vector2(2300.0, 270.0),
		Vector2(2350.0, 215.0),
		Vector2(2490.0, 180.0),
		Vector2(2530.0, 180.0),
		Vector2(2680.0, 270.0),
		Vector2(2770.0, 278.0),
		Vector2(2860.0, 270.0),
		Vector2(3040.0, 270.0),
		Vector2(3195.0, 208.0),
		Vector2(3340.0, 270.0),
		Vector2(3400.0, 270.0),
		Vector2(3500.0, 270.0),
		Vector2(3635.0, 170.0),
		Vector2(3750.0, 170.0),
		Vector2(3860.0, 222.0),
		Vector2(4005.0, 178.0),
		Vector2(4150.0, 137.0),
		Vector2(4255.0, 135.0),
		Vector2(4670.0, 270.0)
	]

static func checkpoint() -> Vector2:
	return MAIN_CHECKPOINT

static func exit_door() -> Rect2:
	return Rect2(4695.0, 200.0, 65.0, 100.0)

static func enemy_patrols() -> Array[Vector3]:
	return [
		Vector3(2200.0, 2280.0, 300.0),
		Vector3(2480.0, 2540.0, 210.0),
		Vector3(3565.0, 3695.0, 300.0),
		Vector3(4385.0, 4510.0, 300.0)
	]

static func enemy_types() -> Array[String]:
	return [
		"capanga_leve",
		"capanga",
		"capanga",
		"capanga_leve"
	]

static func moving_obstacles() -> Array[Vector3]:
	return [
		Vector3(2600.0, 2630.0, 300.0),
		Vector3(3805.0, 3885.0, 300.0)
	]

static func combat_pickups() -> Array[Vector3]:
	return [
		Vector3(875.0, 270.0, 1.0),
		Vector3(2320.0, 270.0, 2.0),
		Vector3(2300.0, 270.0, 4.0),
		Vector3(3380.0, 270.0, 3.0),
		Vector3(4100.0, 270.0, 5.0),
		Vector3(4305.0, 270.0, 1.0)
	]

static func nano_pickups() -> Array[Vector2]:
	return [
		Vector2(2675.0, 270.0),
		Vector2(2840.0, 270.0)
	]

static func nano_tunnels() -> Array[Rect2]:
	return [
		Rect2(2730.0, 108.0, 70.0, 156.0)
	]

static func ledge_grab_points() -> Array[Vector3]:
	# Toda plataforma fixa alta o suficiente aceita as duas direcoes.
	# Plataformas baixas continuam com salto normal: a pose pendurada
	# completa atravessaria o piso.
	var points: Array[Vector3] = []
	for platform in platforms():
		if int(platform.position.x) in [318, 4142]:
			continue
		if FLOOR_Y - platform.position.y < 90.0 or platform.size.x < 80.0:
			continue
		points.append(Vector3(platform.position.x, platform.position.y, 1.0))
		points.append(Vector3(platform.end.x, platform.position.y, -1.0))
	return points

static func moving_platforms() -> Array[Dictionary]:
	return [
		{"min_x": 2385.0, "max_x": 2460.0, "y": 229.0, "width": 70.0, "speed": 45.0},
		{"min_x": 3005.0, "max_x": 3320.0, "y": 252.0, "width": 84.0, "speed": 82.0}
	]

static func levers() -> Array[Vector3]:
	return [
		Vector3(2920.0, 300.0, 1.0),
		Vector3(3035.0, 300.0, 2.0)
	]

static func lever_gate() -> Rect2:
	return Rect2(2975.0, 102.0, 16.0, 198.0)

static func fragile_walls() -> Array[Rect2]:
	return [
		Rect2(1040.0, 136.0, 22.0, 44.0),
		Rect2(3710.0, 156.0, 22.0, 44.0)
	]

static func secret_rewards() -> Array[Vector2]:
	return [
		Vector2(1085.0, 150.0),
		Vector2(3745.0, 170.0)
	]

static func story_dialogue(scene_id: String) -> Array[Dictionary]:
	match scene_id:
		"intro":
			return [
				{"speaker":"NARRADOR","line1":"Um ensaio de televisão parecia tranquilo...","line2":"Até que os cenários saíram do controle!","shot":"wide"},
				{"speaker":"MORADORA","line1":"Socorro! Os capangas fecharam a saída!","line2":"Oh! E agora, quem poderá me defender?","shot":"woman"},
				{"speaker":"CHAPOLIN","line1":"Eu! O Chapolin Colorado!","line2":"Não se afobe! Sigam-me os bons!","shot":"entrance"},
				{"speaker":"MORADORA","line1":"Cuidado com as armadilhas do estúdio!","line2":"Vou procurar uma saída do outro lado.","shot":"two"},
				{"speaker":"CHAPOLIN","line1":"Deixe comigo! Primeiro, vamos por partes.","line2":"Até o cenário precisa de um ensaio!","shot":"two"}
			]
		"checkpoint":
			return [
				{"speaker":"MORADORA","line1":"Chapolin! Encontrei a saída do estúdio!","line2":"Mas os capangas trancaram os mecanismos.","shot":"woman"},
				{"speaker":"CHAPOLIN","line1":"Uma grade e uma plataforma móvel?","line2":"Ah, claro! Era justamente o que eu temia.","shot":"two"},
				{"speaker":"CHAPOLIN","line1":"Vou acionar as alavancas e abrir o caminho.","line2":"Não se afobe!","shot":"two"}
			]
		"rescue":
			return [
				{"speaker":"MORADORA","line1":"Você conseguiu! A saída está aberta.","line2":"Muito obrigada, Chapolin!","shot":"two"},
				{"speaker":"CHAPOLIN","line1":"Não contavam com a minha astúcia!","line2":"Mais uma aventura resolvida!","shot":"celebrate"},
				{"speaker":"MORADORA","line1":"Ouvi dizer que o show continua no estúdio.","line2":"Talvez precisem de você por lá!","shot":"two"},
				{"speaker":"NARRADOR","line1":"Fim do episódio.","line2":"A próxima aventura está apenas começando...","shot":"teaser"}
			]
	return []

# Atriz/figurante da cidade: perto da porta final, fora da patrulha.
static func rescue_npc() -> Vector2:
	return Vector2(4630.0, 300.0)


static func checkpoints() -> Array[Vector2]:
	return [MAIN_CHECKPOINT]

static func checkpoint_index_from_save(data: Dictionary) -> int:
	var previous: int = int(data.get("tutorial_checkpoint_index", -1))
	var layout: int = int(data.get("checkpoint_layout_version", 1))
	# Saves CA16 anteriores: indices 0/1 ainda nao chegaram ao meio.
	# Indices 2/3/4 ja alcancaram o ponto que permanece.
	if layout < CHECKPOINT_LAYOUT_VERSION:
		return 0 if previous >= 2 else -1
	return 0 if previous >= 0 else -1

static func lessons() -> Array[Dictionary]:
	return [
		{"x": 0.0,"title":"ANDAR","touch":"Direcional: esquerda / direita.","keys":"Setas: esquerda / direita."},
		{"x": 280.0,"title":"CORRER","touch":"Segure CORRER e direcional.","keys":"Shift + setas: correr."},
		{"x": 430.0,"title":"PULAR","touch":"Segure PULO para saltar mais alto.","keys":"Espaco: segure para saltar alto."},
		{"x": 675.0,"title":"AGACHAR / ENGATINHAR","touch":"Baixo; diagonal para engatinhar.","keys":"Seta baixo + esquerda/direita."},
		{"x": 860.0,"title":"MARRETA BIONICA","touch":"Pegue a marreta; use o botao especial.","keys":"Pegue a marreta e pressione K."},
		{"x": 915.0,"title":"ESCADAS","touch":"Cima / baixo na escada.","keys":"Setas cima / baixo na escada."},
		{"x": 1110.0,"title":"AGARRAR BORDAS","touch":"Salte rumo a borda; CIMA para subir.","keys":"Salte rumo a borda; seta CIMA."},
		{"x": 1380.0,"title":"EMPURRAR CAIXAS","touch":"Empurre a caixa ate a placa.","keys":"Ande contra a caixa ate a placa."},
		{"x": 1690.0,"title":"CORDA","touch":"Corra, salte na corda e solte com PULO.","keys":"Corra, salte na corda e use Espaco."},
		{"x": 2040.0,"title":"COMBATE","touch":"ATAQUE: toque em sequencia para o combo.","keys":"E/F: ataque em sequencia."},
		{"x": 2300.0,"title":"CORNETA / CURA","touch":"Pegue a corneta; paralise o capanga a frente.","keys":"L: corneta. Sanduiche recupera vida."},
		{"x": 2650.0,"title":"NANICOLINA","touch":"Use a Nanicolina para cruzar o tunel.","keys":"N: Nanicolina. Atravesse o tunel."},
		{"x": 2880.0,"title":"ALAVANCAS","touch":"Aproxime-se e toque em ATAQUE / USAR.","keys":"E/F perto da alavanca."},
		{"x": 3020.0,"title":"PLATAFORMA MOVEL","touch":"Ligue a plataforma, salte e espere a travessia.","keys":"Ligue com E/F; salte com Espaco."},
		{"x": 3320.0,"title":"PROVA FINAL","touch":"Suba ao terraco ou siga pela rua.","keys":"Suba ao terraco ou siga pela rua."},
		{"x": 3950.0,"title":"RESGATE FINAL","touch":"Desvie dos capangas e encontre a moradora.","keys":"Passe pelos capangas e chegue a saida."}
	]

static func lesson_at(x: float) -> Dictionary:
	var data := lessons()
	var index := 0
	for i in range(data.size()):
		if x >= float(data[i]["x"]):
			index = i
		else:
			break
	var result: Dictionary = data[index].duplicate()
	result["number"] = index + 1
	result["total"] = data.size()
	return result
