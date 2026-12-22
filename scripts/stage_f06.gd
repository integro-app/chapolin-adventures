extends RefCounted
# CA-F06-001 • A oficina dos atrapalhados. Apenas no seletor de testes.
const WORLD_WIDTH := 7040.0
const FLOOR_Y := 300.0
const RESPAWN := Vector2(120,300)
const STORY_EVENT := Vector2(-1000,-1000)
const CHECKPOINT_LAYOUT_VERSION := 2
const MAIN_CHECKPOINT := Vector2(3350,300)
const TEST_DURATION := 2.6
const STATION_LABELS := ["COMPRESSOR","CALIBRAGEM","IGNIÇÃO","ALINHAMENTO"]
const STATION_RESULTS := ["PRESSÃO RESTAURADA","MOTOR REGULADO","O MOTOR PEGOU!","RODAS ALINHADAS"]
const CAR_START := Vector2(6350,300)
const COMPRESSOR_DUCT := Rect2(1220,375,67,35)
const CORNETA := Vector3(1500,238,2)
const MARRETA := Vector3(2375,38,1)
const WORKSHOP_OPPONENTS := [
	Vector3(1805,1957,300), # mecanico na etapa de elevacao
	Vector3(5800,5900,115)  # vigia na passarela, longe do comando
]

# Body and contact offsets use the same floor anchor. The nose points right.
const PARKED_CARS := [
	{"base":Vector2(590,300),"paint":Color("#fff2df")},
	{"base":Vector2(1540,300),"paint":Color("#d2ebff")},
	{"base":Vector2(2950,300),"paint":Color("#ffbd99")},
	{"base":Vector2(3910,300),"paint":Color("#d3f0e7")},
	{"base":Vector2(5372,300),"paint":Color("#ffd48b")},
	{"base":Vector2(6060,300),"paint":Color("#f1b1a3")}
]

static func car_rect(car: Dictionary) -> Rect2:
	var base: Vector2=car.base
	return Rect2(base-Vector2(0,66),Vector2(144,66))

static func roof_rect(car: Dictionary) -> Rect2:
	var body := car_rect(car)
	return Rect2(body.position+Vector2(48,4),Vector2(45,1))

static func hood_rect(car: Dictionary) -> Rect2:
	var base: Vector2=car.base
	return Rect2(base+Vector2(103,-41),Vector2(35,8))

# Os três apoios cenográficos têm área superior discreta e unidirecional.
const PROP_SUPPORTS := [
	{"kind":"pneu","art":Rect2(521,260,48,40),"top":Rect2(527,263,35,1)},
	{"kind":"bancada","art":Rect2(1646,247,124,53),"top":Rect2(1651,264,112,1)},
	{"kind":"pneu","art":Rect2(3008,260,48,40),"top":Rect2(3014,263,35,1)}
]

static func metadata() -> Dictionary:
	return {"id":"f06_a_oficina_dos_atrapalhados","world_id":"world_01","world_title":"CIDADE DE PAPELÃO E ESTÚDIOS","stage_number":6,"stage_title":"A OFICINA DOS ATRAPALHADOS","environment":"CA-F06-ART-001","boss_required":false,"test_only":true}

static func sections() -> Array[Dictionary]:
	return [
		{"x":0.0,"title":"SETOR I","subtitle":"A GARAGEM"},
		{"x":1000.0,"title":"SETOR II","subtitle":"O FOSSO DE MANUTENÇÃO"},
		{"x":1810.0,"title":"SETOR III","subtitle":"O ELEVADOR DA OFICINA"},
		{"x":2860.0,"title":"SETOR IV","subtitle":"O PÁTIO DOS CARROS"},
		{"x":3960.0,"title":"SETOR V","subtitle":"LUBRIFICAÇÃO E PORTAS"},
		{"x":5220.0,"title":"SETOR VI","subtitle":"A PASSARELA DE ALINHAMENTO"},
		{"x":6100.0,"title":"SETOR VII","subtitle":"A PISTA DE TESTES"}
	]

static func ground() -> Array[Rect2]:
	return [Rect2(0,300,1184,60),Rect2(1440,300,2256,60),Rect2(3856,300,3184,60),Rect2(1115,500,412,60),Rect2(3654,500,266,60)]

static func catwalks() -> Array[Rect2]:
	return [
		Rect2(680,154,268,18),Rect2(2150,100,704,18),
		Rect2(3060,158,164,18),Rect2(3420,158,128,18),
		Rect2(4430,153,414,18),Rect2(5070,158,160,18),Rect2(5408,115,552,18)
	]

static func platforms() -> Array[Rect2]:
	var surfaces := catwalks()
	for prop in PROP_SUPPORTS:
		surfaces.append(prop.top)
	for car in PARKED_CARS:
		surfaces.append(roof_rect(car))
	return surfaces

static func platform_kind(_surface: Rect2) -> String:
	return "workshop_deck"

static func ladders() -> Array[Rect2]:
	return [
		Rect2(745,154,22,146),Rect2(886,154,22,146),
		Rect2(1158,300,22,200),Rect2(1444,300,22,200),
		Rect2(2209,100,22,200),Rect2(2779,100,22,200),
		Rect2(3088,158,22,142),Rect2(3496,158,22,142),
		Rect2(3667,300,22,200),Rect2(3861,300,22,200),
		Rect2(4479,153,22,147),Rect2(4805,153,22,147),Rect2(5090,158,22,142)
	]

static func moving_platforms() -> Array[Dictionary]:
	return [
		{"axis":"y","min_x":2030,"max_x":2030,"y":300,"min_y":100,"max_y":300,"width":120,"speed":78,"dwell":1.8,"label":"ELEVADOR"},
		{"axis":"x","min_x":3224,"max_x":3332,"y":158,"width":88,"speed":59,"dwell":1.4,"label":"TABLADO"},
		{"axis":"y","min_x":5960,"max_x":5960,"y":300,"min_y":115,"max_y":300,"width":116,"speed":66,"dwell":1.6,"label":"ELEVADOR"}
	]

static func levers() -> Array[Vector3]:
	return [Vector3(1310,500,0),Vector3(2600,100,0),Vector3(6290,300,0),Vector3(5680,115,0)]

static func lever_gate() -> Rect2:
	return Rect2(6620,165,74,135)

static func checkpoints() -> Array[Vector2]:
	return [MAIN_CHECKPOINT]

static func checkpoint() -> Vector2:
	return MAIN_CHECKPOINT

static func exit_door() -> Rect2:
	return Rect2(6840,184,80,116)

static func medals() -> Array[Vector2]:
	var result: Array[Vector2] = []
	for x in [260,386,626,975,1064,1520,1795,1955,2250,2480,2780,2865,3170,3390,3600,3960,4270,4400,4715,4945,5135,5320,5840,6140,6440,6770]:
		result.append(Vector2(x,238))
	for x in [1205,1380,1490,3720,3778,3830]:
		result.append(Vector2(x,438))
	for x in [773,858,3100,3216,3455]:
		result.append(Vector2(x,96 if x>=3000 else 92))
	for x in [2270,2380,2520,2675,2725]:
		result.append(Vector2(x,38))
	for x in [4470,4635,4740]:
		result.append(Vector2(x,91))
	for x in [5480,5600,5780,5880]:
		result.append(Vector2(x,53))
	return result

static func ledge_grab_points() -> Array[Vector3]:
	var result: Array[Vector3] = []
	for surface in catwalks()+ground():
		if surface.position.x>12:
			result.append(Vector3(surface.position.x,surface.position.y,1))
		if surface.end.x<WORLD_WIDTH-12:
			result.append(Vector3(surface.end.x,surface.position.y,-1))
	return result

static func crates() -> Array[Rect2]:
	return []
static func low_beams() -> Array[Rect2]:
	return [COMPRESSOR_DUCT]
static func ropes() -> Array[Vector3]:
	return []
static func pressure_plates() -> Array[Rect2]:
	return []
static func puzzle_gates() -> Array[Rect2]:
	return []
static func impulse_pads() -> Array[Dictionary]:
	var pads: Array[Dictionary] = []
	for car in PARKED_CARS:
		pads.append({"rect":hood_rect(car),"kind":"spring","speed":550.0,"car_hood":true})
	return pads
static func bonus_routes() -> Array[Dictionary]:
	return []
static func comic_cues() -> Array[Dictionary]:
	return [
		{"x":990.0,"text":"O COMPRESSOR ESTÁ NO FOSSO!"},
		{"x":1975.0,"text":"SUBA NO ELEVADOR QUANDO ELE PARAR."},
		{"x":5260.0,"text":"O CAPÔ AMARELO LEVA AO ALINHAMENTO!"}
	]
static func golden_hearts() -> Array[Vector2]:
	return []
static func enemy_patrols() -> Array[Vector3]:
	return [WORKSHOP_OPPONENTS[0],WORKSHOP_OPPONENTS[1]]
static func enemy_types() -> Array[String]:
	return ["capanga_leve","capanga"]
static func moving_obstacles() -> Array[Vector3]:
	return []
static func combat_pickups() -> Array[Vector3]:
	return [CORNETA,MARRETA]
static func nano_pickups() -> Array[Vector2]:
	return []
static func nano_tunnels() -> Array[Rect2]:
	return []
static func fragile_walls() -> Array[Rect2]:
	return []
static func secret_rewards() -> Array[Vector2]:
	return []
static func rescue_npc() -> Vector2:
	return Vector2(-1000,-1000)
static func story_dialogue(_scene_id: String) -> Array[Dictionary]:
	return []
static func checkpoint_index_from_save(data: Dictionary) -> int:
	return clampi(int(data.get("tutorial_checkpoint_index",-1)),-1,0)

static func camera_y(feet: float) -> float:
	return clampf(feet-300.0,-200.0,200.0)

static func band(feet: float) -> String:
	return "FOSSO" if feet>381.0 else ("PASSARELA" if feet<190.0 else "OFICINA")

static func lessons() -> Array[Dictionary]:
	var result: Array[Dictionary] = []
	var hints := [
		"Use os capôs para alcançar a rota alta.",
		"Abaixe sob o duto e ligue o compressor.",
		"Embarque no elevador e regule o motor.",
		"O tablado cruza o vão; a rua é uma alternativa.",
		"A luz avisa antes de o óleo ou a porta cair.",
		"Pouse no capô amarelo e alinhe as rodas.",
		"Só teste a ignição com os três reparos prontos."
	]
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
	var result: Dictionary = data[index].duplicate()
	result["number"]=index+1
	result["total"]=data.size()
	return result
