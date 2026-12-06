extends RefCounted
# CA-F02-STUNTS-001: optional set interactions, all gameplay coordinates in world units.
# Stable indices: [x, feet_y, hazard_kind, hazard_index, special_medal_index].
const PROPS := [[970,300,"fall",0,2],[3380,300,"roll",4,6]]
static func bounds(index: int) -> Rect2:
	var p: Array=PROPS[index]
	return Rect2(float(p[0])-16.0,float(p[1])-46.0,32.0,34.0)
static func active(flags: Array[bool],index: int) -> bool:
	return index>=0 and index<flags.size() and flags[index]
static func hazard_enabled(flags: Array[bool],kind: String,index: int) -> bool:
	for i in range(PROPS.size()):
		if PROPS[i][2]==kind and PROPS[i][3]==index and active(flags,i):
			return false
	return true
static func medal_available(flags: Array[bool],index: int) -> bool:
	for i in range(PROPS.size()):
		if PROPS[i][4]==index:
			return active(flags,i)
	return true
static func hint(index: int) -> String:
	return "Ataque a claquete: corte a cena e revele uma medalha!" if index==0 else "Ataque o freio: pare o rolo e descubra o prêmio!"
static func caption(index: int) -> String:
	return "CORTA! MEDALHA REVELADA!" if index==0 else "FREIO ACIONADO!"
static func draw_prop(canvas: CanvasItem,index: int,done: bool,clock: float,master=null,art=null) -> void:
	# Blockout only; eventual pixel art must use the same interaction rect.
	var r: Rect2=bounds(index)
	var c: Vector2=r.get_center()
	var feet: float=float(PROPS[index][1])
	var ink:=Color("#362b30")
	var wood:=Color("#ad8554")
	var indicator_color:=Color("#82cba0") if done else Color("#edc16b")
	canvas.draw_rect(Rect2(c.x-3,r.end.y,6,feet-r.end.y),ink)
	canvas.draw_rect(Rect2(c.x-12,feet-3,24,3),wood)
	var textured: bool=false
	if master!=null and master.ready:
		master.piece(canvas,"clapper" if index==0 else "lift_control",r,Color(0.75,0.85,0.77) if done else Color.WHITE)
		textured=true
	elif art!=null and index==1:
		textured=art.piece(canvas,"cin_lever",r,Color(0.75,0.85,0.77) if done else Color.WHITE)
	if textured:
		canvas.draw_rect(Rect2(r.position.x,r.end.y-9,r.size.x,9),ink)
		canvas.draw_string(ThemeDB.fallback_font,Vector2(r.position.x,r.end.y-2),"OK" if done else ("CENA" if index==0 else "FREIO"),HORIZONTAL_ALIGNMENT_CENTER,r.size.x,8,indicator_color)
	elif index==0:
		canvas.draw_rect(r,ink)
		canvas.draw_rect(r.grow(-2),Color("#4f4651"))
		canvas.draw_rect(Rect2(r.position,Vector2(r.size.x,9)),wood)
		for i in range(4):
			var x: float=r.position.x+float(i)*8
			canvas.draw_line(Vector2(x,r.position.y+8),Vector2(x+5,r.position.y),ink,3)
		canvas.draw_string(ThemeDB.fallback_font,r.position+Vector2(5,23),"CORTA" if done else "CENA",HORIZONTAL_ALIGNMENT_LEFT,-1,8,indicator_color)
	else:
		canvas.draw_rect(r,ink)
		canvas.draw_rect(r.grow(-2),wood)
		canvas.draw_circle(c,10,ink)
		canvas.draw_line(c,c+Vector2(-8,4) if done else c+Vector2(7,-11),indicator_color,4)
		canvas.draw_string(ThemeDB.fallback_font,r.position+Vector2(5,31),"STOP" if done else "FREIO",HORIZONTAL_ALIGNMENT_LEFT,-1,8,indicator_color)
	if not done:
		var y: float=r.position.y-7.0+sin(clock*3.0)*2.0
		canvas.draw_rect(Rect2(c.x-2,y,4,4),indicator_color)
