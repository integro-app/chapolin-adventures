extends RefCounted
# CA-F02-ART-MASTER-004 — state-driven environmental animation.
# No new textures, nodes, gameplay clocks, physics or random numbers.
const Motion = preload("res://scripts/f02_motion.gd")
const Living = preload("res://scripts/f02_living.gd")
const Detail = preload("res://scripts/f02_details.gd")
const METERS := [Vector3(1900,-56,2),Vector3(2130,-28,3),Vector3(2190,300,4)]
const MAX_MOTES := 5

static func powered(flags: Array[bool],index: int) -> bool:
	return index>=0 and index<flags.size() and flags[index]

static func meter_level(clock: float,channel: int,on: bool) -> int:
	if not on:
		return 0
	return clampi(roundi(3.0+2.0*sin(clock*2.1+float(channel)*1.9)+sin(clock*4.3+float(channel))),1,6)

static func draw_meters(canvas: CanvasItem,camera: Vector2,clock: float,flags: Array[bool]) -> void:
	for spec in METERS:
		var r:=Rect2(spec.x-24,spec.y-49,48,20)
		if not Detail.visible(r,camera.x,camera.y):
			continue
		var on: bool=powered(flags,int(spec.z))
		canvas.draw_rect(r,Color("#302e39"))
		canvas.draw_rect(r.grow(-2),Color("#474550"))
		for channel in range(5):
			var x: float=r.position.x+5+float(channel)*7
			var level: int=meter_level(clock,channel,on)
			for segment in range(6):
				var tint:=Color("#3b4148")
				if segment<level:
					tint=Color("#87b797") if segment<4 else Color("#c7a76b")
				canvas.draw_rect(Rect2(x,r.end.y-4-float(segment)*2,4,1),tint)
		canvas.draw_rect(Rect2(r.end.x-6,r.position.y+4,2,2),Color("#d3bd88") if on else Color("#67515b"))

static func machine_travel(rect: Rect2,spec: Dictionary) -> float:
	if String(spec.get("axis","x"))=="y":
		return rect.position.y-float(spec["min_y"])
	return rect.position.x-float(spec["min_x"])

static func machine_moving(rect: Rect2,spec: Dictionary,clock: float) -> bool:
	return Motion.rect_at(spec,maxf(0.0,clock-0.04)).position.distance_to(rect.position)>0.08

static func machine_tint(moving: bool,held: bool) -> Color:
	return Color("#d97460") if held else (Color("#e2aa5c") if moving else Color("#9dd294"))

static func draw_machine_detail(canvas: CanvasItem,rect: Rect2,spec: Dictionary,clock: float,master_ready: bool,held: bool=false) -> void:
	var vertical: bool=String(spec.get("axis","x"))=="y"
	var travel: float=machine_travel(rect,spec)
	var moving: bool=not held and machine_moving(rect,spec,clock)
	if master_ready:
		if vertical:
			Living.gear(canvas,Vector2(rect.get_center().x,float(spec["min_y"])-164),6.0,travel/7.0)
		else:
			for dx in [-19.0,19.0]:
				Living.gear(canvas,Vector2(rect.get_center().x+dx,rect.position.y-40),4.0,travel/6.0)
	# Tiny indicators within the deck, never above its contact edge.
	var tint: Color=machine_tint(moving,held)
	# A recessed status lamp, two fasteners and a narrow shadow below the deck.
	# The collision edge stays unchanged, including during a safety hold.
	if rect.size.x>=26.0 and rect.size.y>=11.0:
		for x in [rect.position.x+4.0,rect.end.x-15.0]:
			canvas.draw_rect(Rect2(x,rect.position.y+7,3,3),Color("#3d3340"))
			canvas.draw_rect(Rect2(x,rect.position.y+7,2,1),Color("#ae9580"))
		canvas.draw_rect(Rect2(rect.position.x+1,rect.end.y-2,rect.size.x-2,1),Color(0.09,0.065,0.10,0.40))
		canvas.draw_rect(Rect2(rect.end.x-10,rect.position.y+6,5,5),Color("#352a35"))
		canvas.draw_rect(Rect2(rect.end.x-9,rect.position.y+7,3,3),tint)
	if moving:
		var x: float=rect.position.x+5.0+fposmod(absf(travel)*0.7,maxf(1.0,rect.size.x-18.0))
		canvas.draw_rect(Rect2(x,rect.position.y+3,5,1),Color("#e5c79c"))

static func draw_screen(canvas: CanvasItem,screen: Rect2,clock: float,on: bool,projection: bool) -> void:
	if not on:
		return
	# Frame marks and restrained film grain stay strictly inside the screen.
	var r: Rect2=screen.grow(-5)
	var tint:=Color("#77624f")
	for i in range(4):
		var x: float=r.position.x+fposmod(float(i)*61.0+clock*11.0,maxf(1.0,r.size.x-2))
		canvas.draw_rect(Rect2(roundf(x),r.position.y+1,1,r.size.y-2),Color(tint.r,tint.g,tint.b,0.07))
	if projection:
		var frame: int=posmod(floori(clock*3.0),12)
		canvas.draw_string(ThemeDB.fallback_font,r.position+Vector2(4,r.size.y-3),"%02d" % frame,HORIZONTAL_ALIGNMENT_LEFT,-1,8,Color("#8e765f"))

static func draw_motes(canvas: CanvasItem,origin: Vector2,end_y: float,tint: Color,clock: float,index: int) -> void:
	for k in range(MAX_MOTES):
		var u: float=fposmod(clock*0.033+float(k)*0.211+float(index)*0.17,1.0)
		var x: float=origin.x+sin(float(k)*2.5+clock*0.42)*u*43.0-8.0*u
		var y: float=lerpf(origin.y+6.0,end_y-8.0,u)
		canvas.draw_rect(Rect2(roundf(x),roundf(y),1,1),Color(tint.r,tint.g,tint.b,0.09+u*0.09))
