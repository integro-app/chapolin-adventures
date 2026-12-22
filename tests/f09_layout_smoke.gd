extends SceneTree

const Stage=preload("res://scripts/stage_f09.gd")
const Art=preload("res://scripts/f09_goteiras.gd")
const Selector=preload("res://scripts/stage_selector.gd")
var failures: Array[String]=[]

func demand(condition: bool,explain: String) -> void:
	if not condition:
		failures.append(explain)

func support_at(point: Vector2,surfaces: Array[Rect2],epsilon := 2.0) -> bool:
	for surface in surfaces:
		if point.x>=surface.position.x-epsilon and point.x<=surface.end.x+epsilon and absf(point.y-surface.position.y)<=epsilon:
			return true
	return false

func _initialize() -> void:
	var art:=Art.new()
	art.prepare()
	demand(art.prepared,"texturas da F09 ausentes")
	for prop in Stage.SUPPORTS:
		var tex: Texture2D=art.textures.get(String(prop.asset))
		if tex==null:
			continue
		var img:=tex.get_image()
		var local: Vector2=prop.top.position-prop.art.position
		for x in range(int(local.x),int(local.x+prop.top.size.x)):
			demand(img.get_pixel(x,int(local.y)).a>0.98,"apoio não coincide com pixel opaco: %s" % prop.asset)
	var ground := Stage.ground()
	var physical := ground+Stage.platforms()
	var meta := Stage.metadata()
	var door := Stage.exit_door()
	demand(meta.stage_number==9 and meta.test_only,"fase 9 deve entrar isolada pelo seletor")
	var selector:=Selector.new()
	selector.choose_world(1)
	demand(selector.handle(selector.stage_rect(0).get_center())==9 and Selector.kind(8)=="play" and Selector.kind(10)=="planned","seletor deve conectar mundos, não mover a F08 ou expor fase planejada")
	demand(Stage.checkpoints()==[Stage.checkpoint()],"deve existir apenas um checkpoint")
	demand(support_at(Stage.RESPAWN,physical) and support_at(Stage.checkpoint(),ground),"início/checkpoint precisam de piso seguro")
	demand(support_at(Vector2(door.get_center().x,door.end.y),physical),"saída precisa de piso")
	demand(Stage.RESPAWN.x<Stage.checkpoint().x and Stage.checkpoint().x<door.position.x and door.end.x<Stage.WORLD_WIDTH,"ordem espacial da fase")
	for ladder in Stage.ladders():
		var center := ladder.get_center().x
		demand(support_at(Vector2(center,ladder.position.y),physical,14.0),"escada sem topo: %s" % ladder)
		demand(support_at(Vector2(center,ladder.end.y),physical,14.0),"escada sem aproximação: %s" % ladder)
	for p in Stage.levers():
		demand(support_at(Vector2(p.x,p.y),physical),"objetivo sem apoio: %s" % p)
	for block in Stage.crates():
		demand(support_at(Vector2(block.get_center().x,block.end.y),ground),"caixa móvel fora do piso: %s" % block)
	for plate in Stage.pressure_plates():
		demand(support_at(Vector2(plate.get_center().x,plate.end.y),ground),"placa sem piso: %s" % plate)
	demand(not Stage.ropes().is_empty() and not Stage.moving_platforms().is_empty(),"um percurso de telhado precisa da corda e do estrado de serviço")
	for r in Stage.ropes():
		demand(r.x>0 and r.x<Stage.WORLD_WIDTH and r.z>100,"corda fora de alcance: %s" % r)
		demand(not support_at(Vector2(r.x,150),physical),"corda não liga um vão real")
	var hatch := Stage.NANO_HATCH
	var nano_pickup := Stage.nano_pickups()[0]
	demand(nano_pickup.x<hatch.position.x and hatch.end.x<Stage.SIDE_WALL.position.x and Stage.SIDE_WALL.end.x<Stage.secret_rewards()[0].x,"ordem da rota Nanicolina e da veneziana")
	demand(support_at(Vector2(hatch.get_center().x,120),physical) and 120-hatch.end.y>=35 and 120-hatch.end.y<80,"porão nano precisa ter altura útil reduzida e piso real")
	for hazard in Stage.DRIPS:
		demand(support_at(Vector2(hazard.x,hazard.floor),ground) and float(hazard.floor)>float(hazard.source),"goteira não termina em piso válido")
		demand(absf(float(hazard.x)-Stage.checkpoint().x)>170,"checkpoint não está separado do perigo")
	for scene_id in ["intro","rescue"]:
		demand(Stage.story_dialogue(scene_id).size()>=2,"falta a cena %s" % scene_id)
	var unique: Dictionary={}
	for medal in Stage.medals():
		demand(not unique.has(medal) and medal.x>0.0 and medal.x<Stage.WORLD_WIDTH,"CH duplicado ou fora do mapa: %s" % medal)
		unique[medal]=true
	demand(unique.size()>=20,"trilhas de CH insuficientes")
	demand(Stage.enemy_patrols().size()==Stage.enemy_types().size(),"escalações de inimigos e patrulhas divergiram")
	for problem in failures:
		print("F09LAYOUT: ",problem)
	print("CA-F09-LAYOUT: ","OK" if failures.is_empty() else "FALHA"," • %d pisos e apoios • %d escadas • %d CH" % [physical.size(),Stage.ladders().size(),unique.size()])
	quit(0 if failures.is_empty() else 1)
