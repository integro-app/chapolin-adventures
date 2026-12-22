extends RefCounted
# CA-F03-ART-001: atlas modules extracted from original five theatre sheets.
const ROOT := "res://assets/art/f03/"
const KEYS := ["wood","stone","brick","plaster","deck","grate","ladder","lift","rail","arch","curtain","door","dress_door","vanity","wardrobe","shelves","cases","railing","moon","sconce","spot","lamp","tickets","mic","coil","pulley","crate","bench","masks","far","mid","near"]
var textures: Dictionary = {}
var ready := false

const Stage = preload("res://scripts/stage_f03.gd")
const Safe = preload("res://scripts/safe_texture.gd")
var missing: Array[String] = []

func prepare() -> void:
	if ready:
		return
	missing.clear()
	for key in KEYS:
		var path: String = ROOT+key+".png"
		var texture: Texture2D = Safe.load_texture(path)
		if texture!=null:
			textures[key]=texture
		else:
			missing.append(path)
	ready = missing.is_empty()
	print("F03 ART | ",textures.size(),"/",KEYS.size()," | ausentes ",missing)

func piece(canvas: CanvasItem,key: String,rect: Rect2,tint: Color=Color.WHITE) -> bool:
	var texture: Texture2D = textures.get(key)
	if texture==null:
		return false
	canvas.draw_texture_rect(texture,rect,false,tint)
	return true

func visible(rect: Rect2,cam: Vector2) -> bool:
	return rect.intersects(Rect2(cam-Vector2(96,90),Vector2(832,540)))

func layer(canvas: CanvasItem,key: String,cam: Vector2,y: float,height: float,speed: float,opacity: float=1.0) -> void:
	var texture: Texture2D = textures.get(key)
	if texture==null or y-cam.y>360.0 or y+height-cam.y<0.0:
		return
	# Wrap horizontally with two draw calls, never stretch along the entire map.
	var width: float = 1024.0*height/112.0
	var offset: float = fposmod(cam.x*speed,width)
	for i in range(ceili(640.0/width)+1):
		canvas.draw_texture_rect(texture,Rect2(float(i)*width-offset,y-cam.y,width,height),false,Color(1,1,1,opacity))

func background(canvas: CanvasItem,cam: Vector2) -> void:
	canvas.draw_set_transform(Vector2.ZERO,0,Vector2.ONE)
	canvas.draw_rect(Rect2(0,0,640,360),Color("#211c2c"))
	canvas.draw_rect(Rect2(0,60-cam.y,640,240),Color("#352431"))
	canvas.draw_rect(Rect2(0,360-cam.y,640,240),Color("#211e28"))
	layer(canvas,"far",cam,72,108,0.16,0.80)
	layer(canvas,"mid",cam,172,135,0.35,0.86)
	layer(canvas,"near",cam,-185,148,0.60,0.92)
	layer(canvas,"near",cam,68,100,0.48,0.74)

func tile(canvas: CanvasItem,key: String,rect: Rect2,step: Vector2,cam: Vector2,tint: Color=Color.WHITE) -> void:
	if not visible(rect,cam):
		return
	var texture: Texture2D=textures.get(key)
	if texture==null:
		canvas.draw_rect(rect,Color("#5b403a"))
		return
	var start: int=maxi(0,floori((cam.x-96.0-rect.position.x)/step.x))
	var last: int=mini(ceili(rect.size.x/step.x),ceili((cam.x+736.0-rect.position.x)/step.x))
	for row in range(ceili(rect.size.y/step.y)):
		for i in range(start,last):
			var p := rect.position+Vector2(float(i)*step.x,float(row)*step.y)
			var size := Vector2(minf(step.x,rect.end.x-p.x),minf(step.y,rect.end.y-p.y))
			var source := Rect2(Vector2.ZERO,Vector2(texture.get_size())*size/step)
			canvas.draw_texture_rect_region(texture,Rect2(p,size),source,tint)

func prop(canvas: CanvasItem,key: String,rect: Rect2,cam: Vector2,tint: Color=Color.WHITE) -> void:
	if visible(rect,cam):
		piece(canvas,key,rect,tint)

func architecture(canvas: CanvasItem,cam: Vector2) -> void:
	tile(canvas,"brick",Rect2(0,360,4800,180),Vector2(96,70),cam,Color(0.59,0.51,0.55))
	tile(canvas,"plaster",Rect2(0,-205,4800,265),Vector2(96,70),cam,Color(0.40,0.38,0.51,0.36))
	# Each act has its own backstage composition. All scenery here is non-solid.
	for x in [90,1060,2010,2990,4000]:
		prop(canvas,"sconce",Rect2(x,110,30,44),cam)
		prop(canvas,"spot",Rect2(x+265,-100,45,48),cam,Color(0.75,0.69,0.75))
		prop(canvas,"pulley",Rect2(x+450,-115,31,43),cam)
		prop(canvas,"railing",Rect2(x+180,5,130,55),cam,Color(0.77,0.70,0.70))
		prop(canvas,"coil",Rect2(x+190,506,45,34),cam)
		prop(canvas,"shelves",Rect2(x+275,432,128,108),cam,Color(0.80,0.73,0.72))
		prop(canvas,"sconce",Rect2(x+510,385,30,44),cam,Color(0.76,0.70,0.70))
		if x!=90:
			prop(canvas,"cases",Rect2(x+590,456,108,84),cam,Color(0.84,0.78,0.75))
		prop(canvas,"masks",Rect2(x+25,410,51,35),cam,Color(0.65,0.60,0.63))
	prop(canvas,"door",Rect2(30,192,75,108),cam)
	prop(canvas,"tickets",Rect2(155,230,39,45),cam)
	prop(canvas,"arch",Rect2(535,120,205,180),cam)
	prop(canvas,"curtain",Rect2(1155,130,192,170),cam)
	prop(canvas,"arch",Rect2(1148,120,205,180),cam)
	prop(canvas,"mic",Rect2(1500,250,22,50),cam)
	prop(canvas,"moon",Rect2(1635,198,128,102),cam)
	prop(canvas,"dress_door",Rect2(1970,197,58,103),cam)
	prop(canvas,"vanity",Rect2(2090,197,112,103),cam)
	prop(canvas,"wardrobe",Rect2(2535,197,88,103),cam)
	prop(canvas,"shelves",Rect2(2965,192,128,108),cam)
	prop(canvas,"moon",Rect2(3620,198,128,102),cam)
	prop(canvas,"curtain",Rect2(3920,130,192,170),cam)
	prop(canvas,"wardrobe",Rect2(4300,197,88,103),cam)
	# Structural beams and warm floor lamps distinguish the three routes.
	for x in range(120,4800,480):
		prop(canvas,"lamp",Rect2(x,12,45,48),cam,Color(0.73,0.68,0.75))
		if visible(Rect2(x,360,10,180),cam):
			canvas.draw_rect(Rect2(x,360,10,180),Color("#4a3540"))
			canvas.draw_line(Vector2(x+2,360),Vector2(x+2,540),Color("#775749"),2)
	for x in [160,970,1920,2910,3900]:
		if visible(Rect2(x,65,160,20),cam):
			canvas.draw_string(ThemeDB.fallback_font,Vector2(x+12,104),"PASSARELAS",HORIZONTAL_ALIGNMENT_LEFT,-1,10,Color("#b3a19a"))
		if visible(Rect2(x,375,160,20),cam):
			canvas.draw_string(ThemeDB.fallback_font,Vector2(x+12,385),"SUBSOLO",HORIZONTAL_ALIGNMENT_LEFT,-1,10,Color("#b3a19a"))

func surface(canvas: CanvasItem,rect: Rect2,is_floor: bool,cam: Vector2) -> void:
	if not is_floor and rect.size.y==1.0:
		for support in Stage.SCENERY:
			if Stage.scenery_surface(support)!=rect:
				continue
			if visible(support.sprite,cam):
				piece(canvas,support.asset,support.sprite)
				canvas.draw_rect(rect,Color(0.95,0.72,0.46,0.43))
			return
	if not visible(rect,cam):
		return
	var key := "stone" if is_floor and rect.position.y>=540 else ("wood" if is_floor else ("grate" if rect.position.y>300 or rect.position.y==60 else "deck"))
	tile(canvas,key,rect,Vector2(64,rect.size.y),cam)
	canvas.draw_line(rect.position,Vector2(rect.end.x,rect.position.y),Color("#d2ae79") if key!="grate" else Color("#ac9b8c"),1.5)

func ladder(canvas: CanvasItem,rect: Rect2,cam: Vector2) -> void:
	tile(canvas,"ladder",rect,Vector2(rect.size.x,72),cam)
	# Rails preserve continuous edges on both ends of every tile.
	canvas.draw_line(rect.position,Vector2(rect.position.x,rect.end.y),Color("#8d634d"),2)
	canvas.draw_line(Vector2(rect.end.x,rect.position.y),rect.end,Color("#8d634d"),2)

func spring(canvas: CanvasItem,rect: Rect2,pulse: float) -> void:
	var floor_y := rect.position.y+36.0
	for x in [rect.position.x+12,rect.end.x-12]:
		var last := Vector2(x,rect.end.y)
		for i in range(1,6):
			var point := Vector2(x+(4.0 if i%2==0 else -4.0),lerpf(rect.end.y,floor_y-3.0,float(i)/5.0))
			canvas.draw_line(last,point,Color("#a6a1a0"),2)
			last=point
	canvas.draw_rect(Rect2(rect.position.x+4,floor_y-4,rect.size.x-8,4),Color("#715447"))
	if not piece(canvas,"deck",rect):
		canvas.draw_rect(rect,Color("#9e784e"))
	canvas.draw_line(rect.position,Vector2(rect.end.x,rect.position.y),Color("#f0c477"),2)
	var center := rect.get_center()+Vector2(0,-13-pulse*3)
	canvas.draw_polyline(PackedVector2Array([center+Vector2(-5,3),center+Vector2(0,-3),center+Vector2(5,3)]),Color("#f6da92"),2)

func machine(canvas: CanvasItem,rect: Rect2,spec: Dictionary,cam: Vector2,held: bool) -> void:
	var x := rect.get_center().x
	if String(spec.get("axis","x"))=="y":
		var top: float=float(spec.min_y)
		var bottom: float=float(spec.max_y)
		for rail_x in [rect.position.x+2,rect.end.x-2]:
			canvas.draw_line(Vector2(rail_x,top-110),Vector2(rail_x,bottom+14),Color("#4a3941"),5)
			canvas.draw_line(Vector2(rail_x,top-110),Vector2(rail_x,bottom+14),Color("#8f7464"),1)
		canvas.draw_line(Vector2(x,top-120),Vector2(x,rect.position.y-108),Color("#ae9072"),2)
		prop(canvas,"lift",Rect2(rect.position-Vector2(0,108),Vector2(rect.size.x,122)),cam)
	else:
		var y := rect.position.y-110
		canvas.draw_line(Vector2(float(spec.min_x),y),Vector2(float(spec.max_x)+rect.size.x,y),Color("#ab8870"),4)
		for dx in [-26.0,26.0]:
			canvas.draw_line(Vector2(x+dx,y),Vector2(x+dx,rect.position.y),Color("#a58b75"),2)
		prop(canvas,"rail",Rect2(x-46,y-9,92,36),cam)
	surface(canvas,rect,false,cam)
	canvas.draw_circle(Vector2(rect.end.x-6,rect.position.y+7),2.5,Color("#e48769") if held else Color("#a5d5a3"))
