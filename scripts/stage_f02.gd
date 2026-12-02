extends RefCounted
# CA-F02-PLAYABLE-001: independent stage geometry; no boss.
const WORLD_WIDTH := 5400.0
const FLOOR_Y := 300.0
const RESPAWN := Vector2(120,300)
const STORY_EVENT := Vector2(2560,300)
const CHECKPOINT_LAYOUT_VERSION := 1
const REELS := [Vector2(1480,265),Vector2(4910,265)]

static func metadata() -> Dictionary:
	return {"id":"f02_o_show_deve_continuar","world_id":"world_01","world_title":"CIDADE DE PAPELÃO E ESTÚDIOS","stage_number":2,"stage_title":"O SHOW DEVE CONTINUAR","environment":"CA-F02-PLAYABLE-001","boss_required":false,"checkpoint_girl_id":"CA-CP-GIRL-BASE-001","checkpoint_variant":"red"}

static func sections() -> Array[Dictionary]:
	return [{"x":0.0,"title":"ATO I","subtitle":"O ANTIGO ESTÚDIO"},{"x":750.0,"title":"ATO II","subtitle":"CINEMA MUDO"},{"x":1650.0,"title":"ATO III","subtitle":"SALA DE SOM"},{"x":2600.0,"title":"ATO IV","subtitle":"GALPÃO DE CENÁRIOS"},{"x":3800.0,"title":"ATO V","subtitle":"A ÚLTIMA SESSÃO"}]

static func ground() -> Array[Rect2]:
	return [Rect2(0,300,5400,60)]

static func platforms() -> Array[Rect2]:
	return [Rect2(870,221,215,18),Rect2(1210,178,180,18),Rect2(1700,210,155,18),Rect2(2220,195,190,18),Rect2(2810,215,190,18),Rect2(3130,180,200,18),Rect2(3500,230,175,18),Rect2(4140,185,185,18),Rect2(4530,214,225,18)]

static func platform_kind(surface: Rect2) -> String:
	return "scaffold"

static func impulse_pads() -> Array[Dictionary]:
	return [{"rect":Rect2(1100,258,70,16),"kind":"awning_red","speed":490.0},{"rect":Rect2(3960,264,108,12),"kind":"seesaw","speed":510.0}]

static func bonus_routes() -> Array[Dictionary]:
	return []

static func comic_cues() -> Array[Dictionary]:
	return [{"x":760.0,"text":"LUZ, CÂMERA... ATRAPALHAÇÃO!"},{"x":3890.0,"text":"CHUVA DE MENTIRINHA!"}]

static func crates() -> Array[Rect2]:
	return [Rect2(810,266,34,34),Rect2(1530,266,34,34),Rect2(2720,266,34,34),Rect2(4450,266,34,34)]

static func low_beams() -> Array[Rect2]:
	return []

static func ladders() -> Array[Rect2]:
	return [Rect2(930,221,22,79),Rect2(1290,178,22,122),Rect2(1770,210,22,90),Rect2(2300,195,22,105),Rect2(2890,215,22,85),Rect2(3220,180,22,120),Rect2(3580,230,22,70),Rect2(4210,185,22,115),Rect2(4610,214,22,86)]

static func ropes() -> Array[Vector3]:
	return [Vector3(3070,90,146)]

static func pressure_plates() -> Array[Rect2]:
	return []

static func puzzle_gates() -> Array[Rect2]:
	return []

static func medals() -> Array[Vector2]:
	return [Vector2(990,189),Vector2(1350,147),Vector2(1800,178),Vector2(2350,164),Vector2(3270,150),Vector2(4270,153)]

static func golden_hearts() -> Array[Vector2]:
	return [Vector2(190,270),Vector2(310,270),Vector2(460,270),Vector2(590,270),Vector2(690,270),Vector2(805,270),Vector2(920,270),Vector2(1080,270),Vector2(1200,270),Vector2(1320,270),Vector2(1460,270),Vector2(1570,270),Vector2(1700,270),Vector2(1780,270),Vector2(1900,270),Vector2(2020,270),Vector2(2130,270),Vector2(2270,270),Vector2(2380,270),Vector2(2490,270),Vector2(2590,270),Vector2(2700,270),Vector2(2810,270),Vector2(2930,270),Vector2(3040,270),Vector2(3160,270),Vector2(3260,270),Vector2(3370,270),Vector2(3490,270),Vector2(3610,270),Vector2(3700,270),Vector2(3830,270),Vector2(3960,270),Vector2(4070,270),Vector2(4190,270),Vector2(4310,270),Vector2(4430,270),Vector2(4550,270),Vector2(4670,270),Vector2(4790,270),Vector2(4920,270),Vector2(5170,270)]

static func checkpoint() -> Vector2:
	return Vector2(2480,300)

static func checkpoints() -> Array[Vector2]:
	return [checkpoint()]

static func exit_door() -> Rect2:
	return Rect2(5280,200,65,100)

static func enemy_patrols() -> Array[Vector3]:
	return []

static func enemy_types() -> Array[String]:
	return []

static func moving_obstacles() -> Array[Vector3]:
	return [Vector3(2630,2695,300),Vector3(3850,3910,300)]

static func combat_pickups() -> Array[Vector3]:
	return [Vector3(580,270,1),Vector3(1650,270,2),Vector3(2450,270,4),Vector3(3700,270,5)]

static func nano_pickups() -> Array[Vector2]:
	return [Vector2(2650,270),Vector2(4400,270)]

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
	return [{"min_x":1900.0,"max_x":2170.0,"y":235.0,"width":76.0,"speed":48.0},{"min_x":4350.0,"max_x":4500.0,"y":235.0,"width":76.0,"speed":55.0}]

# Lever indices 0/1 retain original gate/platform contracts. 2/3/4 are piano keys.
static func levers() -> Array[Vector3]:
	return [Vector3(3500,300,1),Vector3(2400,300,2),Vector3(1900,300,3),Vector3(2010,300,4),Vector3(2120,300,5)]

static func lever_gate() -> Rect2:
	return Rect2(3740,65,18,235)

static func fragile_walls() -> Array[Rect2]:
	return [Rect2(1020,177,22,44),Rect2(4260,141,22,44)]

static func secret_rewards() -> Array[Vector2]:
	return [Vector2(1060,190),Vector2(4300,153)]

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
	return 0 if int(data.get("tutorial_checkpoint_index",-1))>=0 else -1

static func lessons() -> Array[Dictionary]:
	return [{"x":0.0,"title":"ESTÚDIO","touch":"Visite os antigos palcos.","keys":"Visite os antigos palcos."},{"x":750.0,"title":"CINEMA MUDO","touch":"Encontre a primeira lata de filme.","keys":"Encontre a primeira lata de filme."},{"x":1650.0,"title":"SALA DE SOM","touch":"Use as teclas 1, 2, 3 em ordem; ligue o projetor.","keys":"E/F nas teclas 1, 2, 3; depois no projetor."},{"x":2600.0,"title":"GALPÃO","touch":"Abra a grade; explore as passarelas.","keys":"E/F na alavanca; explore as passarelas."},{"x":3800.0,"title":"ÚLTIMA SESSÃO","touch":"Pegue a segunda lata e encontre a saída.","keys":"Pegue a segunda lata e encontre a saída."}]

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
