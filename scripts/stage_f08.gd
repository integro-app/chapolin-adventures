extends RefCounted
# CA-F08-001 — Um bairro muito tranquilo. Coordinates are gameplay units.
const WORLD_WIDTH := 5760.0
const FLOOR_Y := 300.0
const RESPAWN := Vector2(112,300)
const STORY_EVENT := Vector2(-1000,-1000)
const CHECKPOINT_LAYOUT_VERSION := 1
const MAIN_CHECKPOINT := Vector2(3060,300)
const LABELS := ["ABRIR O BECO","ALARME DO MERCADO","FONTE DA PRAÇA"]
const MESSAGES := ["BECO LIBERADO","MORADORES AVISADOS","ACESSO À CANTINA SEGURO!"]
# The background pursuit waits for the player, not for a wall-clock cutscene.
const STREET_CHASE_BEGIN := 155.0
const STREET_CHASE_END := 929.0
const STREET_SHUTTER := Rect2(423,198,62,102)
const STREET_SHOP := Rect2(722,185,104,115)

static func street_progress(x: float) -> float:
	return clampf((x-STREET_CHASE_BEGIN)/(STREET_CHASE_END-STREET_CHASE_BEGIN),0.0,1.0)

const BOSS_SLOT := 4
const BOSS_TRIGGER_X := 5290.0
const BOSS_START := Vector2(5420,300)
const CANTINEIRO := Vector2(5484,300)
const BOSS_STREET_MARK := 5155.0
const ARENA_LEFT := Rect2(5040,140,33,160)
const ARENA_RIGHT := Rect2(5504,140,44,160)
const CANTINA_FRONT := Rect2(5288,134,244,166)
const COVERS := [Rect2(5094,202,42,98),Rect2(5342,199,36,101)]
const HAMMER := Vector3(5116,238,1)
const BOSS_HP := 8

# Every physical prop contact is a surface drawn by the same world rectangle.
const SUPPORTS := [
	{"asset":"bench","rect":Rect2(405,248,106,52),"top":Rect2(413,280,90,1)},
	{"asset":"planter","rect":Rect2(1262,255,72,45),"top":Rect2(1265,275,66,1)},
	{"asset":"cistern","rect":Rect2(2025,438,60,68),"top":Rect2(2028,443,54,1)},
	{"asset":"bench","rect":Rect2(4512,248,106,52),"top":Rect2(4520,280,90,1)},
	{"asset":"planter","rect":Rect2(5390,255,72,45),"top":Rect2(5393,275,66,1)},
	{"asset":"bench","rect":Rect2(3380,248,106,52),"top":Rect2(3388,280,90,1)},
	{"asset":"planter","rect":Rect2(3664,255,72,45),"top":Rect2(3667,275,66,1)}
]
const TOLDOS := [
	{"rect":Rect2(625,239,99,10),"kind":"spring","speed":575.0},
	{"rect":Rect2(3312,236,106,10),"kind":"spring","speed":590.0}
]
const WATER_JETS := [
	{"x":2244.0,"floor":506.0,"period":3.55,"offset":0.28,"height":76.0,"width":36.0},
	{"x":4668.0,"floor":300.0,"period":3.95,"offset":1.04,"height":57.0,"width":32.0}
]
const LOOSE_SIGNS := [
	{"x":1350.0,"floor":300.0,"period":4.1,"offset":0.8,"height":134.0,"width":42.0}
]

static func metadata() -> Dictionary:
	return {"id":"f08_um_bairro_muito_tranquilo","world_id":"world_01","world_title":"CIDADE DE PAPELÃO E ESTÚDIOS","stage_number":8,"stage_title":"UM BAIRRO MUITO TRANQUILO","environment":"CA-F08-001","boss_required":true,"test_only":true}

static func sections() -> Array[Dictionary]:
	return [
		{"x":0.0,"title":"ATO I","subtitle":"RUA DAS VENEZIANAS"},
		{"x":1600.0,"title":"ATO II","subtitle":"BECOS E MERCADO"},
		{"x":3000.0,"title":"ATO III","subtitle":"O ALARME DO MERCADO"},
		{"x":4410.0,"title":"ATO IV","subtitle":"A CANTINA DA PRAÇA"}
	]

static func ground() -> Array[Rect2]:
	return [Rect2(0,300,1760,34),Rect2(1955,300,785,34),Rect2(2930,300,2830,34),Rect2(1670,506,1310,46)]

static func decks() -> Array[Rect2]:
	return [
		Rect2(524,142,580,21),
		Rect2(1450,250,205,18),Rect2(1795,270,122,18),Rect2(2775,264,126,18),
		Rect2(3200,142,300,23),Rect2(3600,118,345,23),Rect2(4025,118,295,23),
		Rect2(3482,222,187,17),Rect2(3920,216,166,17)
	]

static func platforms() -> Array[Rect2]:
	var result := decks()
	for prop in SUPPORTS:
		result.append(prop.top)
	return result

static func platform_kind(surface: Rect2) -> String:
	return "iron_catwalk" if surface.position.y>195.0 else "terracotta_roof"

static func ladders() -> Array[Rect2]:
	return [
		Rect2(534,142,22,158),Rect2(1052,142,22,158),Rect2(1733,300,22,206),Rect2(2931,300,22,206),
		Rect2(3235,142,22,158),Rect2(3687,118,22,182),Rect2(4260,118,22,182),
		Rect2(3617,118,22,104),Rect2(3923,118,22,98),Rect2(4031,118,22,98)
	]

static func levers() -> Array[Vector3]:
	return [Vector3(1550,250,0),Vector3(3580,222,0),Vector3(5215,300,0)]

static func lever_gate() -> Rect2:
	return Rect2(4880,161,86,139)

static func checkpoint() -> Vector2:
	return MAIN_CHECKPOINT

static func checkpoints() -> Array[Vector2]:
	return [MAIN_CHECKPOINT]

static func exit_door() -> Rect2:
	return Rect2(5540,181,107,119)

static func medals() -> Array[Vector2]:
	var result: Array[Vector2] = []
	for x in [235,345,560,784,872,1130,1180,1440,1585,1712,1978,2400,2640,2955,3098,3183,3610,3715,3880,4380,4480,4615,4770,4846,5050,5295,5500]:
		result.append(Vector2(x,238))
	for x in [1784,1840,1925,1990,2123,2300,2390,2550,2670,2836,2883]:
		result.append(Vector2(x,444))
	for x in [593,716,798,874,1000,3244,3340,3438]:
		result.append(Vector2(x,80))
	for x in [3628,3688,3743,3864,3928,4039,4098,4223,4268]:
		result.append(Vector2(x,56))
	result.append_array([Vector2(3520,65),Vector2(3560,45),Vector2(3984,42),Vector2(3530,160),Vector2(3990,154),Vector2(1505,188),Vector2(1580,188),Vector2(1856,208),Vector2(2838,202),Vector2(3428,218),Vector2(3570,160),Vector2(3698,213)])
	return result

static func ledge_grab_points() -> Array[Vector3]:
	var result: Array[Vector3] = []
	for surface in decks()+ground():
		if surface.position.x>12:
			result.append(Vector3(surface.position.x,surface.position.y,1))
		if surface.end.x<WORLD_WIDTH-12:
			result.append(Vector3(surface.end.x,surface.position.y,-1))
	return result

static func enemy_patrols() -> Array[Vector3]:
	return [Vector3(1110,1230,300),Vector3(2500,2692,506),Vector3(3826,3910,118),Vector3(4370,4490,300), boss_cantina_patrol()]

static func enemy_types() -> Array[String]:
	return ["capanga_leve","capanga","capanga","capanga_forte","tripa_seca"]

static func boss_cantina_patrol() -> Vector3:
	return Vector3(5333,5480,BOSS_START.y)

static func boss_profile(base: Dictionary) -> Dictionary:
	var profile := base.duplicate()
	profile.merge({
		"max_health":BOSS_HP,"alert_range":260.0,"preferred_range":117.0,
		"retreat_range":65.0,"phase_thresholds":[0.375],
		"phase_two_chase_mult":1.31,"retreat_speed":72.0
	},true)
	return profile

static func boss_pattern(phase: int,volley: int) -> Array[bool]:
	var starts_low := volley%2==1
	var shot_order: Array[bool]=[]
	shot_order.append((not starts_low) if phase>1 else starts_low)
	if phase>1:
		shot_order.append(starts_low)
	return shot_order

static func boss_patrol(phase: int) -> Vector3:
	return Vector3(5088,5480,300) if phase>1 else boss_cantina_patrol()

static func fragile_walls() -> Array[Rect2]:
	return [Rect2(923,64,33,78),Rect2(4157,40,35,78)]

static func secret_rewards() -> Array[Vector2]:
	return [Vector2(988,80),Vector2(4220,56)]

static func golden_hearts() -> Array[Vector2]:
	return [Vector2(5064,238)]

static func combat_pickups() -> Array[Vector3]:
	return [Vector3(997,238,1),Vector3(2823,444,3),HAMMER]

static func comic_cues() -> Array[Dictionary]:
	return [
		{"x":181.0,"text":"MORADORA: TRIPA SECA ESTÁ ESCONDIDO AQUI!"},
		{"x":793.0,"text":"CHAPOLIN: TRANQUILO... IMAGINE O AGITADO!"},
		{"x":1670.0,"text":"SALTE AS PASSARELAS OU USE A GALERIA!"},
		{"x":5060.0,"text":"A CANTINA FICA LOGO ALI!"}
	]

static func impulse_pads() -> Array[Dictionary]:
	var result: Array[Dictionary] = []
	for pad in TOLDOS:
		result.append(pad)
	return result

static func crates() -> Array[Rect2]: return []
static func low_beams() -> Array[Rect2]: return []
static func ropes() -> Array[Vector3]: return []
static func pressure_plates() -> Array[Rect2]: return []
static func puzzle_gates() -> Array[Rect2]: return []
static func bonus_routes() -> Array[Dictionary]: return []
static func moving_platforms() -> Array[Dictionary]: return []
static func moving_obstacles() -> Array[Vector3]: return []
static func nano_pickups() -> Array[Vector2]: return []
static func nano_tunnels() -> Array[Rect2]: return []
static func rescue_npc() -> Vector2: return Vector2(-1000,-1000)
static func story_dialogue(scene_id: String) -> Array[Dictionary]:
	if scene_id=="cantina":
		return [
			{"speaker":"TRIPA SECA","line1":"Fechem a cantina! Quero a praça só para mim.","line2":"E quem reclamar vai conhecer o meu mau humor."},
			{"speaker":"CANTINEIRO","line1":"Na minha cantina quem manda sou eu.","line2":"Se veio assustar a freguesia, pode voltar pelo telhado!"},
			{"speaker":"CHAPOLIN","line1":"Depois daquela casa, agora o bairro todo?","line2":"A freguesia fica. Você vem comigo, Tripa Seca!"}
		]
	if scene_id=="rescue":
		return [
			{"speaker":"TRIPA SECA","line1":"Eu me rendo! Mas dá para pedir um café?","line2":"Depois dessa correria, até perdi o fôlego."},
			{"speaker":"CANTINEIRO","line1":"Passa na fila. Eu também estava esperando um.","line2":"O primeiro é por conta da casa, Chapolin!"},
			{"speaker":"CHAPOLIN","line1":"Não contavam com a minha astúcia!","line2":"Só não contem comigo para lavar as xícaras."}
		]
	return []

static func checkpoint_index_from_save(data: Dictionary) -> int:
	return clampi(int(data.get("tutorial_checkpoint_index",-1)),-1,0)

static func camera_y(feet: float) -> float:
	# Keep top-floor coins below HUD and target feet above the mobile controls.
	return clampf(feet-300.0,-184.0,206.0)

static func band(feet: float) -> String:
	return "GALERIA" if feet>380.0 else ("TELHADOS" if feet<179.0 else "BAIRRO")

static func lessons() -> Array[Dictionary]:
	var result: Array[Dictionary] = []
	var hints := ["Abra o beco na plataforma do comércio.","Pule as passarelas ou explore a galeria pelos coletáveis.","Use o banco para saltar até o alarme do mercado.","Religue a fonte para atravessar a praça. Tripa Seca está na cantina."]
	for i in range(hints.size()):
		var section := sections()[i]
		result.append({"x":section.x,"title":section.subtitle,"touch":hints[i],"keys":hints[i]})
	return result

static func lesson_at(x: float) -> Dictionary:
	var data := lessons()
	var index := 0
	for i in range(data.size()):
		if x>=float(data[i].x):
			index=i
	var result: Dictionary=data[index].duplicate()
	result["number"]=index+1
	result["total"]=data.size()
	return result
