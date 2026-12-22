extends RefCounted
# CA-F05-001 • A construção • percurso de teste.
const WORLD_WIDTH := 4800.0
const FLOOR_Y := 300.0
const RESPAWN := Vector2(120,300)
const STORY_EVENT := Vector2(-1000,-1000)
const CHECKPOINT_LAYOUT_VERSION := 1
const MAIN_CHECKPOINT := Vector2(2190,300)
const TOP := 60.0
const LOWER := 540.0
const CROWN := -60.0

# Draw and collide from the same world-space sprite and atlas-local top.
# Optional, one-way stepping surfaces; the established lanes are unchanged.
const SCENERY_SUPPORTS := [
	{"asset":"mesa_planta","sprite":Rect2(24,236,104,64),"top":Rect2(16,5,71,1)},
	{"asset":"carretel","sprite":Rect2(2840,238,61,62),"top":Rect2(7,4,36,1)},
	{"asset":"tijolos","sprite":Rect2(3590,491,63,49),"top":Rect2(17,5,34,1)},
]

static func scenery_surface(prop: Dictionary) -> Rect2:
	var sprite: Rect2 = prop.sprite
	var top: Rect2 = prop.top
	return Rect2(sprite.position + top.position,top.size)

static func metadata() -> Dictionary:
	return {"id":"f05_a_construcao","world_id":"world_01","world_title":"CIDADE DE PAPELÃO E ESTÚDIOS","stage_number":5,"stage_title":"A CONSTRUÇÃO","environment":"CA-F05-ART-001","boss_required":false,"test_only":true}

static func sections() -> Array[Dictionary]:
	return [
		{"x":0.0,"title":"SETOR I","subtitle":"O CANTEIRO"},
		{"x":768.0,"title":"SETOR II","subtitle":"DEPÓSITO DE TIJOLOS"},
		{"x":1664.0,"title":"SETOR III","subtitle":"A CASA DO SR. PORPETA"},
		{"x":2560.0,"title":"SETOR IV","subtitle":"O GUINCHO"},
		{"x":3520.0,"title":"SETOR V","subtitle":"ACABAMENTO"},
		{"x":4160.0,"title":"SETOR VI","subtitle":"A FACHADA"}]

static func ground() -> Array[Rect2]:
	return [
		Rect2(0,300,640,60), Rect2(768,300,768,60), Rect2(1664,300,768,60),
		Rect2(2560,300,832,60), Rect2(3520,300,512,60), Rect2(4160,300,640,60),
		Rect2(0,540,WORLD_WIDTH,60)]

static func scaffold_platforms() -> Array[Rect2]:
	return [
		Rect2(128,60,832,18), Rect2(1088,60,768,18), Rect2(1984,60,704,18),
		Rect2(2944,60,832,18), Rect2(3904,60,512,18), Rect2(4544,60,192,18),
		Rect2(342,170,154,18), Rect2(2010,170,154,18), Rect2(3570,170,154,18),
		Rect2(855,410,154,18), Rect2(2630,410,154,18), Rect2(4250,410,154,18),
		Rect2(3592,CROWN,208,18),Rect2(3968,CROWN,240,18)]

static func platforms() -> Array[Rect2]:
	var result := scaffold_platforms()
	for prop in SCENERY_SUPPORTS:
		result.append(scenery_surface(prop))
	return result

static func platform_kind(_surface: Rect2) -> String:
	return "construction_scaffold"

static func impulse_pads() -> Array[Dictionary]:
	var pads: Array[Dictionary] = []
	for deck in scaffold_platforms():
		if deck.position.y in [170.0,410.0]:
			pads.append({"rect":Rect2(deck.position+Vector2(10,94),Vector2(66,16)),"kind":"spring","speed":540.0})
	return pads

static func bonus_routes() -> Array[Dictionary]:
	return []

static func comic_cues() -> Array[Dictionary]:
	return []

static func crates() -> Array[Rect2]:
	return [Rect2(1170,506,34,34)]

static func low_beams() -> Array[Rect2]:
	return []

static func ladders() -> Array[Rect2]:
	return [
		Rect2(180,60,22,240), Rect2(1400,60,22,240), Rect2(2290,60,22,240),
		Rect2(3230,60,22,240), Rect2(3950,60,22,240), Rect2(4580,60,22,240),
		Rect2(555,300,22,240), Rect2(1025,300,22,240), Rect2(1780,300,22,240),
		Rect2(2370,300,22,240), Rect2(3060,300,22,240), Rect2(3820,300,22,240),
		Rect2(4440,300,22,240),
		Rect2(450,60,22,110), Rect2(2110,60,22,110), Rect2(3680,60,22,110),
		Rect2(963,300,22,110), Rect2(2740,300,22,110), Rect2(4350,300,22,110),
		Rect2(4004,CROWN,22,120)]

static func ropes() -> Array[Vector3]:
	return [Vector3(1600,84,170),Vector3(4096,84,170)]

static func pressure_plates() -> Array[Rect2]:
	return [Rect2(1270,534,54,6)]

static func puzzle_gates() -> Array[Rect2]:
	return [Rect2(1390,416,92,124)]

static func medals() -> Array[Vector2]:
	var coins: Array[Vector2]=[]
	for x in [290,720,1220,1650,2070,2590,3070,3630,4050,4310,4640]:
		coins.append(Vector2(x,TOP-62))
	for x in [270,588,845,1310,1910,2330,2760,3260,3770,3990,4450]:
		coins.append(Vector2(x,FLOOR_Y-62))
	for x in [350,805,1100,1510,1870,2250,2590,2870,3330,3600,4195,4620]:
		coins.append(Vector2(x,LOWER-62))
	for x in [3632,3750,4000,4100]:
		coins.append(Vector2(x,CROWN-62))
	return coins

static func golden_hearts() -> Array[Vector2]:
	return [Vector2(4158,CROWN-62)]

static func checkpoint() -> Vector2:
	return MAIN_CHECKPOINT

static func checkpoints() -> Array[Vector2]:
	return [MAIN_CHECKPOINT]

static func exit_door() -> Rect2:
	return Rect2(4660,176,80,124)

static func enemy_patrols() -> Array[Vector3]:
	return [Vector3(1020,1130,LOWER),Vector3(3614,3782,CROWN)]

static func enemy_types() -> Array[String]:
	return ["capanga_leve","capanga"]

static func moving_obstacles() -> Array[Vector3]:
	return []

static func combat_pickups() -> Array[Vector3]:
	return []

static func nano_pickups() -> Array[Vector2]:
	return []

static func nano_tunnels() -> Array[Rect2]:
	return []

static func ledge_grab_points() -> Array[Vector3]:
	var points: Array[Vector3] = []
	for platform in scaffold_platforms()+ground():
		if platform.position.x>12:
			points.append(Vector3(platform.position.x,platform.position.y,1))
		if platform.end.x<WORLD_WIDTH-12:
			points.append(Vector3(platform.end.x,platform.position.y,-1))
	return points

static func moving_platforms() -> Array[Dictionary]:
	return [
		{"axis":"y","min_x":644,"max_x":644,"y":540,"min_y":300,"max_y":540,"width":120,"speed":84,"dwell":1.6,"label":"ELEVADOR"},
		{"axis":"x","min_x":2688,"max_x":2848,"y":60,"width":96,"speed":68,"dwell":1.4,"label":"CARRO"},
		{"axis":"y","min_x":3396,"max_x":3396,"y":540,"min_y":300,"max_y":540,"width":120,"speed":78,"dwell":1.6,"label":"ELEVADOR"},
		{"axis":"y","min_x":3480,"max_x":3480,"y":TOP,"min_y":CROWN,"max_y":TOP,"width":112,"speed":68,"dwell":1.4,"label":"GUINCHO"},
		{"axis":"x","min_x":3800,"max_x":3864,"y":CROWN,"width":104,"speed":72,"dwell":1.1,"label":"VIGA MÓVEL"}]

static func levers() -> Array[Vector3]:
	return [Vector3(2960,540,0)]

static func lever_gate() -> Rect2:
	return Rect2(3210,416,110,124)

static func fragile_walls() -> Array[Rect2]:
	return []

static func secret_rewards() -> Array[Vector2]:
	return []

static func story_dialogue(_scene_id: String) -> Array[Dictionary]:
	return []

static func rescue_npc() -> Vector2:
	return Vector2(-1000,-1000)

static func checkpoint_index_from_save(data: Dictionary) -> int:
	return clampi(int(data.get("tutorial_checkpoint_index",-1)),-1,0)

static func lessons() -> Array[Dictionary]:
	var result: Array[Dictionary] = []
	var hints := [
		"Suba pelos andaimes ou siga pelo piso da casa.",
		"Empurre a caixa até a placa; a grade das fundações fica livre.",
		"Atravesse a casa e encontre o checkpoint.",
		"Acione a bomba nas fundações ou use o carro nos andaimes.",
		"O guincho mais alto leva à viga móvel e a um coração.",
		"Volte ao piso da casa e encontre a porta azul."]
	for section in sections():
		var clue: String=hints[result.size()]
		result.append({"x":section.x,"title":section.subtitle,"touch":clue,"keys":clue})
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

static func camera_y(feet: float) -> float:
	return clampf(feet-300.0,-360.0,240.0)

static func band(feet: float) -> String:
	return "GUINCHO ALTO" if feet<0.0 else ("ANDAIMES" if feet<=180.0 else ("FUNDAÇÕES" if feet>390.0 else "CASA"))
