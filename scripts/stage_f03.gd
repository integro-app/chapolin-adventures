extends RefCounted
# CA-F03-LAYOUT-001 — original backstage theatre, three navigable bands.
const WORLD_WIDTH := 4800.0
const FLOOR_Y := 300.0
const RESPAWN := Vector2(120,300)
const STORY_EVENT := Vector2(-1000,-1000)
const CHECKPOINT_LAYOUT_VERSION := 1
const MAIN_CHECKPOINT := Vector2(2500,300)
const TOP := 60.0
const LOWER := 540.0
# Native texture rectangles and the opaque, walkable pixels of their upper edges.
const SCENERY := [
	{"asset":"bench","sprite":Rect2(297,254,72,46),"top":Rect2(2,14,70,1)},
	{"asset":"cases","sprite":Rect2(680,456,108,84),"top":Rect2(18,35,72,1)},
	{"asset":"cases","sprite":Rect2(3360,216,108,84),"top":Rect2(18,35,72,1)},
	{"asset":"bench","sprite":Rect2(4550,254,72,46),"top":Rect2(2,14,70,1)},
]

static func scenery_surface(prop: Dictionary) -> Rect2:
	var sprite: Rect2=prop.sprite
	var top: Rect2=prop.top
	return Rect2(sprite.position+top.position,top.size)

static func metadata() -> Dictionary:
	return {"id":"f03_o_ventriloquo","world_id":"world_01","world_title":"CIDADE DE PAPELÃO E ESTÚDIOS","stage_number":3,"stage_title":"O VENTRÍLOQUO","environment":"CA-F03-ART-001","boss_required":false,"test_only":true}

static func sections() -> Array[Dictionary]:
	return [{"x":0.0,"title":"ATO I","subtitle":"ENTRADA DO TEATRO"},{"x":970.0,"title":"ATO II","subtitle":"PALCO PRINCIPAL"},{"x":1920.0,"title":"ATO III","subtitle":"CAMARINS"},{"x":2910.0,"title":"ATO IV","subtitle":"OFICINA CÊNICA"},{"x":3900.0,"title":"ATO V","subtitle":"BASTIDORES"}]

static func ground() -> Array[Rect2]:
	return [Rect2(0,300,840,60),Rect2(970,300,820,60),Rect2(1920,300,860,60),Rect2(2910,300,860,60),Rect2(3900,300,900,60),Rect2(0,540,4800,60)]

static func catwalks() -> Array[Rect2]:
	return [Rect2(160,60,650,18),Rect2(950,60,840,18),Rect2(1920,60,540,18),Rect2(2610,60,710,18),Rect2(3460,60,720,18),Rect2(4310,60,400,18),
		Rect2(360,170,140,18),Rect2(1260,170,150,18),Rect2(2300,170,150,18),Rect2(3050,170,155,18),Rect2(4030,170,140,18),
		Rect2(420,410,145,18),Rect2(1540,410,150,18),Rect2(2620,410,140,18),Rect2(3470,410,160,18),Rect2(4300,410,140,18),
		# Staggered ledges across the scenery rails, away from the moving deck shafts.
		Rect2(817,115,124,18),Rect2(3326,114,128,18),Rect2(4186,115,118,18),
		Rect2(794,455,44,18),Rect2(3200,450,75,18)]

static func platforms() -> Array[Rect2]:
	var result := catwalks()
	for prop in SCENERY:
		result.append(scenery_surface(prop))
	return result

static func platform_kind(_surface: Rect2) -> String:
	return "theatre_catwalk"

static func impulse_pads() -> Array[Dictionary]:
	return [{"rect":Rect2(385,264,66,16),"kind":"spring","speed":540.0},{"rect":Rect2(1290,264,66,16),"kind":"spring","speed":540.0},{"rect":Rect2(2355,264,66,16),"kind":"spring","speed":540.0},{"rect":Rect2(3085,264,66,16),"kind":"spring","speed":540.0},{"rect":Rect2(460,504,66,16),"kind":"spring","speed":540.0},{"rect":Rect2(1575,504,66,16),"kind":"spring","speed":540.0},{"rect":Rect2(3500,504,66,16),"kind":"spring","speed":540.0}]

static func bonus_routes() -> Array[Dictionary]:
	return []

static func comic_cues() -> Array[Dictionary]:
	return []

static func crates() -> Array[Rect2]:
	return [Rect2(700,266,34,34),Rect2(1450,266,34,34),Rect2(2050,506,34,34),Rect2(3620,506,34,34)]

static func low_beams() -> Array[Rect2]:
	return []

static func ladders() -> Array[Rect2]:
	return [Rect2(245,60,22,240),Rect2(1120,60,22,240),Rect2(2200,60,22,240),Rect2(3175,60,22,240),Rect2(4100,60,22,240),Rect2(4490,60,22,240),
		Rect2(600,300,22,240),Rect2(1400,300,22,240),Rect2(2350,300,22,240),Rect2(3300,300,22,240),Rect2(4500,300,22,240),
		Rect2(467,60,22,110),Rect2(1350,60,22,110),Rect2(2390,60,22,110),Rect2(3120,60,22,110),Rect2(4050,60,22,110),
		Rect2(500,300,22,110),Rect2(1600,300,22,110),Rect2(2670,300,22,110),Rect2(3550,300,22,110),Rect2(4380,300,22,110)]

static func ropes() -> Array[Vector3]:
	return [Vector3(905,90,170),Vector3(1855,90,170),Vector3(2845,90,170),Vector3(3835,90,170)]

static func pressure_plates() -> Array[Rect2]:
	return []

static func puzzle_gates() -> Array[Rect2]:
	return []

static func medals() -> Array[Vector2]:
	# Chest-height paths, including a set of rehearsed jumps along the scenery ledges.
	var result: Array[Vector2]=[]
	for x in [735,1520,2420,3150,4025,4600]:
		result.append(Vector2(x,TOP-62))
	for x in [1025,2740,3650]:
		result.append(Vector2(x,FLOOR_Y-62))
	for x in [550,1870,2820,4400]:
		result.append(Vector2(x,LOWER-62))
	for prop in SCENERY:
		var r:=scenery_surface(prop)
		result.append(Vector2(r.get_center().x,r.position.y-62))
	result.append_array([Vector2(878,53),Vector2(3384,52),Vector2(4245,53),
		Vector2(815,393),Vector2(3238,388)])
	return result

static func golden_hearts() -> Array[Vector2]:
	return []

static func checkpoint() -> Vector2:
	return MAIN_CHECKPOINT

static func checkpoints() -> Array[Vector2]:
	return [MAIN_CHECKPOINT]

static func exit_door() -> Rect2:
	return Rect2(4680,200,65,100)

static func enemy_patrols() -> Array[Vector3]:
	# Traversal alternatives bypass these encounters; the safe checkpoint is untouched.
	return [Vector3(1060,1220,60),Vector3(3210,3330,300),
		Vector3(3670,3830,540),Vector3(4190,4330,300)]

static func enemy_types() -> Array[String]:
	return ["capanga_leve","capanga","capanga_leve","capanga"]

static func moving_obstacles() -> Array[Vector3]:
	return []

static func combat_pickups() -> Array[Vector3]:
	# Corneta opcional no subsolo e marreta atrás da primeira patrulha elevada.
	return [Vector3(1500,-2,1),Vector3(1820,478,2)]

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
	# Shafts fit the deck and rider without entering a neighboring solid.
	return [{"axis":"y","min_x":844,"max_x":844,"y":540,"min_y":300,"max_y":540,"width":122,"speed":82,"dwell":1.7,"label":"MONTACARGAS"},
		{"axis":"y","min_x":1794,"max_x":1794,"y":300,"min_y":60,"max_y":300,"width":122,"speed":78,"dwell":1.7,"label":"ELEVADOR"},
		{"axis":"x","min_x":2460,"max_x":2518,"y":60,"width":92,"speed":48,"dwell":1.5,"label":"PASSARELA MÓVEL"},
		{"axis":"y","min_x":3774,"max_x":3774,"y":540,"min_y":300,"max_y":540,"width":122,"speed":82,"dwell":1.7,"label":"MONTACARGAS"}]

static func levers() -> Array[Vector3]:
	return []

static func lever_gate() -> Rect2:
	return Rect2(-1000,-1000,0,0)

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
		"Salte sobre o banco e experimente as passarelas em degraus.",
		"Use a corda ou mude de altura para evitar a patrulha.",
		"Ative o checkpoint dos camarins antes de seguir.",
		"Use o baú como apoio; a oficina tem um capanga mais resistente.",
		"Alterne entre o palco e as passarelas para alcançar a saída."
	]
	var acts:=sections()
	for i in range(acts.size()):
		var part: Dictionary=acts[i]
		result.append({"x":part.x,"title":part.subtitle,"touch":hints[i],"keys":hints[i]})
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
