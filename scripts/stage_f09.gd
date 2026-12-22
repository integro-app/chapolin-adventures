extends RefCounted
# Goteiras • Mundo 02. A jornada adapta a briga com o senhorio, não reencena o episódio.
const WORLD_WIDTH := 6500.0
const FLOOR_Y := 300.0
const RESPAWN := Vector2(114,300)
const STORY_EVENT := Vector2(-1000,-1000)
const CHECKPOINT_LAYOUT_VERSION := 1
const MAIN_CHECKPOINT := Vector2(3150,300)
const TENANT := Vector2(337,300)
const LANDLORD := Vector2(5948,300)
const LABELS := ["FECHAR A VÁLVULA","REPARAR O TELHADO","MOSTRAR O CONSERTO"]
const MESSAGES := ["VÁLVULA FECHADA","O TELHADO PAROU DE PINGAR!","O SENHORIO VIU O ESTRAGO!"]
const SUPPORTS := [
	{"asset":"cabinet","art":Rect2(728,222,85,78),"top":Rect2(728,222,85,1)},
	{"asset":"cabinet","art":Rect2(3760,72,85,78),"top":Rect2(3760,72,85,1)},
	{"asset":"drain","art":Rect2(2805,482,48,18),"top":Rect2(2805,482,48,1)},
	{"asset":"drain","art":Rect2(2564,482,48,18),"top":Rect2(2564,482,48,1)},
	{"asset":"cabinet","art":Rect2(2620,422,85,78),"top":Rect2(2620,422,85,1)},
	{"asset":"chimney","art":Rect2(4635,20,75,100),"top":Rect2(4649,21,47,1)}
]
const DRIPS := [
	{"x":1003.0,"floor":300.0,"source":174.0,"period":4.4,"offset":0.0,"section":-1},
	{"x":1994.0,"floor":500.0,"source":364.0,"period":4.8,"offset":0.65,"section":0},
	{"x":4660.0,"floor":300.0,"source":157.0,"period":4.6,"offset":1.4,"section":1}
]
const SIDE_WALL := Rect2(5220,48,28,72)
const NANO_HATCH := Rect2(5000,48,104,31)

static func metadata() -> Dictionary:
	return {"id":"f09_goteiras","world_id":"world_02","world_title":"VIZINHANÇAS E AVENTURAS URBANAS","stage_number":9,"stage_title":"GOTEIRAS","environment":"CA-F09-GOTEIRAS-001","boss_required":false,"test_only":true}

static func sections() -> Array[Dictionary]:
	return [
		{"x":0.0,"title":"ATO I","subtitle":"ALUGUEL E BALDES"},
		{"x":1635.0,"title":"ATO II","subtitle":"A GALERIA ENTUPIDA"},
		{"x":3092.0,"title":"ATO III","subtitle":"O TELHADO DA CASA"},
		{"x":4800.0,"title":"ATO IV","subtitle":"A VISTORIA DO SENHORIO"}
	]

static func ground() -> Array[Rect2]:
	return [Rect2(0,300,1730,42),Rect2(1920,300,940,42),Rect2(3040,300,3460,42),Rect2(1638,500,1475,54)]

static func decks() -> Array[Rect2]:
	return [
		Rect2(580,150,849,18),Rect2(3340,150,610,18),Rect2(4130,120,610,18),
		Rect2(4095,219,274,18),Rect2(4380,82,100,18),Rect2(4490,40,140,18),Rect2(2750,372,126,18),Rect2(4750,204,190,18),Rect2(4860,120,585,18),Rect2(5105,236,310,18)
	]

static func platforms() -> Array[Rect2]:
	var result := decks()
	for prop in SUPPORTS:
		result.append(prop.top)
	return result

static func platform_kind(surface: Rect2) -> String:
	return "service_balcony" if surface.position.y>175 else "roof_slate"

static func ladders() -> Array[Rect2]:
	return [
		Rect2(620,150,22,150),Rect2(1385,150,22,150),
		Rect2(1700,300,22,200),Rect2(3042,300,22,200),
		Rect2(3397,150,22,150),Rect2(4309,120,22,180),Rect2(4223,120,22,99),
		Rect2(4687,120,22,180),Rect2(4815,204,22,96),
		Rect2(4874,120,22,84),Rect2(5328,120,22,180)
	]

static func ropes() -> Array[Vector3]:
	return [Vector3(4020,-28,175)]

static func moving_platforms() -> Array[Dictionary]:
	return [{"axis":"x","min_x":4740,"max_x":4802,"y":120,"width":64,"speed":39,"dwell":0.8,"label":"ESTRADO"}]

static func crates() -> Array[Rect2]:
	return [Rect2(2180,466,34,34)]

static func pressure_plates() -> Array[Rect2]:
	return [Rect2(2342,496,48,4)]

static func puzzle_gates() -> Array[Rect2]:
	return [Rect2(2500,351,56,149)]

static func lever_gate() -> Rect2:
	return Rect2(5506,163,70,137)

static func levers() -> Array[Vector3]:
	return [Vector3(2665,422,0),Vector3(4550,40,0),Vector3(5915,300,0)]

static func checkpoint() -> Vector2:
	return MAIN_CHECKPOINT

static func checkpoints() -> Array[Vector2]:
	return [MAIN_CHECKPOINT]

static func exit_door() -> Rect2:
	return Rect2(6230,180,110,120)

static func low_beams() -> Array[Rect2]:
	return [Rect2(1110,175,136,35)]

static func enemy_patrols() -> Array[Vector3]:
	return [Vector3(1450,1595,300),Vector3(2740,2833,500),Vector3(5110,5400,300)]

static func enemy_types() -> Array[String]:
	return ["capanga_leve","capanga","capanga_forte"]

static func nano_pickups() -> Array[Vector2]:
	return [Vector2(4918,58)]

static func nano_tunnels() -> Array[Rect2]:
	return [NANO_HATCH]

static func fragile_walls() -> Array[Rect2]:
	return [SIDE_WALL]

static func secret_rewards() -> Array[Vector2]:
	return [Vector2(5258,58)]

static func combat_pickups() -> Array[Vector3]:
	return [Vector3(2790,438,1),Vector3(3514,88,2),Vector3(5335,58,5)]

static func golden_hearts() -> Array[Vector2]:
	return [Vector2(5760,238)]

static func medals() -> Array[Vector2]:
	var result: Array[Vector2] = []
	for x in [204,417,542,850,938,1070,1280,1410,1630,1690,1950,2040,2220,2500,2670,3075,3190,3280,3455,3529,3630,3705,4100,4395,4570,4800,4940,5450,5610,5820,6023,6130]:
		result.append(Vector2(x,238))
	for x in [1735,1825,1970,2070,2130,2221,2290,2435,2580,2660,2745,2860,3010]:
		result.append(Vector2(x,438))
	for x in [655,790,930,1085,1270,1400,3450,3580,3730,3896,3935]:
		result.append(Vector2(x,88))
	for x in [4170,4262,4368,4470,4603,4722,4880,5160,5304,5370]:
		result.append(Vector2(x,58))
	result.append_array([Vector2(3990,72),Vector2(4050,53),Vector2(4096,56),Vector2(5108,94),Vector2(5164,174),Vector2(5355,174),Vector2(2588,420),Vector2(2660,360),Vector2(2790,310),Vector2(2850,310),Vector2(4430,20),Vector2(4520,-22),Vector2(4590,-22),Vector2(4670,-41)])
	return result

static func ledge_grab_points() -> Array[Vector3]:
	var result: Array[Vector3] = []
	for r in decks()+ground():
		if r.position.x>12:
			result.append(Vector3(r.position.x,r.position.y,1))
		if r.end.x<WORLD_WIDTH-12:
			result.append(Vector3(r.end.x,r.position.y,-1))
	return result

static func story_dialogue(scene_id: String) -> Array[Dictionary]:
	if scene_id=="intro":
		return [
			{"speaker":"MORADORA","line1":"Eu pago aluguel por uma casa, não por uma cachoeira!","line2":"E o senhorio só aparece para cobrar."},
			{"speaker":"CHAPOLIN","line1":"Calma! Primeiro descubro de onde vem a água.","line2":"Depois quero ver ele cobrar aluguel dos baldes."}
		]
	if scene_id=="rescue":
		return [
			{"speaker":"MORADORA","line1":"Enfim, vou poder dormir sem escutar pingos.","line2":"E sem alugar outro balde!"},
			{"speaker":"SENHORIO","line1":"E a taxa pela vista para o mar?","line2":"Está bem, está bem. Essa eu retiro."}
		]
	return []

static func comic_cues() -> Array[Dictionary]:
	return [{"x":284,"text":"O TETO ESTÁ CHOVENDO POR DENTRO!"},{"x":3270,"text":"AGORA FALTA O TELHADO."}]

static func impulse_pads() -> Array[Dictionary]: return []
static func moving_obstacles() -> Array[Vector3]: return []
static func bonus_routes() -> Array[Dictionary]: return []
static func rescue_npc() -> Vector2: return Vector2(-1000,-1000)

static func checkpoint_index_from_save(data: Dictionary) -> int:
	return clampi(int(data.get("tutorial_checkpoint_index",-1)),-1,0)

static func camera_y(feet: float) -> float:
	return clampf(feet-300.0,-189.0,200.0)

static func band(feet: float) -> String:
	return "GALERIA" if feet>378.0 else ("TELHADO" if feet<180.0 else "CASA")

static func lessons() -> Array[Dictionary]:
	var result: Array[Dictionary] = []
	var hints := ["Passe pelo armário baixo agachado ou contorne por cima.","Empurre a caixa sobre a placa; suba pelos móveis até a válvula alta.","Cruze pela corda ou escada; escale os dois patamares até o reparo.","Mostre o conserto ao senhorio e alcance a saída."]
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
