extends RefCounted
# CA-F02-ART-MASTER-002: runtime composition, existing assets only.
# Background grade is drawn before playable geometry and actors.
const BOUNDARIES := [750.0,1650.0,2600.0,3800.0]
const TRANSITION := 120.0
const LiveArt = preload("res://scripts/f02_live_art.gd")
const PALETTES := [Color("#70563c"),Color("#675879"),Color("#45677f"),Color("#665b46"),Color("#794b50")]
const LIGHTS := [
	[325.0,72.0,245.0,0], [1035.0,35.0,250.0,1], [1265.0,-88.0,110.0,1],
	[1900.0,-245.0,-56.0,2], [2130.0,-216.0,-28.0,2], [2310.0,37.0,232.0,2],
	[2725.0,35.0,235.0,3], [3075.0,380.0,600.0,3], [3485.0,52.0,245.0,3],
	[4380.0,45.0,235.0,4], [5050.0,-152.0,40.0,4]
]
const LIGHT_TINTS := [Color("#ebbd78"),Color("#d9c1ab"),Color("#b0d5ed"),Color("#d5b58a"),Color("#f1c18b")]
static func grade(x: float) -> Color:
	var tint: Color=PALETTES[0]
	for i in range(BOUNDARIES.size()):
		var amount: float=smoothstep(float(BOUNDARIES[i])-TRANSITION,float(BOUNDARIES[i])+TRANSITION,x)
		tint=tint.lerp(PALETTES[i+1],amount)
	return tint

static func visible(rect: Rect2,camera: Vector2) -> bool:
	return rect.intersects(Rect2(camera-Vector2(180,130),Vector2(1000,620)))

static func draw_grade(canvas: CanvasItem,x: float) -> void:
	var tint: Color=grade(x)
	canvas.draw_rect(Rect2(0,0,640,360),Color(tint.r,tint.g,tint.b,0.12))

static func draw_lights(canvas: CanvasItem,camera: Vector2,clock: float,levers: Array[bool],master,art) -> void:
	for i in range(LIGHTS.size()):
		var spec: Array=LIGHTS[i]
		var x: float=float(spec[0])
		var y: float=float(spec[1])
		var end_y: float=float(spec[2])
		var tint: Color=LIGHT_TINTS[int(spec[3])]
		var r:=Rect2(x-78,y-22,156,end_y-y+22)
		if not visible(r,camera):
			continue
		var on: bool=true
		if i>=3 and i<=5:
			on=LiveArt.powered(levers,i-1)
		var fixture:=Rect2(x-15,y-20,30,22)
		var lamp_tint:=Color.WHITE if on else Color(0.58,0.55,0.57)
		if master.ready:
			master.piece(canvas,"spotlight",fixture,lamp_tint)
		elif not art.piece(canvas,"cin_spotlight",fixture,lamp_tint):
			canvas.draw_rect(Rect2(x-12,y-18,24,16),Color("#302a35"))
			canvas.draw_rect(Rect2(x-10,y-16,20,3),Color("#85766d"))
			canvas.draw_rect(Rect2(x-9,y-3,18,4),Color(tint.r,tint.g,tint.b,0.8) if on else Color("#65565c"))
		if not on:
			continue
		var strength: float=0.047+0.005*sin(clock*0.8+float(i))
		for j in range(3):
			var half: float=68.0-float(j)*16.0
			# Feather the far edge with per-vertex alpha, before the playable plane.
			var near_color:=Color(tint.r,tint.g,tint.b,strength*1.3)
			var far_color:=Color(tint.r,tint.g,tint.b,strength*0.28)
			canvas.draw_polygon(PackedVector2Array([Vector2(x-4,y),Vector2(x+4,y),Vector2(x+half,end_y-4),Vector2(x-half-16,end_y-4)]),PackedColorArray([near_color,near_color,far_color,far_color]))
		canvas.draw_rect(Rect2(x-5,y-1,10,2),Color(tint.r,tint.g,tint.b,0.7))
		LiveArt.draw_motes(canvas,Vector2(x,y),end_y,tint,clock,i)
