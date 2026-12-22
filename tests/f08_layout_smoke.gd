extends SceneTree
const Stage = preload("res://scripts/stage_f08.gd")
const Art = preload("res://scripts/f08_bairro_art.gd")
var problems: Array[String] = []

func require(ok: bool,reason: String) -> void:
	if not ok:
		problems.append(reason)

func surface_at(point: Vector2, tolerance: float, surfaces: Array[Rect2]) -> bool:
	for p in surfaces:
		if point.x>=p.position.x-tolerance and point.x<=p.end.x+tolerance and absf(point.y-p.position.y)<=tolerance:
			return true
	return false

func _initialize() -> void:
	var art := Art.new()
	art.prepare()
	require(art.prepared and art.textures.size()==24,"missing original F08 texture")
	for prop in Stage.SUPPORTS:
		var tex: Texture2D=art.textures.get(String(prop.asset))
		if tex==null:
			continue
		var img:=tex.get_image()
		var local: Vector2=prop.top.position-prop.rect.position
		var y:=int(local.y)
		for x in range(int(local.x),int(local.x+prop.top.size.x)):
			require(img.get_pixel(x,y).a>0.98,"landing top exceeds visible art: %s at %d,%d" % [prop.asset,x,y])
	var ground := Stage.ground()
	var physical := ground+Stage.platforms()
	require(Stage.metadata().stage_number==8 and Stage.metadata().test_only,"metadata does not isolate the test stage")
	require(Stage.checkpoints()==[Stage.MAIN_CHECKPOINT] and surface_at(Stage.checkpoint(),0,ground),"unique checkpoint has no floor")
	require(surface_at(Stage.RESPAWN,0,ground) and surface_at(Vector2(Stage.exit_door().get_center().x,Stage.exit_door().end.y),0,ground),"unsafe start or exit")
	require(Stage.lever_gate().end.x<Stage.levers()[2].x and Stage.levers()[1].x<Stage.lever_gate().position.x,"gate order does not match mission")
	for point in Stage.levers():
		require(surface_at(Vector2(point.x,point.y),0,physical),"unreachable mechanism at %s" % point)
	for ladder in Stage.ladders():
		var center := ladder.get_center().x
		require(surface_at(Vector2(center,ladder.position.y),14,physical),"ladder has no exit: %s" % ladder)
		require(surface_at(Vector2(center,ladder.end.y),14,physical),"ladder has no approach: %s" % ladder)
	for support in Stage.SUPPORTS:
		var rect: Rect2=support.rect
		var top: Rect2=support.top
		require(rect.encloses(top),"contact detached from %s" % support.asset)
		require(surface_at(Vector2(rect.get_center().x,rect.end.y),0,ground),"floating prop %s" % support.asset)
	require(Stage.fragile_walls().size()==Stage.secret_rewards().size() and Stage.secret_rewards().size()==2,"missing secrets")
	for i in range(Stage.secret_rewards().size()):
		var wall := Stage.fragile_walls()[i]
		var secret := Stage.secret_rewards()[i]
		require(surface_at(Vector2(secret.x,wall.end.y),0,physical) and secret.x>wall.end.x,"secret lacks a niche")
	require(Stage.enemy_patrols().size()==Stage.enemy_types().size() and Stage.enemy_patrols().size()>=3,"missing or unmatched incoming tile actors")
	for enemy in Stage.enemy_patrols():
		require(surface_at(Vector2(enemy.x,enemy.z),0,physical) and surface_at(Vector2(enemy.y,enemy.z),0,physical),"enemy patrol leaves its surface: %s" % enemy)
	for hazards in [Stage.WATER_JETS,Stage.LOOSE_SIGNS]:
		for hazard in hazards:
			require(surface_at(Vector2(hazard.x,hazard.floor),0,ground),"hazard is detached from its activity floor")
			require(absf(hazard.x-Stage.MAIN_CHECKPOINT.x)>150.0,"unsafe checkpoint approaches hazard at %s" % hazard.x)
	var unique := {}
	for medal in Stage.medals():
		require(not unique.has(medal),"duplicate CH at %s" % medal)
		unique[medal]=true
		require(medal.x>0 and medal.x<Stage.WORLD_WIDTH,"CH outside map")
	for problem in problems:
		printerr("F08LAYOUT: ",problem)
	print("CA-F08-LAYOUT: ","OK" if problems.is_empty() else "FALHA"," • %d pisos e apoios • %d escadas • %d CH • %d segredos" % [physical.size(),Stage.ladders().size(),unique.size(),Stage.secret_rewards().size()])
	quit(0 if problems.is_empty() else 1)
