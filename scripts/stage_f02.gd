extends RefCounted
# CA-F02-AAA-001: platform adventure, independent stage geometry; no boss.
const WORLD_WIDTH := 5400.0
const FLOOR_Y := 300.0
const RESPAWN := Vector2(120,300)
const STORY_EVENT := Vector2(2545,300)
const MAIN_CHECKPOINT := Vector2(2510,300)
const CHECKPOINT_LAYOUT_VERSION := 2
const REELS := [Vector2(1290,78),Vector2(5000,8)]

static func metadata() -> Dictionary:
	return {"id":"f02_o_show_deve_continuar","world_id":"world_01","world_title":"CIDADE DE PAPELÃO E ESTÚDIOS","stage_number":2,"stage_title":"O SHOW DEVE CONTINUAR","environment":"CA-F02-MASTER-ART-001","boss_required":false,"checkpoint_girl_id":"CA-CP-GIRL-BASE-001","checkpoint_variant":"red"}

static func sections() -> Array[Dictionary]:
	return [{"x":0.0,"title":"ATO I","subtitle":"O ANTIGO ESTÚDIO"},{"x":750.0,"title":"ATO II","subtitle":"CINEMA MUDO"},{"x":1650.0,"title":"ATO III","subtitle":"SALA DE SOM"},{"x":2600.0,"title":"ATO IV","subtitle":"GALPÃO DE CENÁRIOS"},{"x":3800.0,"title":"ATO V","subtitle":"A ÚLTIMA SESSÃO"}]

static func ground() -> Array[Rect2]:
	return [Rect2(0,300,480,60),Rect2(810,300,450,60),Rect2(1260,540,370,60),Rect2(1630,300,1200,60),Rect2(2830,600,460,60),Rect2(3290,300,530,60),Rect2(4260,300,1140,60)]

static func platforms() -> Array[Rect2]:
	return [Rect2(240,245,120,18),Rect2(480,160,160,18),Rect2(820,230,120,18),Rect2(1000,250,130,18),Rect2(1180,230,190,18),Rect2(1610,230,210,18),Rect2(1760,176,112,18),Rect2(1880,245,120,18),Rect2(1940,210,110,18),Rect2(2020,176,155,18),Rect2(2250,232,145,18),Rect2(2820,170,150,18),Rect2(3290,195,160,18),Rect2(3450,245,120,18),Rect2(3750,235,160,18),Rect2(4260,235,140,18),Rect2(4450,245,140,18),Rect2(4840,160,290,18),Rect2(4960,230,130,18),Rect2(710,160,150,18),Rect2(4590,238,170,18),Rect2(2490,245,120,18),Rect2(1760,62,170,18),Rect2(1835,-56,200,18),Rect2(2020,62,155,18),Rect2(2055,-28,140,18),Rect2(2960,475,100,18),Rect2(3090,475,80,18),Rect2(480,-15,160,18),Rect2(710,-15,150,18),Rect2(1180,110,190,18),Rect2(1380,400,140,18),Rect2(4960,40,260,18)]

static func platform_kind(surface: Rect2) -> String:
	return "scaffold"

static func impulse_pads() -> Array[Dictionary]:
	return [{"rect":Rect2(1110,264,60,16),"kind":"awning_red","speed":490.0},{"rect":Rect2(3685,264,60,16),"kind":"seesaw","speed":530.0},{"rect":Rect2(4600,264,68,16),"kind":"awning_yellow","speed":490.0}]

static func bonus_routes() -> Array[Dictionary]:
	return [{"pad":0,"platform":4,"label":"FILME","hint":"Use o toldo para subir; a escada leva ao filme!"},{"pad":1,"platform":14,"label":"TRAVESSIA","hint":"Use a gangorra ou suba a escada!"}]

static func comic_cues() -> Array[Dictionary]:
	return [{"x":960.0,"text":"CUIDADO COM O COFRE!"},{"x":1720.0,"text":"QUE COMÉDIA MUSICAL!"},{"x":2670.0,"text":"ISSO É CENOGRAFIA... NÃO É?"},{"x":4350.0,"text":"CHUVA DE MENTIRINHA!"}]

static func crates() -> Array[Rect2]:
	return [Rect2(195,266,34,34),Rect2(2010,266,34,34),Rect2(4880,266,34,34),Rect2(1370,506,34,34)]

static func low_beams() -> Array[Rect2]:
	return []

static func ladders() -> Array[Rect2]:
	return [Rect2(300,245,22,55),Rect2(825,160,22,140),Rect2(885,230,22,70),Rect2(1060,250,22,50),Rect2(1210,230,22,70),Rect2(1670,230,22,70),Rect2(1780,176,22,54),Rect2(1910,245,22,55),Rect2(1965,210,22,35),Rect2(2025,176,22,34),Rect2(2310,232,22,68),Rect2(3325,195,22,105),Rect2(3490,245,22,55),Rect2(3775,235,22,65),Rect2(4310,235,22,65),Rect2(4500,245,22,55),Rect2(5020,230,22,70),Rect2(5050,160,22,70),Rect2(2510,245,22,55),Rect2(1800,62,22,114),Rect2(1860,-56,22,118),Rect2(2080,-28,22,90),Rect2(2100,62,22,114),Rect2(2980,475,22,125),Rect2(3120,475,22,125),Rect2(550,-15,22,175),Rect2(825,-15,22,175),Rect2(1240,110,22,120),Rect2(1410,400,22,140),Rect2(5050,40,22,120)]

static func ropes() -> Array[Vector3]:
	return [Vector3(3080,90,146),Vector3(4050,90,146)]

static func pressure_plates() -> Array[Rect2]:
	return [Rect2(1440,534,36,6)]

static func puzzle_gates() -> Array[Rect2]:
	return [Rect2(1480,432,18,108)]

static func medals() -> Array[Vector2]:
	return [Vector2(305,183),Vector2(780,-77),Vector2(1090,188),Vector2(1330,168),Vector2(2000,-118),Vector2(3130,413),Vector2(3380,133),Vector2(3860,173),Vector2(4670,282),Vector2(5100,98),Vector2(1535,478)]

const PLATE_MEDAL_INDEX := 10

static func medal_available(index: int, plate_open: bool) -> bool:
	return index!=PLATE_MEDAL_INDEX or plate_open

static func golden_hearts() -> Array[Vector2]:
	return [Vector2(165,238),Vector2(210,238),Vector2(255,183),Vector2(300,183),Vector2(345,183),Vector2(410,238),Vector2(440,238),Vector2(440,209),Vector2(440,153),Vector2(505,98),Vector2(550,98),Vector2(600,98),Vector2(635,89),Vector2(675,74),Vector2(715,89),Vector2(760,98),Vector2(815,98),Vector2(850,195),Vector2(875,270),Vector2(905,270),Vector2(950,270),Vector2(1005,188),Vector2(1040,188),Vector2(1080,188),Vector2(1145,192),Vector2(1180,165),Vector2(1405,198),Vector2(1470,186),Vector2(1535,186),Vector2(1605,198),Vector2(1660,168),Vector2(1710,168),Vector2(1780,114),Vector2(1835,114),Vector2(1885,183),Vector2(1925,183),Vector2(1980,148),Vector2(2045,114),Vector2(2105,114),Vector2(2160,114),Vector2(2255,170),Vector2(2300,170),Vector2(2350,170),Vector2(2425,238),Vector2(2470,238),Vector2(2515,183),Vector2(2575,183),Vector2(2610,270),Vector2(2700,238),Vector2(2775,238),Vector2(2775,220),Vector2(2775,168),Vector2(2850,108),Vector2(2920,108),Vector2(3005,164),Vector2(3060,151),Vector2(3115,146),Vector2(3170,151),Vector2(3235,164),Vector2(3315,133),Vector2(3380,133),Vector2(3440,133),Vector2(3490,183),Vector2(3540,183),Vector2(3595,238),Vector2(3650,238),Vector2(3735,207),Vector2(3790,173),Vector2(3850,173),Vector2(3910,173),Vector2(3975,203),Vector2(4050,187),Vector2(4125,203),Vector2(4190,203),Vector2(4255,203),Vector2(4320,173),Vector2(4450,270),Vector2(4480,183),Vector2(4545,183),Vector2(4605,176),Vector2(4655,277),Vector2(4690,277),Vector2(4725,277),Vector2(4800,238),Vector2(4800,212),Vector2(4800,159),Vector2(5145,238),Vector2(5235,238),Vector2(1810,0),Vector2(1865,0),Vector2(1875,-118),Vector2(1920,-118),Vector2(1970,-118),Vector2(2025,-100),Vector2(2070,-78),Vector2(2135,-90),Vector2(2085,30),Vector2(2870,385),Vector2(2870,465),Vector2(2870,538),Vector2(2985,413),Vector2(3035,413),Vector2(3110,413),Vector2(3150,413),Vector2(3195,538),Vector2(3250,538),Vector2(3250,470),Vector2(3250,365),Vector2(510,-77),Vector2(550,-77),Vector2(600,-77),Vector2(635,-87),Vector2(675,-105),Vector2(715,-87),Vector2(755,-77),Vector2(800,-77),Vector2(835,-77),Vector2(1248,168),Vector2(1251,151),Vector2(1251,48),Vector2(1215,48),Vector2(1330,48),Vector2(1300,355),Vector2(1300,440),Vector2(1300,478),Vector2(1365,478),Vector2(1430,478),Vector2(1421,338),Vector2(1460,338),Vector2(1500,338),Vector2(1515,478),Vector2(1580,478),Vector2(1585,410),Vector2(1585,330),Vector2(4890,98),Vector2(4950,98),Vector2(5050,98),Vector2(5061,78),Vector2(4990,-22),Vector2(5050,-22),Vector2(5110,-22),Vector2(5170,-22),Vector2(5200,-22)]

static func checkpoint() -> Vector2:
	return MAIN_CHECKPOINT

static func checkpoints() -> Array[Vector2]:
	return [MAIN_CHECKPOINT]

static func exit_door() -> Rect2:
	return Rect2(5280,200,65,100)

static func enemy_patrols() -> Array[Vector3]:
	return [Vector3(245,280,300),Vector3(5105,5180,40),Vector3(1015,1040,250),Vector3(1170,1230,300),Vector3(1875,1950,-56),Vector3(2080,2160,-28),Vector3(2340,2390,300),Vector3(2630,2700,300),Vector3(3330,3410,195),Vector3(2940,2980,600),Vector3(4470,4500,245),Vector3(5180,5240,300)]

static func enemy_types() -> Array[String]:
	return ["capanga_leve","capanga_leve","capanga_leve","capanga","capanga_leve","capanga_leve","capanga_leve","capanga_leve","capanga","capanga_leve","capanga_leve","capanga"]

static func moving_obstacles() -> Array[Vector3]:
	return [Vector3(1005,1140,300),Vector3(1870,1935,300),Vector3(2190,2240,300),Vector3(3105,3170,600),Vector3(3490,3550,300),Vector3(4280,4330,300),Vector3(5125,5160,300),Vector3(1310,1340,540)]

static func combat_pickups() -> Array[Vector3]:
	return [Vector3(130,238,1),Vector3(1650,168,2),Vector3(2445,238,4),Vector3(3550,270,3),Vector3(4435,238,4)]

static func nano_pickups() -> Array[Vector2]:
	return [Vector2(2150,238),Vector2(4460,270)]

static func nano_tunnels() -> Array[Rect2]:
	return [Rect2(4625,238,112,22)]

static func ledge_grab_points() -> Array[Vector3]:
	var points: Array[Vector3] = []
	for platform in platforms()+ground():
		if platform.position.x>12.0:
			points.append(Vector3(platform.position.x,platform.position.y,1))
		if platform.end.x<WORLD_WIDTH-12.0:
			points.append(Vector3(platform.end.x,platform.position.y,-1))
	return points

static func moving_platforms() -> Array[Dictionary]:
	return [{"axis":"y","min_x":400,"max_x":400,"y":300,"min_y":160,"max_y":300,"width":80,"speed":65,"dwell":1.15,"offset":0,"label":"ELEVADOR"},{"axis":"x","min_x":1370,"max_x":1530,"y":230,"width":80,"speed":75,"dwell":1.1,"offset":0,"label":"CARRO DE CÂMERA"},{"axis":"y","min_x":2740,"max_x":2740,"y":300,"min_y":170,"max_y":300,"width":80,"speed":68,"dwell":1.1,"offset":0,"label":"ELEVADOR"},{"axis":"x","min_x":2970,"max_x":3210,"y":195,"width":80,"speed":88,"dwell":1.15,"offset":0,"label":"TRAVESSIA"},{"axis":"x","min_x":3910,"max_x":4180,"y":235,"width":80,"speed":93,"dwell":1.2,"offset":0,"label":"PONTE MÓVEL"},{"axis":"y","min_x":4760,"max_x":4760,"y":300,"min_y":160,"max_y":300,"width":80,"speed":70,"dwell":1.15,"offset":0,"label":"ELEVADOR"},{"axis":"y","min_x":2830,"max_x":2830,"y":600,"min_y":300,"max_y":600,"width":80,"speed":92,"dwell":1.2,"offset":0,"label":"SUBSOLO"},{"axis":"y","min_x":3210,"max_x":3210,"y":600,"min_y":300,"max_y":600,"width":80,"speed":92,"dwell":1.2,"offset":0,"label":"RETORNO"},{"axis":"y","min_x":1260,"max_x":1260,"y":540,"min_y":230,"max_y":540,"width":80,"speed":95,"dwell":1.3,"offset":0,"label":"DEPÓSITO"},{"axis":"y","min_x":1550,"max_x":1550,"y":540,"min_y":300,"max_y":540,"width":80,"speed":90,"dwell":1.25,"offset":0,"label":"SAÍDA DO DEPÓSITO"}]

static func levers() -> Array[Vector3]:
	return [Vector3(3075,600,1),Vector3(2460,300,2),Vector3(1900,-56,3),Vector3(2130,-28,4),Vector3(2310,232,5)]

static func lever_gate() -> Rect2:
	return Rect2(3700,65,18,235)

static func fragile_walls() -> Array[Rect2]:
	return [Rect2(1045,206,22,44),Rect2(4515,201,22,44),Rect2(590,-59,22,44)]

static func secret_rewards() -> Array[Vector2]:
	return [Vector2(1090,188),Vector2(4560,183),Vector2(625,-77)]

static func story_dialogue(scene_id: String) -> Array[Dictionary]:
	match scene_id:
		"intro":
			return [{"speaker":"NARRADOR","line1":"Os velhos estúdios serão fechados.","line2":"Mas ainda há muitas histórias para contar.","shot":"wide"},{"speaker":"EMPREGADO","line1":"Queria visitar os palcos mais uma vez.","line2":"Oh! E agora, quem poderá me defender?","shot":"woman"},{"speaker":"CHAPOLIN","line1":"Eu! O Chapolin Colorado!","line2":"A sessão ainda não terminou!","shot":"entrance"},{"speaker":"EMPREGADO","line1":"Encontre as duas latas de filme.","line2":"E ligue o velho projetor para a despedida.","shot":"two"}]
		"checkpoint":
			return [{"speaker":"EMPREGADO","line1":"Aqui gravávamos as grandes comédias.","line2":"Ainda falta visitar o galpão e o último palco.","shot":"two"},{"speaker":"CHAPOLIN","line1":"Vou descer ao subsolo e abrir a passagem!","line2":"Não se afobe!","shot":"two"}]
		"rescue":
			return [{"speaker":"EMPREGADO","line1":"Obrigado por me trazer de volta.","line2":"Nunca esquecerei estes velhos estúdios.","shot":"two"},{"speaker":"CHAPOLIN","line1":"O show deve continuar!","line2":"Não contavam com a minha astúcia!","shot":"celebrate"},{"speaker":"NARRADOR","line1":"Fim da sessão. Uma nova aventura nos espera.","line2":"A seguir: O ventríloquo.","shot":"teaser"}]
	return []

static func rescue_npc() -> Vector2:
	return Vector2(5190,300)

static func checkpoint_index_from_save(data: Dictionary) -> int:
	var previous: int = int(data.get("tutorial_checkpoint_index",-1))
	var layout: int = int(data.get("checkpoint_layout_version",1))
	# Old F02 index 0 was before the retained point; indices 1–3 reached it.
	if layout < CHECKPOINT_LAYOUT_VERSION:
		return 0 if previous>=1 else -1
	return 0 if previous>=0 else -1

static func lessons() -> Array[Dictionary]:
	return [{"x":0.0,"title":"ESTÚDIO","touch":"Elevador, passarela e salto.","keys":"Elevador, passarela e salto."},{"x":750.0,"title":"CINEMA MUDO","touch":"Suba ao mezanino. Filme, carro ou depósito.","keys":"Suba ao mezanino. Filme, carro ou depósito."},{"x":1650.0,"title":"SALA DE SOM","touch":"Suba à cabine de luz e acenda os refletores.","keys":"Suba à cabine de luz e acenda os refletores."},{"x":2600.0,"title":"GALPÃO","touch":"Desça ao subsolo para liberar a saída.","keys":"Desça ao subsolo para liberar a saída."},{"x":3800.0,"title":"ÚLTIMA SESSÃO","touch":"Ponte móvel, passagem secreta e cabine final.","keys":"Ponte móvel, passagem secreta e cabine final."}]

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
	return [Vector4(1110,250,5.6,0.5),Vector4(1210,110,5.8,1.5),Vector4(2375,232,5.7,2.1),Vector4(2905,170,5.6,0.8),Vector4(3540,245,5.3,1.2),Vector4(4380,235,5.4,2.4),Vector4(4900,160,5.7,1.1),Vector4(775,-15,5.8,1.9),Vector4(1990,-56,5.8,2),Vector4(3145,475,5.4,0.4)]

static func route_gates() -> Array[Dictionary]:
	return [{"x":1350.0,"floor":230.0,"top":55.0,"id":"film","label":"FILME 1"},{"x":2580.0,"floor":300.0,"top":45.0,"id":"projector","label":"PROJETOR"}]

# Two light actors enter from a scenic hatch, then use approved patrol/attack AI.
static func drop_enemy_indices() -> Array[int]:
	return [2,7]
