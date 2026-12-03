extends RefCounted
# CA-F02-MASTER-ART-001 — experimental visual pass, not GOLD.
# All geometry stays in stage_f02.gd. A missing pack restores the previous compositor.
const ROOT := "res://assets/art/f02/master_001/"
const KEYS := ["studio_far","floor_a","floor_b","floor_c","deck_wood","deck_metal","deck_hazard","wall_brick","support","truss","column","ladder_unit","lift_roof","lift_post","lift_deck","carrier_deck","pulley","lift_control","chain","trolley","track","awning","spring","curtain_left","curtain_right","spotlight","lamp","cables","theater_arch","marquee","camera","projector_off","reel","film_stack","case","crate","barrel","chair","console","sound_console","rack","scenic_house","scenic_city","scenic_village","screen","clapper","archive_shelf","basement_arch","basement_shelf","basement_service","secret_wall","facade_arch","studio_sign","projection_sign"]
const FAR_SPEED := 0.12
const MID_SPEED := 0.26
const NEAR_SPEED := 0.44
const BOUNDS := [0.0,750.0,1650.0,2600.0,3800.0,5400.0]
const DEPOTS := [Rect2(1260,300,370,240),Rect2(2830,300,460,300)]
const Living = preload("res://scripts/f02_living.gd")
const Motion = preload("res://scripts/f02_motion.gd")
# Explicit niches: only one object occupies each reserved scenic bay.
const PROPS := [
	[82.0,300.0,86.0,"chair"],[195.0,300.0,95.0,"scenic_house"],[370.0,300.0,64.0,"camera"],
	[575.0,160.0,58.0,"case"],[780.0,160.0,94.0,"scenic_city"],
	[960.0,300.0,76.0,"camera"],[1250.0,230.0,67.0,"film_stack"],
	[1690.0,300.0,60.0,"rack"],[1840.0,300.0,61.0,"console"],[2190.0,300.0,61.0,"sound_console"],
	[1930.0,-56.0,64.0,"rack"],[2165.0,-28.0,58.0,"console"],[2365.0,300.0,82.0,"screen"],
	[2660.0,300.0,106.0,"facade_arch"],[2900.0,170.0,104.0,"scenic_village"],[3395.0,300.0,106.0,"scenic_city"],
	[3560.0,300.0,48.0,"barrel"],[3830.0,235.0,56.0,"case"],
	[4360.0,300.0,73.0,"archive_shelf"],[4580.0,300.0,60.0,"theater_arch"],[4660.0,238.0,50.0,"film_stack"],[5270.0,300.0,55.0,"case"]]
var textures: Dictionary = {}
var missing: Array[String] = []
var attempted := 0
var ready := false

func begin_load() -> void:
	textures.clear()
	missing.clear()
	attempted=0
	ready=false

func load_next() -> bool:
	if attempted>=KEYS.size():
		return false
	var key: String = KEYS[attempted]
	attempted+=1
	var path: String = ROOT+key+".png"
	var tex: Texture2D = null
	if ResourceLoader.exists(path,"Texture2D"):
		tex=load(path) as Texture2D
	elif FileAccess.file_exists(path):
		var img := Image.load_from_file(path)
		if img!=null and not img.is_empty():
			tex=ImageTexture.create_from_image(img)
	if tex!=null and tex.get_width()>0 and tex.get_height()>0 and valid_size(key,tex.get_size()):
		textures[key]=tex
	else:
		missing.append(key)
	ready=attempted==KEYS.size() and missing.is_empty()
	return true

func load_all() -> void:
	begin_load()
	for _i in range(KEYS.size()):
		load_next()

static func valid_size(key: String,size: Vector2) -> bool:
	if key=="studio_far":
		return size.x>=1536 and size.y>=512
	if key.begins_with("floor_"):
		return size==Vector2(64,60)
	if key.begins_with("deck_"):
		return size==Vector2(64,18)
	if key in ["lift_deck","carrier_deck"]:
		return size==Vector2(80,14)
	if key=="ladder_unit":
		return size==Vector2(22,12)
	return size.x>0.0 and size.y>0.0

static func pack_present() -> bool:
	var path: String = ROOT+"studio_far.png"
	return FileAccess.file_exists(path) or ResourceLoader.exists(path,"Texture2D")

static func sector(x: float) -> int:
	for i in range(BOUNDS.size()-1):
		if x<BOUNDS[i+1]:
			return i
	return 4

static func visible(rect: Rect2,camera: float,camera_y: float) -> bool:
	return rect.intersects(Rect2(camera-240.0,camera_y-180.0,1120.0,720.0))

static func source_window(size: Vector2,camera: float,camera_y: float) -> Rect2:
	return Rect2(roundf(clampf(64.0+camera*FAR_SPEED,0.0,maxf(0.0,size.x-640.0))),roundf(clampf(125.0+camera_y*FAR_SPEED,0.0,maxf(0.0,size.y-360.0))),minf(640.0,size.x),minf(360.0,size.y))

func far(canvas: CanvasItem,camera: float,camera_y: float) -> void:
	canvas.draw_set_transform(Vector2.ZERO,0.0,Vector2.ONE)
	var tex: Texture2D = textures["studio_far"]
	canvas.draw_rect(Rect2(0,0,640,360),Color("#20243b"))
	canvas.draw_texture_rect_region(tex,Rect2(0,0,640,360),source_window(tex.get_size(),camera,camera_y),Color(0.74,0.73,0.82),false,true)

func piece(canvas: CanvasItem,key: String,rect: Rect2,tint: Color=Color.WHITE) -> void:
	var tex: Texture2D = textures[key]
	if rect.size.x>0 and rect.size.y>0:
		canvas.draw_texture_rect(tex,rect,false,tint)

func feet(canvas: CanvasItem,key: String,pos: Vector2,height: float,tint: Color=Color.WHITE) -> void:
	var tex: Texture2D = textures[key]
	var w: float = height*float(tex.get_width())/float(tex.get_height())
	piece(canvas,key,Rect2(pos-Vector2(w*0.5,height),Vector2(w,height)),tint)

func clipped(canvas: CanvasItem,key: String,dest: Rect2,clip: Rect2,tint: Color) -> void:
	var area: Rect2 = dest.intersection(clip)
	if not area.has_area():
		return
	var tex: Texture2D = textures[key]
	var src := Rect2((area.position-dest.position)/dest.size*tex.get_size(),area.size/dest.size*tex.get_size())
	canvas.draw_texture_rect_region(tex,area,src,tint,false,true)

func tile(canvas: CanvasItem,key: String,rect: Rect2,step: Vector2,camera: float,camera_y: float,tint: Color=Color.WHITE) -> void:
	if not visible(rect,camera,camera_y):
		return
	var l: int = maxi(0,floori((camera-240.0-rect.position.x)/step.x))
	var r: int = mini(ceili(rect.size.x/step.x),ceili((camera+880.0-rect.position.x)/step.x))
	var t: int = maxi(0,floori((camera_y-180.0-rect.position.y)/step.y))
	var b: int = mini(ceili(rect.size.y/step.y),ceili((camera_y+540.0-rect.position.y)/step.y))
	for j in range(t,b):
		for i in range(l,r):
			var origin: Vector2 = rect.position+Vector2(float(i)*step.x,float(j)*step.y)
			clipped(canvas,key,Rect2(origin,step),rect,tint)

func architecture(canvas: CanvasItem,camera: float,camera_y: float,clock: float,projector_on: bool,platforms: Array[Rect2],grounds: Array[Rect2]) -> void:
	# Only the transparent new modules occupy the intermediate plane.
	var mid_origin: float = camera*(1.0-MID_SPEED)
	var mid_tint := Color(0.64,0.63,0.73)
	var near_tint := Color(0.80,0.75,0.75)
	var first: int = floori((camera-200.0-mid_origin)/320.0)
	for i in range(first,first+5):
		var x: float = mid_origin+float(i)*320.0
		# Structural bays extend behind the character, not only above the screen.
		for y in [-360.0,-130.0,100.0]:
			if visible(Rect2(x,y,25,230),camera,camera_y):
				piece(canvas,"column",Rect2(x,y,25,230),mid_tint)
		for y in [-120.0,110.0]:
			if visible(Rect2(x,y,320,34),camera,camera_y):
				piece(canvas,"truss",Rect2(x,y,320,34),mid_tint)
	# Near layer: spaced overhead details. World y remains tied to room ceilings.
	var near_origin: float = camera*(1.0-NEAR_SPEED)
	var ni: int = floori((camera-120.0-near_origin)/320.0)
	for i in range(ni,ni+4):
		var x: float = near_origin+float(i)*320.0
		for y in [-228.0,0.0]:
			if not visible(Rect2(x,y,160,110),camera,camera_y):
				continue
			piece(canvas,"cables",Rect2(x,y,150,28),near_tint)
			feet(canvas,"spotlight",Vector2(x+116.0,y+66.0),39.0,near_tint)
			var lens := Vector2(x+116.0,y+57.0)
			canvas.draw_colored_polygon(PackedVector2Array([lens-Vector2(4,0),lens+Vector2(4,0),lens+Vector2(45,115),lens+Vector2(-35,115)]),Color(1,0.73,0.36,0.038+0.008*sin(clock*0.7+float(i))))
	# Fixed stage wings are attached to the set; never slide out of a doorway.
	for x in [18.0,750.0,1650.0,3800.0,5390.0]:
		if visible(Rect2(x-55,40,110,260),camera,camera_y):
			feet(canvas,"curtain_left" if x<5390.0 else "curtain_right",Vector2(x,300),240.0,Color(0.77,0.65,0.67))
	for p in PROPS:
		var x: float = float(p[0])
		var y: float = float(p[1])
		var h: float = float(p[2])
		if visible(Rect2(x-130.0,y-h,260,h),camera,camera_y):
			feet(canvas,String(p[3]),Vector2(x,y),h,Color(0.84,0.78,0.78))
	if visible(Rect2(15,65,100,110),camera,camera_y):
		feet(canvas,"studio_sign",Vector2(75,175),100.0,Color(0.86,0.81,0.78))
	if visible(Rect2(4890,-90,130,120),camera,camera_y):
		feet(canvas,"projection_sign",Vector2(4950,15),88.0,near_tint)
	# Service bays use opaque masonry only in their own basement rectangle.
	for i in range(DEPOTS.size()):
		var room: Rect2 = DEPOTS[i]
		if not visible(room,camera,camera_y):
			continue
		canvas.draw_rect(room,Color("#342b37"))
		tile(canvas,"wall_brick",room,Vector2(96,64),camera,camera_y,Color(0.70,0.60,0.67))
		var slot: float = (room.size.x-80.0)/2.0
		for j in range(2):
			var niche := Rect2(room.position.x+40.0+float(j)*slot,room.end.y-92.0,slot-12.0,92.0)
			var key: String = "basement_shelf" if i==0 and j==0 else ("basement_arch" if j==1 else "basement_service")
			var tex: Texture2D = textures[key]
			var h: float = minf(niche.size.y,niche.size.x*float(tex.get_height())/float(tex.get_width()))
			feet(canvas,key,Vector2(niche.get_center().x,room.end.y),h,Color(0.85,0.76,0.76))
		feet(canvas,"lamp",Vector2(room.get_center().x,room.position.y+50.0),44.0)
		# Niche title matches the existing mission, without changing it.
		canvas.draw_string(ThemeDB.fallback_font,Vector2(room.position.x,room.position.y+27.0),"DEPÓSITO DE FILMES" if i==0 else "SUBSOLO • MECANISMOS",HORIZONTAL_ALIGNMENT_CENTER,room.size.x,10,Color("#e9c99b"))
	# Real support positions. Separate artwork from the walkable top.
	for rect in platforms:
		if not visible(rect,camera,camera_y):
			continue
		var bottom: float = rect.end.y
		var nearest: float = 9999.0
		for floor in grounds:
			if rect.position.x>=floor.position.x and rect.end.x<=floor.end.x and floor.position.y>=bottom:
				nearest=minf(nearest,floor.position.y-bottom)
		if nearest>=18.0 and nearest<=82.0:
			for x in [rect.position.x+15.0,rect.end.x-15.0]:
				feet(canvas,"support",Vector2(x,bottom+minf(42.0,nearest)),minf(42.0,nearest),Color(0.73,0.66,0.69))
		elif rect.position.y<210.0:
			# Thin suspended chains in the background, not fake ladders.
			for x in [rect.position.x+11.0,rect.end.x-11.0]:
				tile(canvas,"chain",Rect2(x-2.5,rect.position.y-90.0,5,90),Vector2(5,40),camera,camera_y,Color(0.65,0.56,0.58))
	# Final screen and projector follow the already existing objective.
	if visible(Rect2(4790,65,370,220),camera,camera_y):
		piece(canvas,"marquee",Rect2(4880,44,265,42),near_tint)
		canvas.draw_rect(Rect2(4880,86,265,117),Color("#423640"))
		canvas.draw_rect(Rect2(4887,91,251,105),Color("#e1cfaa") if projector_on else Color("#837d80"))
		canvas.draw_string(ThemeDB.fallback_font,Vector2(4887,145),"A ÚLTIMA SESSÃO",HORIZONTAL_ALIGNMENT_CENTER,251,15,Color("#655150"))
		feet(canvas,"projector_off",Vector2(4820,285),83.0)
		if projector_on:
			Living.gear(canvas,Vector2(4819,217),10.0,clock*4.1)
			canvas.draw_colored_polygon(PackedVector2Array([Vector2(4843,240),Vector2(4887,91),Vector2(4887,196),Vector2(4843,247)]),Color(1,0.85,0.57,0.11))
	# Backstage clue decorations remain separate from the actual breakable walls.
	if visible(Rect2(1010,175,80,70),camera,camera_y):
		feet(canvas,"clapper",Vector2(1015,206),25.0,Color(0.78,0.71,0.71))

func surface(canvas: CanvasItem,rect: Rect2,is_floor: bool,camera: float,camera_y: float) -> void:
	if not visible(rect,camera,camera_y):
		return
	if is_floor:
		var first: int = maxi(0,floori((camera-220.0-rect.position.x)/64.0))
		var last: int = mini(ceili(rect.size.x/64.0),ceili((camera+860.0-rect.position.x)/64.0))
		for i in range(first,last):
			var x: float = rect.position.x+float(i)*64.0
			var key: String = ["floor_a","floor_b","floor_c"][i%3]
			clipped(canvas,key,Rect2(x,rect.position.y,64,60),rect,Color.WHITE if rect.position.y<=300 else Color(0.82,0.76,0.82))
	else:
		var key: String = "deck_hazard" if rect.position.x in [2820.0,3750.0] else ("deck_metal" if rect.position.y<235.0 or sector(rect.position.x)==2 else "deck_wood")
		tile(canvas,key,rect,Vector2(64,18),camera,camera_y)
	# The visual top is the actual collision top.
	canvas.draw_line(rect.position,Vector2(rect.end.x,rect.position.y),Color("#e2bd85") if is_floor else Color("#b7a5a2"),1.0)

func ladder(canvas: CanvasItem,rect: Rect2) -> void:
	var y: float = rect.position.y
	while y<rect.end.y:
		var source_y: float = fposmod(y,12.0)
		var h: float = minf(12.0-source_y,rect.end.y-y)
		canvas.draw_texture_rect_region(textures["ladder_unit"],Rect2(rect.position.x,y,22,h),Rect2(0,source_y,22,h),Color.WHITE,false,true)
		y+=h

func machine(canvas: CanvasItem,rect: Rect2,spec: Dictionary,clock: float,camera: float,camera_y: float) -> void:
	var x: float = rect.get_center().x
	if String(spec.get("axis","x"))=="y":
		var top: float = float(spec["min_y"])
		var bottom: float = float(spec["max_y"])
		for sx in [rect.position.x-5.0,rect.end.x]:
			tile(canvas,"lift_post",Rect2(sx,top-154,5,bottom-top+168),Vector2(5,132),camera,camera_y,Color(0.73,0.67,0.72))
		piece(canvas,"pulley",Rect2(x-15,top-174,30,20))
		var cable_h: float = rect.position.y-top
		if cable_h>0:
			tile(canvas,"chain",Rect2(x-3,top-154,6,cable_h),Vector2(6,40),camera,camera_y)
		piece(canvas,"lift_roof",Rect2(rect.position-Vector2(0,154),Vector2(rect.size.x,22)))
		for sx in [rect.position.x,rect.end.x-5.0]:
			piece(canvas,"lift_post",Rect2(sx,rect.position.y-132.0,5,132))
		piece(canvas,"lift_deck",rect)
		feet(canvas,"lift_control",Vector2(rect.end.x+13.0,rect.position.y-32.0),29.0)
		var moving: bool = Motion.rect_at(spec,maxf(0.0,clock-0.04)).position.distance_to(rect.position)>0.08
		canvas.draw_circle(Vector2(rect.end.x-9,rect.position.y-139),2.5,Color("#e2aa5c") if moving else Color("#9dd294"))
	else:
		var l: float = float(spec["min_x"])
		var r: float = float(spec["max_x"])+rect.size.x
		tile(canvas,"track",Rect2(l,rect.position.y-56,r-l,12),Vector2(112,12),camera,camera_y)
		piece(canvas,"trolley",Rect2(x-27,rect.position.y-46,54,15))
		for sx in [rect.position.x+9.0,rect.end.x-9.0]:
			piece(canvas,"chain",Rect2(sx-3,rect.position.y-35,6,35))
		piece(canvas,"carrier_deck",rect)
	canvas.draw_line(rect.position,Vector2(rect.end.x,rect.position.y),Color("#f4cf87"),1)
	canvas.draw_string(ThemeDB.fallback_font,Vector2(rect.position.x-20,rect.position.y+27),String(spec.get("label","")),HORIZONTAL_ALIGNMENT_CENTER,rect.size.x+40,9,Color("#e2c399"))

func impulse(canvas: CanvasItem,rect: Rect2,kind: String) -> void:
	var key: String = "spring" if kind=="seesaw" else "awning"
	var h: float = maxf(18.0,300.0-rect.position.y)
	var tex: Texture2D = textures[key]
	var w: float = minf(rect.size.x,h*float(tex.get_width())/float(tex.get_height()))
	piece(canvas,key,Rect2(rect.get_center().x-w*0.5,rect.position.y,w,h))
	# Canopy/contact extends across the exact existing jump pad.
	tile(canvas,"deck_wood",rect,Vector2(64,18),rect.position.x,rect.position.y)
	canvas.draw_line(rect.position,Vector2(rect.end.x,rect.position.y),Color("#ffe0a0"),2)

func secret(canvas: CanvasItem,rect: Rect2) -> void:
	var tex: Texture2D = textures["secret_wall"]
	var h: float = float(tex.get_height())
	var w: float = minf(float(tex.get_width()),h*rect.size.x/rect.size.y)
	canvas.draw_texture_rect_region(tex,rect,Rect2((tex.get_width()-w)*0.5,0,w,h),Color.WHITE,false,true)
	canvas.draw_string(ThemeDB.fallback_font,rect.position+Vector2(3,23),"?",HORIZONTAL_ALIGNMENT_LEFT,-1,14,Color("#ffe4b0"))

func film(canvas: CanvasItem,pos: Vector2,clock: float) -> void:
	var c: Vector2 = pos+Vector2(0,sin(clock*4.0)*2.0)
	piece(canvas,"reel",Rect2(c-Vector2(14,14),Vector2(28,28)))
	canvas.draw_string(ThemeDB.fallback_font,c+Vector2(-23,-20),"FILME",HORIZONTAL_ALIGNMENT_CENTER,46,10,Color("#ffe0a0"))

func rolling(canvas: CanvasItem,c: Vector2,r: float) -> void:
	var angle: float = c.x/r
	var v := PackedVector2Array()
	for corner in [Vector2(-r,-r),Vector2(r,-r),Vector2(r,r),Vector2(-r,r)]:
		v.append(c+corner.rotated(angle))
	canvas.draw_polygon(v,PackedColorArray([Color.WHITE]),PackedVector2Array([Vector2(0,0),Vector2(1,0),Vector2(1,1),Vector2(0,1)]),textures["reel"])
