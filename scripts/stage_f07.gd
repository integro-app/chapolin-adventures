extends RefCounted
# CA-F07-LEVEL-002 • Operação Tripa Seca (seletor de testes).
const WORLD_WIDTH := 6460.0
const FLOOR_Y := 300.0
const RESPAWN := Vector2(116,300)
const STORY_EVENT := Vector2(-1000,-1000)
const CHECKPOINT_LAYOUT_VERSION := 3
const MAIN_CHECKPOINT := Vector2(2704,300)
const RESCUE_KEY := Vector2(1180,438)
const CHASE_DURATION := 12.0
const LOOKOUT_WINDOW := Rect2(710,135,71,60)
const FORWARD_HATCH := Vector2(2070,300)
const CHASE_START_X := 3350.0
const CHASE_END_X := 6320.0
const DOG := Vector2(6234,100)
const NEW_GAPS := [Vector2(4569,4670),Vector2(4930,5020),Vector2(5310,5410),Vector2(5770,5870)]
const ROOF_Y := 100.0
const LABELS := ["CHAVE NO PORÃO","PROCURAR BEBÊ NO QUARTO","SEGUIR AS PEGADAS"]
const MESSAGES := ["QUARTO DE BEBÊ ABERTO","O QUARTO ESTÁ VAZIO. SIGA AS PEGADAS!","TRIPA SECA À VISTA!"]

# Contact tops share coordinates with the artwork. One-way; not required for the chase.
# Balcony crates provide ladder-free return steps from the recovery route.
const FURNITURE := [
	{"asset":"mesa","art":Rect2(398,246,109,54),"top":Rect2(404,250,96,1)},
	{"asset":"caixote","art":Rect2(1424,262,37,38),"top":Rect2(1427,265,30,1)},
	{"asset":"caixote","art":Rect2(4068,64,36,36),"top":Rect2(4071,67,30,1)},
	{"asset":"caixote","art":Rect2(4679,140,47,43),"top":Rect2(4683,144,39,1)},
	{"asset":"mesa","art":Rect2(5001,144,90,47),"top":Rect2(5007,149,78,1)},
	{"asset":"caixote","art":Rect2(5826,144,52,42),"top":Rect2(5830,148,44,1)}
]

# Roof tiles are the real flush surface (not extra floating platforms).
const ROOF_TILES := [Rect2(3750,100,58,14),Rect2(4000,100,66,14),Rect2(4250,100,58,14)]
const ROOF_TILE_EDGES := [3750.0,3808.0,4000.0,4066.0,4250.0,4308.0]

# Architectural openings connect the street entrance and the rescue-room threshold.
const ENTRY_ARCH := Rect2(280,151,94,149)
const RESCUE_ARCH := Rect2(2454,155,82,145)
const RECOVERY_BALCONIES := [
	Rect2(3585,178,375,18),Rect2(3954,173,144,18),Rect2(4222,170,108,18),
	Rect2(4535,183,247,18),Rect2(4898,191,246,18),Rect2(5278,180,254,18),Rect2(5738,186,278,18)
]

static func metadata() -> Dictionary:
	return {"id":"f07_operacao_tripa_seca","world_id":"world_01","world_title":"CIDADE DE PAPELÃO E ESTÚDIOS","stage_number":7,"stage_title":"OPERAÇÃO TRIPA SECA","environment":"CA-F07-HISTORIA-002","boss_required":false,"test_only":true}

static func sections() -> Array[Dictionary]:
	return [
		{"x":0.0,"title":"ATO I","subtitle":"ENTRADA DA RESIDÊNCIA"},
		{"x":915.0,"title":"ATO II","subtitle":"O PORÃO"},
		{"x":1610.0,"title":"ATO III","subtitle":"O QUARTO DE BEBÊ"},
		{"x":2850.0,"title":"ATO IV","subtitle":"FUGA PELOS TELHADOS"},
		{"x":4480.0,"title":"ATO V","subtitle":"AS CASAS VIZINHAS"}
	]

static func ground() -> Array[Rect2]:
	return [Rect2(0,300,1040,60),Rect2(1264,300,5196,60),Rect2(980,500,1195,60)]

static func decks() -> Array[Rect2]:
	var result: Array[Rect2] = [
		Rect2(510,159,404,18),Rect2(2096,174,348,18),
		Rect2(2848,100,752,18),Rect2(3704,100,46,18),Rect2(3808,100,192,18),
		Rect2(4066,100,184,18),Rect2(4308,100,261,18),
		Rect2(4670,100,260,18),Rect2(5020,100,290,18),Rect2(5410,100,360,18),Rect2(5870,100,480,18)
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
		Rect2(4067,100,22,73),Rect2(4309,100,22,70),
		Rect2(5472,100,22,80),Rect2(5957,100,22,86),
		Rect2(4766,183,22,117),Rect2(5121,191,22,109),Rect2(5506,180,22,120),Rect2(5987,186,22,114)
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
	return Rect2(6208,-14,107,114)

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
	for x in [3020,3110,3320,3450,3525,3775,3940,4040,4200,4325,4465,4533,4702,4800,4893,5050,5170,5285,5450,5560,5680,5900,6035,6155]:
		result.append(Vector2(x,38))
	for pos in [Vector2(4617,22),Vector2(4975,22),Vector2(5360,22),Vector2(5820,22),Vector2(4625,121),Vector2(5016,87),Vector2(5360,118),Vector2(5852,86)]:
		result.append(pos)
	return result

# Time is allowed to advance only far enough for the next beat to be on camera.
const CHASE_BEATS := [
	Vector3(3260,0.6,3350),Vector3(3480,1.35,3505),Vector3(3780,2.58,3760),
	Vector3(3990,4.10,4030),Vector3(4235,4.70,4247),Vector3(4420,5.55,4495),
	Vector3(4640,6.65,4718),Vector3(4890,7.70,4940),Vector3(5190,8.75,5185),
	Vector3(5410,9.55,5460),Vector3(5650,10.3,5690),Vector3(5860,11.25,5940),
	Vector3(6060,11.82,6150),Vector3(6170,CHASE_DURATION,CHASE_END_X)
]

static func chase_limit(feet: Vector2) -> float:
	# Wait on the balcony too: the next silhouette remains in view until the
	# player climbs back out. At street level the chase does not advance.
	if feet.y>205.0:
		return 0.60
	for beat in CHASE_BEATS:
		if feet.x<beat.x:
			return beat.y
	return CHASE_DURATION

static func villain_position(seconds: float) -> Vector2:
	var x := CHASE_START_X
	for i in range(1,CHASE_BEATS.size()):
		var begin: Vector3=CHASE_BEATS[i-1]
		var finish: Vector3=CHASE_BEATS[i]
		if seconds<begin.y:
			break
		if seconds<=finish.y:
			var progress:=clampf((seconds-begin.y)/(finish.y-begin.y),0.0,1.0)
			x=lerpf(begin.z,finish.z,progress)
			break
		x=finish.z
	var arc := 0.0
	for gap in [Vector2(3566,3745)]+NEW_GAPS:
		if x>gap.x-12 and x<gap.y+12:
			var span: Vector2=gap+Vector2(-12,12)
			arc=sin(PI*(x-span.x)/(span.y-span.x))*53.0
	return Vector2(x,ROOF_Y-arc)

static func villain_waiting(seconds: float) -> bool:
	for beat in CHASE_BEATS:
		if absf(seconds-beat.y)<0.008:
			return true
	return seconds<=0.60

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
	return [
		{"x":315.0,"text":"O CASAL PEDIU SOCORRO. BEBÊ ESTÁ NA CASA!"},
		{"x":2084.0,"text":"A CHAVE ABRE O QUARTO DE BEBÊ."},
		{"x":2748.0,"text":"PEGADAS NA ESCADA! VAMOS PELO TELHADO."}
	]
static func golden_hearts() -> Array[Vector2]:
	return []
static func enemy_patrols() -> Array[Vector3]:
	# One accomplice watches the lower exploration lane, not the rooftop pursuit.
	return [Vector3(5324,5390,180)]
static func enemy_types() -> Array[String]:
	return ["capanga"]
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
		result.append({"x":section.x,"title":section.subtitle,"touch":"Encontre Bebê e siga Tripa Seca pelos telhados.","keys":"Encontre Bebê e siga Tripa Seca pelos telhados."})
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
