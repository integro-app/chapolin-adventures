extends RefCounted
# CA-F07-LEVEL-002 • Operação Tripa Seca (seletor de testes).
const WORLD_WIDTH := 4720.0
const FLOOR_Y := 300.0
const RESPAWN := Vector2(116,300)
const STORY_EVENT := Vector2(-1000,-1000)
const CHECKPOINT_LAYOUT_VERSION := 3
const MAIN_CHECKPOINT := Vector2(2704,300)
const RESCUE_KEY := Vector2(1180,438)
const CHASE_DURATION := 5.2
const LOOKOUT_WINDOW := Rect2(710,135,71,60)
const FORWARD_HATCH := Vector2(2070,300)
const CHASE_START_X := 3350.0
const CHASE_END_X := 4525.0
const ROOF_Y := 100.0
const LABELS := ["CHAVE NO PORÃO","RESGATAR A MORADORA","SEGUIR AS PEGADAS"]
const MESSAGES := ["PORTÃO DA SALA ABERTO","MORADORA RESGATADA","TRIPA SECA À VISTA!"]

# Contact tops share coordinates with the artwork. One-way; not required for the chase.
const FURNITURE := [
	{"asset":"mesa","art":Rect2(398,246,109,54),"top":Rect2(404,250,96,1)},
	{"asset":"caixote","art":Rect2(1424,262,37,38),"top":Rect2(1427,265,30,1)},
	{"asset":"caixote","art":Rect2(4068,64,36,36),"top":Rect2(4071,67,30,1)}
]

# Roof tiles are the real flush surface (not extra floating platforms).
const ROOF_TILES := [Rect2(3750,100,58,14),Rect2(4000,100,66,14),Rect2(4250,100,58,14)]
const ROOF_TILE_EDGES := [3750.0,3808.0,4000.0,4066.0,4250.0,4308.0]

# Architectural openings connect the street entrance and the rescue-room threshold.
const ENTRY_ARCH := Rect2(280,151,94,149)
const RESCUE_ARCH := Rect2(2454,155,82,145)
const RECOVERY_BALCONIES := [Rect2(3585,178,375,18),Rect2(3954,173,144,18),Rect2(4222,170,108,18)]

static func metadata() -> Dictionary:
	return {"id":"f07_operacao_tripa_seca","world_id":"world_01","world_title":"CIDADE DE PAPELÃO E ESTÚDIOS","stage_number":7,"stage_title":"OPERAÇÃO TRIPA SECA","environment":"CA-F07-CASA-FUGA-001","boss_required":false,"test_only":true}

static func sections() -> Array[Dictionary]:
	return [
		{"x":0.0,"title":"ATO I","subtitle":"ENTRADA DA RESIDÊNCIA"},
		{"x":915.0,"title":"ATO II","subtitle":"O PORÃO"},
		{"x":1610.0,"title":"ATO III","subtitle":"O RESGATE"},
		{"x":2850.0,"title":"ATO IV","subtitle":"FUGA PELOS TELHADOS"}
	]

static func ground() -> Array[Rect2]:
	return [Rect2(0,300,1040,60),Rect2(1264,300,3456,60),Rect2(980,500,1195,60)]

static func decks() -> Array[Rect2]:
	var result: Array[Rect2] = [
		Rect2(510,159,404,18),Rect2(2096,174,348,18),
		Rect2(2848,100,752,18),Rect2(3704,100,46,18),Rect2(3808,100,192,18),
		Rect2(4066,100,184,18),Rect2(4308,100,261,18)
	]
	result.append_array(RECOVERY_BALCONIES)
	return result

static func platforms() -> Array[Rect2]:
	var result := decks()
	for prop in FURNITURE:
		result.append(prop.top)
	return result

static func platform_kind(_surface: Rect2) -> String:
	return "residence_roof"

static func ladders() -> Array[Rect2]:
	return [
		Rect2(525,159,22,141),Rect2(873,159,22,141),
		Rect2(1016,300,22,200),Rect2(1273,300,22,200),Rect2(2059,300,22,200),
		Rect2(2132,174,22,126),Rect2(2394,174,22,126),
		Rect2(2939,100,22,200),Rect2(4129,100,22,200),
		Rect2(3736,100,22,78),Rect2(3805,100,22,78),Rect2(3905,100,22,78),
		Rect2(4067,100,22,73),Rect2(4309,100,22,70)
	]

static func moving_platforms() -> Array[Dictionary]:
	return []

static func levers() -> Array[Vector3]:
	return [Vector3(1180,500,0),Vector3(2525,300,0),Vector3(3210,100,0)]

static func lever_gate() -> Rect2:
	return Rect2(1986,175,48,125)

static func rescue_gate() -> Rect2:
	return RESCUE_ARCH

static func checkpoints() -> Array[Vector2]:
	return [MAIN_CHECKPOINT]

static func checkpoint() -> Vector2:
	return MAIN_CHECKPOINT

static func exit_door() -> Rect2:
	return Rect2(4390,-14,94,114)

static func medals() -> Array[Vector2]:
	var result: Array[Vector2] = []
	for x in [230,345,782,907,1335,1512,1755,1850,2120,2250,2460,2780,3050,3570,4050]:
		result.append(Vector2(x,238))
	for x in [1058,1130,1235,1410,1640,1860,1988]:
		result.append(Vector2(x,438))
	for x in [575,630,734,828]:
		result.append(Vector2(x,97))
	for x in [1550,1624]:
		result.append(Vector2(x,238))
	for x in [2200,2310,2354]:
		result.append(Vector2(x,112))
	for x in [3690,3774,3860,3912]:
		result.append(Vector2(x,116))
	for x in [3020,3110,3320,3450,3525,3775,3940,4040,4200,4325]:
		result.append(Vector2(x,38))
	return result

# Time is allowed to advance only far enough for the next beat to be on camera.
static func chase_limit(feet: Vector2) -> float:
	if feet.y>135.0 or feet.x<3260.0:
		return 0.60
	if feet.x<3480.0:
		return 1.35
	if feet.x<3780.0:
		return 2.58
	if feet.x<3990.0:
		return 4.10
	if feet.x<4235.0:
		return 4.70
	return CHASE_DURATION

static func villain_position(seconds: float) -> Vector2:
	var x := CHASE_START_X
	if seconds >= 0.60 and seconds < 2.58:
		x=lerpf(CHASE_START_X,3760.0,clampf((seconds-0.60)/1.98,0.0,1.0))
	elif seconds >= 2.58 and seconds < 3.21:
		x=3760.0
	elif seconds >= 3.21 and seconds<4.10:
		x=lerpf(3760.0,4030.0,clampf((seconds-3.21)/0.89,0.0,1.0))
	elif seconds >= 4.10 and seconds<4.70:
		x=lerpf(4030.0,4247.0,clampf((seconds-4.10)/0.60,0.0,1.0))
	elif seconds >= 4.70:
		x=lerpf(4247.0,CHASE_END_X,clampf((seconds-4.70)/(CHASE_DURATION-4.70),0.0,1.0))
	var arc := 0.0
	if x>3566.0 and x<3745.0:
		arc=sin(PI*(x-3566.0)/179.0)*51.0
	return Vector2(x,ROOF_Y-arc)

static func villain_waiting(seconds: float) -> bool:
	return seconds<=0.605 or (seconds>=2.58 and seconds<=3.215) or absf(seconds-4.10)<0.006 or absf(seconds-4.70)<0.006

static func ledge_grab_points() -> Array[Vector3]:
	var result: Array[Vector3] = []
	for surface in decks()+ground():
		if surface.position.x>12 and not (surface.position.y==ROOF_Y and surface.position.x in ROOF_TILE_EDGES):
			result.append(Vector3(surface.position.x,surface.position.y,1))
		if surface.end.x<WORLD_WIDTH-12 and not (surface.position.y==ROOF_Y and surface.end.x in ROOF_TILE_EDGES):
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
	return "PORÃO" if feet>382.0 else ("TELHADOS" if feet<177.0 else "RESIDÊNCIA")

static func lessons() -> Array[Dictionary]:
	var result: Array[Dictionary] = []
	for section in sections():
		result.append({"x":section.x,"title":section.subtitle,"touch":"Investigue a casa, resgate a moradora e siga pela cobertura.","keys":"Investigue a casa, resgate a moradora e siga pela cobertura."})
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
