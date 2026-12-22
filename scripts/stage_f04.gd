extends RefCounted
# CA-F04-001 • Irmãos gêmeos • percurso de teste.
const WORLD_WIDTH := 4352.0
const FLOOR_Y := 300.0
const RESPAWN := Vector2(120,300)
const STORY_EVENT := Vector2(-1000,-1000)
const CHECKPOINT_LAYOUT_VERSION := 1
const MAIN_CHECKPOINT := Vector2(2320,300)
const TOP := 60.0
const LOWER := 540.0
# Paired dressing-room trunks and one rehearsal bench are optional one-way tops.
const SUPPORT_PROPS := [
	{"asset":"bau_estrela","art":Rect2(402,251,61,49),"top":Rect2(408,256,48,1)},
	{"asset":"banco","art":Rect2(1556,252,54,48),"top":Rect2(1561,257,44,1)},
	{"asset":"bau_lua","art":Rect2(4140,254,58,46),"top":Rect2(4146,259,46,1)}
]

static func metadata() -> Dictionary:
	return {"id":"f04_irmaos_gemeos","world_id":"world_01","world_title":"CIDADE DE PAPELÃO E ESTÚDIOS","stage_number":4,"stage_title":"IRMÃOS GÊMEOS","environment":"CA-F04-ART-001","boss_required":false,"test_only":true}

static func sections() -> Array[Dictionary]:
	return [
		{"x":0.0,"title":"ATO I","subtitle":"CAMARIM DA ESTRELA"},
		{"x":896.0,"title":"ATO II","subtitle":"O ENSAIO"},
		{"x":1792.0,"title":"ATO III","subtitle":"SALÃO DOS ESPELHOS"},
		{"x":2752.0,"title":"ATO IV","subtitle":"A TROCA DE FIGURINOS"},
		{"x":3648.0,"title":"ATO V","subtitle":"CAMARIM DA LUA"}]

static func ground() -> Array[Rect2]:
	return [
		Rect2(0,300,768,60), Rect2(896,300,768,60), Rect2(1792,300,832,60),
		Rect2(2752,300,768,60), Rect2(3648,300,704,60), Rect2(0,540,WORLD_WIDTH,60)]

static func catwalks() -> Array[Rect2]:
	return [
		Rect2(128,60,768,18), Rect2(1024,60,640,18), Rect2(1792,60,448,18),
		Rect2(2464,60,576,18), Rect2(3168,60,640,18), Rect2(3936,60,320,18),
		Rect2(470,170,154,18), Rect2(1950,170,154,18), Rect2(3040,170,154,18),
		Rect2(1080,410,154,18), Rect2(2350,410,154,18), Rect2(3730,410,154,18)]

static func platforms() -> Array[Rect2]:
	var surfaces := catwalks()
	for prop in SUPPORT_PROPS:
		surfaces.append(prop.top)
	return surfaces

static func platform_kind(_surface: Rect2) -> String:
	return "theatre_catwalk"

static func impulse_pads() -> Array[Dictionary]:
	var pads: Array[Dictionary] = []
	for deck in catwalks():
		if deck.position.y in [170.0,410.0]:
			pads.append({"rect":Rect2(deck.position+Vector2(10,94),Vector2(66,16)),"kind":"spring","speed":540.0})
	return pads

static func bonus_routes() -> Array[Dictionary]:
	return []

static func comic_cues() -> Array[Dictionary]:
	return []

static func crates() -> Array[Rect2]:
	return [Rect2(1330,506,34,34),Rect2(2830,266,34,34)]

static func low_beams() -> Array[Rect2]:
	return []

static func ladders() -> Array[Rect2]:
	return [
		Rect2(180,60,22,240), Rect2(1300,60,22,240), Rect2(2530,60,22,240),
		Rect2(3370,60,22,240), Rect2(4110,60,22,240),
		Rect2(650,300,22,240), Rect2(981,300,22,240), Rect2(1860,300,22,240),
		Rect2(2910,300,22,240), Rect2(4040,300,22,240),
		Rect2(580,60,22,110), Rect2(2060,60,22,110), Rect2(3180,60,22,110),
		Rect2(1190,300,22,110), Rect2(2460,300,22,110), Rect2(3840,300,22,110)]

static func ropes() -> Array[Vector3]:
	return [Vector3(1728,84,170),Vector3(2688,84,170)]

static func pressure_plates() -> Array[Rect2]:
	return [Rect2(1430,534,54,6)]

static func puzzle_gates() -> Array[Rect2]:
	return [Rect2(1550,416,92,124)]

static func medals() -> Array[Vector2]:
	return [
		Vector2(386,-2),Vector2(800,-2),Vector2(1150,-2),Vector2(1560,-2),
		Vector2(2190,-2),Vector2(2770,-2),Vector2(3620,-2),Vector2(4190,-2),
		Vector2(420,238),Vector2(1050,238),Vector2(1600,238),Vector2(2290,238),
		Vector2(2980,238),Vector2(3450,238),Vector2(3980,238),
		Vector2(432,194),Vector2(1583,195),Vector2(4169,197),
		Vector2(590,478),Vector2(1250,478),Vector2(1710,478),Vector2(2190,478),
		Vector2(2660,478),Vector2(3400,478),Vector2(3920,478)]

static func golden_hearts() -> Array[Vector2]:
	return []

static func checkpoint() -> Vector2:
	return MAIN_CHECKPOINT

static func checkpoints() -> Array[Vector2]:
	return [MAIN_CHECKPOINT]

static func exit_door() -> Rect2:
	return Rect2(4210,176,80,124)

static func enemy_patrols() -> Array[Vector3]:
	return [Vector3(322,458,60),Vector3(1700,1818,540),Vector3(2580,2690,60),Vector3(3910,3990,300)]

static func enemy_types() -> Array[String]:
	return ["capanga_leve","capanga_leve","capanga","capanga_leve"]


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
	for platform in catwalks()+ground():
		if platform.position.x>12:
			points.append(Vector3(platform.position.x,platform.position.y,1))
		if platform.end.x<WORLD_WIDTH-12:
			points.append(Vector3(platform.end.x,platform.position.y,-1))
	return points

static func moving_platforms() -> Array[Dictionary]:
	return [
		{"axis":"y","min_x":772,"max_x":772,"y":540,"min_y":300,"max_y":540,"width":120,"speed":84,"dwell":1.6,"label":"ELEVADOR"},
		{"axis":"x","min_x":2240,"max_x":2368,"y":60,"width":96,"speed":68,"dwell":1.4,"label":"CARRO"},
		{"axis":"y","min_x":3524,"max_x":3524,"y":540,"min_y":300,"max_y":540,"width":120,"speed":78,"dwell":1.6,"label":"ELEVADOR"}]

static func levers() -> Array[Vector3]:
	return [Vector3(2770,540,0)]

static func lever_gate() -> Rect2:
	return Rect2(3150,416,110,124)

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
	for section in sections():
		result.append({"x":section.x,"title":section.subtitle,"touch":"Espelhe os camarins, use os baús como apoios e escolha o palco ou as passarelas.","keys":"Espelhe os camarins, use os baús como apoios e escolha o palco ou as passarelas."})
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
	return clampf(feet-300.0,-240.0,240.0)

static func band(feet: float) -> String:
	return "PASSARELAS" if feet<=180.0 else ("SUBSOLO" if feet>390.0 else "PALCO")
