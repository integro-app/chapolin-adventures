extends RefCounted
# CA-F02-ACTION-001: platform adventure, independent stage geometry; no boss.
const WORLD_WIDTH := 5400.0
const FLOOR_Y := 300.0
const RESPAWN := Vector2(120,300)
const STORY_EVENT := Vector2(2560,300)
const CHECKPOINT_LAYOUT_VERSION := 1
const REELS := [Vector2(1340,146),Vector2(5070,137)]

static func metadata() -> Dictionary:
	return {"id":"f02_o_show_deve_continuar","world_id":"world_01","world_title":"CIDADE DE PAPELÃO E ESTÚDIOS","stage_number":2,"stage_title":"O SHOW DEVE CONTINUAR","environment":"CA-F02-ACTION-001","boss_required":false,"checkpoint_girl_id":"CA-CP-GIRL-BASE-001","checkpoint_variant":"red"}

static func sections() -> Array[Dictionary]:
	return [{"x":0.0,"title":"ATO I","subtitle":"O ANTIGO ESTÚDIO"},{"x":750.0,"title":"ATO II","subtitle":"CINEMA MUDO"},{"x":1650.0,"title":"ATO III","subtitle":"SALA DE SOM"},{"x":2600.0,"title":"ATO IV","subtitle":"GALPÃO DE CENÁRIOS"},{"x":3800.0,"title":"ATO V","subtitle":"A ÚLTIMA SESSÃO"}]

static func ground() -> Array[Rect2]:
	return [Rect2(0,300,520,60),Rect2(595,300,915,60),Rect2(1590,300,985,60),Rect2(2655,300,365,60),Rect2(3100,300,780,60),Rect2(3955,300,780,60),Rect2(4815,300,585,60)]

static func platforms() -> Array[Rect2]:
	return [Rect2(280,247,132,18),Rect2(390,195,112,18),Rect2(680,252,120,18),Rect2(870,221,215,18),Rect2(1210,178,180,18),Rect2(1450,255,76,18),Rect2(1700,210,155,18),Rect2(2220,195,190,18),Rect2(2500,250,70,18),Rect2(2750,245,130,18),Rect2(2810,180,145,18),Rect2(2980,238,62,18),Rect2(3130,180,200,18),Rect2(3440,230,170,18),Rect2(3650,180,82,18),Rect2(4140,185,185,18),Rect2(4530,214,205,18),Rect2(4635,157,94,18),Rect2(4900,229,186,18),Rect2(5015,169,112,18)]

static func platform_kind(surface: Rect2) -> String:
	return "scaffold"

static func impulse_pads() -> Array[Dictionary]:
	return [{"rect":Rect2(1100,258,70,16),"kind":"awning_red","speed":490.0},{"rect":Rect2(3960,264,108,16),"kind":"seesaw","speed":530.0},{"rect":Rect2(4350,252,68,16),"kind":"awning_yellow","speed":490.0}]

static func bonus_routes() -> Array[Dictionary]:
	return [{"pad":0,"platform":4,"label":"FILME","hint":"Use o toldo ou a escada para buscar o filme!"},{"pad":1,"platform":15,"label":"BONUS","hint":"Quicar na gangorra leva à passarela!"}]

static func comic_cues() -> Array[Dictionary]:
	return [{"x":760.0,"text":"LUZ, CÂMERA... ATRAPALHAÇÃO!"},{"x":3890.0,"text":"CHUVA DE MENTIRINHA!"}]

static func crates() -> Array[Rect2]:
	return [Rect2(185,266,34,34),Rect2(810,266,34,34),Rect2(1630,266,34,34),Rect2(2775,266,34,34),Rect2(4120,266,34,34),Rect2(4860,266,34,34)]

static func low_beams() -> Array[Rect2]:
	return []

static func ladders() -> Array[Rect2]:
	return [Rect2(342,247,22,53),Rect2(735,252,22,48),Rect2(930,221,22,79),Rect2(1290,178,22,122),Rect2(1770,210,22,90),Rect2(2300,195,22,105),Rect2(2790,245,22,55),Rect2(2865,180,22,120),Rect2(3220,180,22,120),Rect2(3500,230,22,70),Rect2(3680,180,22,120),Rect2(4210,185,22,115),Rect2(4610,214,22,86),Rect2(4960,229,22,71),Rect2(5060,169,22,131)]

static func ropes() -> Array[Vector3]:
	return [Vector3(3060,90,146),Vector3(3915,90,146)]

static func pressure_plates() -> Array[Rect2]:
	return []

static func puzzle_gates() -> Array[Rect2]:
	return []

static func medals() -> Array[Vector2]:
	return [Vector2(450,158),Vector2(1335,140),Vector2(1790,175),Vector2(2375,160),Vector2(2900,145),Vector2(3260,145),Vector2(4225,150),Vector2(4690,123),Vector2(5075,134)]

static func golden_hearts() -> Array[Vector2]:
	return [Vector2(190,270),Vector2(310,216),Vector2(365,215),Vector2(425,163),Vector2(478,165),Vector2(505,259),Vector2(550,239),Vector2(605,260),Vector2(675,270),Vector2(735,222),Vector2(785,220),Vector2(860,270),Vector2(920,190),Vector2(985,190),Vector2(1050,190),Vector2(1115,222),Vector2(1160,173),Vector2(1230,146),Vector2(1290,146),Vector2(1370,146),Vector2(1440,225),Vector2(1505,230),Vector2(1550,220),Vector2(1600,266),Vector2(1670,270),Vector2(1730,178),Vector2(1820,179),Vector2(1885,270),Vector2(1965,270),Vector2(2050,270),Vector2(2160,270),Vector2(2250,164),Vector2(2310,164),Vector2(2390,164),Vector2(2440,270),Vector2(2490,270),Vector2(2540,220),Vector2(2615,232),Vector2(2665,265),Vector2(2725,270),Vector2(2790,215),Vector2(2850,148),Vector2(2920,148),Vector2(2995,208),Vector2(3060,225),Vector2(3125,270),Vector2(3170,149),Vector2(3230,148),Vector2(3300,148),Vector2(3370,270),Vector2(3440,270),Vector2(3490,199),Vector2(3550,199),Vector2(3655,149),Vector2(3705,149),Vector2(3790,270),Vector2(3860,265),Vector2(3918,235),Vector2(3970,229),Vector2(4030,220),Vector2(4100,177),Vector2(4190,153),Vector2(4290,153),Vector2(4365,220),Vector2(4430,270),Vector2(4535,183),Vector2(4600,183),Vector2(4655,126),Vector2(4710,126),Vector2(4775,232),Vector2(4825,270),Vector2(4920,198),Vector2(5000,198),Vector2(5040,137),Vector2(5105,137),Vector2(5170,270),Vector2(5250,270)]

static func checkpoint() -> Vector2:
	return Vector2(2480,300)

static func checkpoints() -> Array[Vector2]:
	return [checkpoint(),Vector2(4090,300)]

static func exit_door() -> Rect2:
	return Rect2(5280,200,65,100)

static func enemy_patrols() -> Array[Vector3]:
	return [Vector3(430,490,300),Vector3(650,760,300),Vector3(902,1048,221),Vector3(1330,1450,300),Vector3(1700,1800,300),Vector3(2230,2380,195),Vector3(2680,2730,300),Vector3(3150,3290,180),Vector3(3390,3480,300),Vector3(3700,3724,300),Vector3(4360,4430,300),Vector3(4560,4675,214),Vector3(5135,5220,300)]

static func enemy_types() -> Array[String]:
	return ["capanga_leve","capanga_leve","capanga_leve","capanga","capanga_leve","capanga_leve","capanga_leve","capanga","capanga_leve","capanga_leve","capanga","capanga_leve","capanga_leve"]

static func moving_obstacles() -> Array[Vector3]:
	return [Vector3(780,850,300),Vector3(1375,1450,300),Vector3(1755,1835,300),Vector3(2705,2770,300),Vector3(3330,3430,300),Vector3(3790,3845,300),Vector3(4450,4520,300),Vector3(5160,5235,300)]

static func combat_pickups() -> Array[Vector3]:
	return [Vector3(200,270,1),Vector3(630,270,4),Vector3(1605,270,2),Vector3(2445,270,4),Vector3(2665,270,1),Vector3(3520,270,3),Vector3(4050,270,5),Vector3(4835,270,4)]

static func nano_pickups() -> Array[Vector2]:
	return [Vector2(2710,270),Vector2(4400,270)]

static func nano_tunnels() -> Array[Rect2]:
	return []

static func ledge_grab_points() -> Array[Vector3]:
	var points: Array[Vector3] = []
	for platform in platforms():
		if FLOOR_Y-platform.position.y>=90.0:
			points.append(Vector3(platform.position.x,platform.position.y,1))
			points.append(Vector3(platform.end.x,platform.position.y,-1))
	return points

static func moving_platforms() -> Array[Dictionary]:
	return [{"min_x":1900.0,"max_x":2170.0,"y":235.0,"width":76.0,"speed":66.0},{"min_x":4350.0,"max_x":4500.0,"y":210.0,"width":76.0,"speed":75.0},{"min_x":3150.0,"max_x":3380.0,"y":248.0,"width":66.0,"speed":70.0}]

static func levers() -> Array[Vector3]:
	return [Vector3(3500,300,1),Vector3(2400,300,2),Vector3(1900,300,3),Vector3(2010,300,4),Vector3(2120,300,5)]

static func lever_gate() -> Rect2:
	return Rect2(3740,65,18,235)

static func fragile_walls() -> Array[Rect2]:
	return [Rect2(1000,177,22,44),Rect2(4250,141,22,44)]

static func secret_rewards() -> Array[Vector2]:
	return [Vector2(1045,190),Vector2(4290,153)]

static func story_dialogue(scene_id: String) -> Array[Dictionary]:
	match scene_id:
		"intro":
			return [{"speaker":"NARRADOR","line1":"Os velhos estúdios serão fechados.","line2":"Mas ainda há muitas histórias para contar.","shot":"wide"},{"speaker":"EMPREGADO","line1":"Queria visitar os palcos mais uma vez.","line2":"Oh! E agora, quem poderá me defender?","shot":"woman"},{"speaker":"CHAPOLIN","line1":"Eu! O Chapolin Colorado!","line2":"A sessão ainda não terminou!","shot":"entrance"},{"speaker":"EMPREGADO","line1":"Encontre as duas latas de filme.","line2":"E ligue o velho projetor para a despedida.","shot":"two"}]
		"checkpoint":
			return [{"speaker":"EMPREGADO","line1":"Aqui gravávamos as grandes comédias.","line2":"Ainda falta visitar o galpão e o último palco.","shot":"two"},{"speaker":"CHAPOLIN","line1":"Vou abrir a passagem para a última sessão!","line2":"Não se afobe!","shot":"two"}]
		"rescue":
			return [{"speaker":"EMPREGADO","line1":"Obrigado por me trazer de volta.","line2":"Nunca esquecerei estes velhos estúdios.","shot":"two"},{"speaker":"CHAPOLIN","line1":"O show deve continuar!","line2":"Não contavam com a minha astúcia!","shot":"celebrate"},{"speaker":"NARRADOR","line1":"Fim da sessão. Uma nova aventura nos espera.","line2":"A seguir: O ventríloquo.","shot":"teaser"}]
	return []

static func rescue_npc() -> Vector2:
	return Vector2(5190,300)

static func checkpoint_index_from_save(data: Dictionary) -> int:
	return clampi(int(data.get("tutorial_checkpoint_index",-1)),-1,checkpoints().size()-1)

static func lessons() -> Array[Dictionary]:
	return [{"x":0.0,"title":"ESTÚDIO","touch":"Pule os vãos; derrote os figurantes.","keys":"Pule os vãos; derrote os figurantes."},{"x":750.0,"title":"CINEMA MUDO","touch":"Suba para pegar o filme. Cuidado com os objetos!","keys":"Suba para pegar o filme. Cuidado com os objetos!"},{"x":1650.0,"title":"SALA DE SOM","touch":"Use as teclas 1, 2, 3 e ligue o projetor.","keys":"E/F nas teclas 1, 2, 3 e no projetor."},{"x":2600.0,"title":"GALPÃO","touch":"Balance nas cordas e abra a grade.","keys":"Balance nas cordas e abra a grade."},{"x":3800.0,"title":"ÚLTIMA SESSÃO","touch":"Desvie dos rolos; busque o filme no alto.","keys":"Desvie dos rolos; busque o filme no alto."}]

static func lesson_at(x: float) -> Dictionary:
	var data := lessons()
	var index := 0
	for i in range(data.size()):
		if x>=float(data[i]["x"]):
			index=i
	var result: Dictionary = data[index].duplicate()
	result["number"]=index+1
	result["total"]=data.size()
	return result

# x, landing surface y, cycle seconds, phase offset.
static func falling_props() -> Array[Vector4]:
	return [Vector4(965,221,4.6,0.5),Vector4(1440,300,4.4,2),Vector4(1820,210,4.8,1.2),Vector4(2735,300,4.5,0.6),Vector4(3360,300,4.3,2.1),Vector4(3615,300,4.8,0.1),Vector4(4540,214,4.6,1.5),Vector4(5110,169,4.7,2.6)]
