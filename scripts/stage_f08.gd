extends RefCounted
# CA-F08-001 — Um bairro muito tranquilo. Coordinates are gameplay units.
const WORLD_WIDTH := 5760.0
const FLOOR_Y := 300.0
const RESPAWN := Vector2(112,300)
const STORY_EVENT := Vector2(-1000,-1000)
const CHECKPOINT_LAYOUT_VERSION := 1
const MAIN_CHECKPOINT := Vector2(3060,300)
const LABELS := ["VÁLVULA DO SUBSOLO","REGULADOR DO TELHADO","FONTE DA PRAÇA"]
const MESSAGES := ["VAZAMENTO FECHADO","PRESSÃO REEQUILIBRADA","A ÁGUA VOLTOU À PRAÇA!"]

# Every physical prop contact is a surface drawn by the same world rectangle.
const SUPPORTS := [
	{"asset":"bench","rect":Rect2(405,248,106,52),"top":Rect2(413,280,90,1)},
	{"asset":"planter","rect":Rect2(1262,255,72,45),"top":Rect2(1265,275,66,1)},
	{"asset":"cistern","rect":Rect2(2025,438,60,68),"top":Rect2(2028,443,54,1)},
	{"asset":"bench","rect":Rect2(4512,248,106,52),"top":Rect2(4520,280,90,1)},
	{"asset":"planter","rect":Rect2(5390,255,72,45),"top":Rect2(5393,275,66,1)}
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
	return {"id":"f08_um_bairro_muito_tranquilo","world_id":"world_01","world_title":"CIDADE DE PAPELÃO E ESTÚDIOS","stage_number":8,"stage_title":"UM BAIRRO MUITO TRANQUILO","environment":"CA-F08-001","boss_required":false,"test_only":true}

static func sections() -> Array[Dictionary]:
	return [
		{"x":0.0,"title":"ATO I","subtitle":"RUA DAS VENEZIANAS"},
		{"x":1600.0,"title":"ATO II","subtitle":"GALERIA DE ÁGUA"},
		{"x":3000.0,"title":"ATO III","subtitle":"OS TELHADOS"},
		{"x":4410.0,"title":"ATO IV","subtitle":"PRAÇA DA FONTE"}
	]

static func ground() -> Array[Rect2]:
	return [Rect2(0,300,1760,34),Rect2(1955,300,785,34),Rect2(2930,300,2830,34),Rect2(1670,506,1310,46)]

static func decks() -> Array[Rect2]:
	return [
		Rect2(524,142,580,21),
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
	return [Vector3(2440,506,0),Vector3(3780,118,0),Vector3(5215,300,0)]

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
	result.append_array([Vector2(3520,65),Vector2(3560,45),Vector2(3984,42),Vector2(3530,160),Vector2(3990,154)])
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
	return [Vector3(1110,1230,300),Vector3(2500,2692,506),Vector3(3826,3910,118),Vector3(4370,4490,300)]

static func enemy_types() -> Array[String]:
	return ["capanga","capanga","capanga","capanga"]

static func fragile_walls() -> Array[Rect2]:
	return [Rect2(923,64,33,78),Rect2(4157,40,35,78)]

static func secret_rewards() -> Array[Vector2]:
	return [Vector2(988,80),Vector2(4220,56)]

static func golden_hearts() -> Array[Vector2]:
	return [Vector2(5064,238)]

static func combat_pickups() -> Array[Vector3]:
	return [Vector3(997,238,1),Vector3(2823,444,3)]

static func comic_cues() -> Array[Dictionary]:
	return [
		{"x":276.0,"text":"QUIETO ATÉ DEMAIS..."},
		{"x":1670.0,"text":"O BARULHO VEM DE BAIXO!"},
		{"x":5060.0,"text":"SÓ FALTA ABRIR A FONTE!"}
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
static func story_dialogue(_scene_id: String) -> Array[Dictionary]: return []

static func checkpoint_index_from_save(data: Dictionary) -> int:
	return clampi(int(data.get("tutorial_checkpoint_index",-1)),-1,0)

static func camera_y(feet: float) -> float:
	# Keep top-floor coins below HUD and target feet above the mobile controls.
	return clampf(feet-300.0,-184.0,206.0)

static func band(feet: float) -> String:
	return "GALERIA" if feet>380.0 else ("TELHADOS" if feet<179.0 else "BAIRRO")

static func lessons() -> Array[Dictionary]:
	var result: Array[Dictionary] = []
	var hints := ["Explore a rua e desça pela escada da galeria.","Feche a válvula e volte à rua pela escada da direita.","Alcance o regulador por escada, toldo ou passarela.","Atravesse o portão e religue a fonte."]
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
