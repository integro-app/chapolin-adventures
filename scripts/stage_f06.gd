extends RefCounted
# CA-F06-001 • A oficina dos atrapalhados. Apenas no seletor de testes.
const WORLD_WIDTH := 4160.0
const FLOOR_Y := 300.0
const RESPAWN := Vector2(120,300)
const STORY_EVENT := Vector2(-1000,-1000)
const CHECKPOINT_LAYOUT_VERSION := 1
const MAIN_CHECKPOINT := Vector2(1890,300)
const TEST_DURATION := 2.6
const STATION_LABELS := ["COMPRESSOR","CALIBRAGEM","IGNIÇÃO"]
const STATION_RESULTS := ["PRESSÃO RESTAURADA","MOTOR REGULADO","O MOTOR PEGOU!"]
const CAR_START := Vector2(3690,300)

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
		{"x":2860.0,"title":"SETOR IV","subtitle":"A ÁREA DE TESTES"}
	]

static func ground() -> Array[Rect2]:
	return [Rect2(0,300,1184,60),Rect2(1440,300,2720,60),Rect2(1115,500,412,60)]

static func catwalks() -> Array[Rect2]:
	return [
		Rect2(680,154,268,18),Rect2(2150,100,704,18),
		Rect2(3060,158,164,18),Rect2(3420,158,128,18)
	]

static func platforms() -> Array[Rect2]:
	var surfaces := catwalks()
	for prop in PROP_SUPPORTS:
		surfaces.append(prop.top)
	return surfaces

static func platform_kind(_surface: Rect2) -> String:
	return "workshop_deck"

static func ladders() -> Array[Rect2]:
	return [
		Rect2(745,154,22,146),Rect2(886,154,22,146),
		Rect2(1158,300,22,200),Rect2(1444,300,22,200),
		Rect2(2209,100,22,200),Rect2(2779,100,22,200),
		Rect2(3088,158,22,142),Rect2(3496,158,22,142)
	]

static func moving_platforms() -> Array[Dictionary]:
	return [
		{"axis":"y","min_x":2030,"max_x":2030,"y":300,"min_y":100,"max_y":300,"width":120,"speed":78,"dwell":1.8,"label":"ELEVADOR"},
		{"axis":"x","min_x":3224,"max_x":3332,"y":158,"width":88,"speed":59,"dwell":1.4,"label":"TABLADO"}
	]

static func levers() -> Array[Vector3]:
	return [Vector3(1310,500,0),Vector3(2600,100,0),Vector3(3640,300,0)]

static func lever_gate() -> Rect2:
	return Rect2(3905,165,42,135)

static func checkpoints() -> Array[Vector2]:
	return [MAIN_CHECKPOINT]

static func checkpoint() -> Vector2:
	return MAIN_CHECKPOINT

static func exit_door() -> Rect2:
	return Rect2(4000,184,80,116)

static func medals() -> Array[Vector2]:
	var result: Array[Vector2] = []
	for x in [260,386,626,975,1064,1520,1795,1955,2250,2480,2780,2865,3170,3390,3600,3960]:
		result.append(Vector2(x,238))
	for x in [1205,1380,1490]:
		result.append(Vector2(x,438))
	for x in [773,858,3100,3180,3455]:
		result.append(Vector2(x,96 if x>=3000 else 92))
	for x in [2270,2380,2520,2675,2725]:
		result.append(Vector2(x,38))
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
	return []
static func ropes() -> Array[Vector3]:
	return []
static func pressure_plates() -> Array[Rect2]:
	return []
static func puzzle_gates() -> Array[Rect2]:
	return []
static func impulse_pads() -> Array[Dictionary]:
	return []
static func bonus_routes() -> Array[Dictionary]:
	return []
static func comic_cues() -> Array[Dictionary]:
	return []
static func golden_hearts() -> Array[Vector2]:
	return []
static func enemy_patrols() -> Array[Vector3]:
	return []
static func enemy_types() -> Array[String]:
	return []
static func moving_obstacles() -> Array[Vector3]:
	return []
static func combat_pickups() -> Array[Vector3]:
	return []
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
	for section in sections():
		result.append({"x":section.x,"title":section.subtitle,"touch":"Use os painéis para consertar o carro.","keys":"Use os painéis para consertar o carro."})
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
