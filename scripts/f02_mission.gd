extends RefCounted
const Stage = preload("res://scripts/stage_f02.gd")
# Mission state is derived from existing save flags. No parallel progress state.
const TOTAL := 7

static func lights_ready(levers: Array[bool]) -> bool:
	return levers.size()==5 and levers[2] and levers[3] and levers[4]

static func exit_ready(films: Array[bool],levers: Array[bool]) -> bool:
	return films.size()==2 and films.count(true)==2 and levers.size()==5 and levers.count(true)==5

static func completed(films: Array[bool],levers: Array[bool]) -> int:
	return films.count(true)+levers.count(true)

static func next_label(films: Array[bool],levers: Array[bool],finished: bool=false) -> String:
	if finished:
		return "SESSÃO CONCLUÍDA"
	if not films[0]:
		return "PEGUE O FILME 1"
	if not levers[1] or not lights_ready(levers):
		var lights: int=int(levers[2])+int(levers[3])+int(levers[4])
		return "LUZES %d/3" % lights if lights<3 else "LIGUE O PROJETOR"
	if not levers[0]:
		return "ABRA O ACESSO"
	if not films[1]:
		return "PEGUE O FILME 2"
	return "VÁ À SAÍDA"

static func target(films: Array[bool],levers: Array[bool],hero: Vector2) -> Vector2:
	var points: Array[Vector3]=Stage.levers()
	if not films[0]:
		return Stage.REELS[0]+Vector2(0,32)
	if not levers[1] or not lights_ready(levers):
		var best: float=INF
		var result:=Vector2(points[1].x,points[1].y)
		# Pick the nearest unfinished reflector with height taken into account.
		for i in range(2,5):
			if levers[i]:
				continue
			var p:=Vector2(points[i].x,points[i].y)
			var distance: float=absf(hero.x-p.x)+absf(hero.y-p.y)*1.15
			if distance<best:
				best=distance
				result=p
		return result
	if not levers[0]:
		return Vector2(points[0].x,points[0].y)
	if not films[1]:
		return Stage.REELS[1]+Vector2(0,32)
	return Vector2(Stage.exit_door().get_center().x,Stage.exit_door().end.y)

static func route_hint(films: Array[bool],levers: Array[bool],hero: Vector2) -> String:
	if not films[0]:
		if hero.x<480.0:
			return "Use o elevador para alcançar a passarela."
		if hero.x<810.0:
			return "Salte entre as passarelas."
		if hero.x>=1260.0 and hero.x<1350.0 and hero.y>330.0:
			return "Suba pela escada de retorno até o filme."
		return "Suba ao mezanino; quebre o barril do filme."
	if not levers[1] or not lights_ready(levers):
		var lights: int=int(levers[2])+int(levers[3])+int(levers[4])
		if lights<3:
			if hero.x<1630.0:
				return "Atravesse no carro de câmera."
			if hero.x>2220.0 and not levers[4]:
				return "O refletor do palco fica na passarela."
			return "Cabine superior: toque nos refletores apagados."
		return "Volte ao projetor no palco e use ATAQUE."
	if not levers[0]:
		if hero.x<2830.0:
			return "Siga ao galpão; desça ao subsolo."
		return "Alavanca do acesso no piso inferior."
	if hero.y>385.0 and hero.x>=2830.0 and hero.x<=3290.0:
		return "Suba pelo elevador de retorno."
	if not films[1]:
		if hero.x<4260.0:
			return "Cruze a ponte móvel ou use a corda."
		return "Cabine final: suba as escadas e quebre o barril."
	return "Siga até a saída do estúdio."

static func draw_panel(canvas: CanvasItem,films: Array[bool],levers: Array[bool],hero: Vector2) -> void:
	var font:=ThemeDB.fallback_font
	var label: String=next_label(films,levers)
	var count: int=completed(films,levers)
	canvas.draw_rect(Rect2(294,5,116,33),Color("#242733"))
	canvas.draw_rect(Rect2(294,5,116,1),Color("#ba9360"))
	canvas.draw_string(font,Vector2(299,16),"FILMES %d/2" % films.count(true),HORIZONTAL_ALIGNMENT_LEFT,-1,9,Color("#f0d5a7"))
	canvas.draw_string(font,Vector2(367,16),"%d/%d" % [count,TOTAL],HORIZONTAL_ALIGNMENT_RIGHT,37,9,Color("#b7d8b9"))
	canvas.draw_string(font,Vector2(299,28),label,HORIZONTAL_ALIGNMENT_LEFT,107,9,Color("#f0eee0"))
	for i in range(TOTAL):
		canvas.draw_rect(Rect2(299+float(i)*15,32,12,3),Color("#c9b271") if i<count else Color("#4c4858"))

static func draw_target(canvas: CanvasItem,point: Vector2,clock: float) -> void:
	# One restrained marker, only near the actual required target, not secrets.
	var p:=point+Vector2(0,-111.0+sin(clock*4.0)*3.0)
	canvas.draw_colored_polygon(PackedVector2Array([p+Vector2(-6,-6),p+Vector2(6,-6),p+Vector2(0,3)]),Color("#f1d38e"))
	canvas.draw_line(p+Vector2(-5,-6),p+Vector2(5,-6),Color("#fff0cf"),1.0)
