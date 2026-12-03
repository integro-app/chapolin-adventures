extends RefCounted
# CA-F02-ENV-001: native PNGs, loaded incrementally outside drawing.
const ROOT := "res://assets/stage/ca_f02_env_001/"
const KEYS := ["bg_reception","bg_silent_film","bg_sound_room","bg_prop_storage","bg_theater","floor_wood","floor_industrial","deck_wood","deck_metal","deck_suspended","scaffold","catwalk","stairs","ladder","ladder_folded","light_rig","door_wood","door_metal","door_double","curtain_open","curtain_swag","arch_wood"]
const BACKGROUNDS := ["bg_reception","bg_silent_film","bg_sound_room","bg_prop_storage","bg_theater"]
const BOUNDS := [0.0,750.0,1650.0,2600.0,3800.0,5400.0]
var textures: Dictionary = {}
var attempted := 0
var missing: Array[String] = []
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
	if tex!=null and tex.get_width()>0 and tex.get_height()>0:
		textures[key]=tex
	else:
		missing.append(key)
	ready=attempted==KEYS.size() and missing.is_empty()
	return true

func load_all() -> void:
	begin_load()
	for _i in range(KEYS.size()):
		load_next()

func has(key: String) -> bool:
	return textures.has(key)

func piece(canvas: CanvasItem,key: String,dest: Rect2,tint: Color=Color.WHITE) -> bool:
	var tex: Texture2D = textures.get(key) as Texture2D
	if tex==null or dest.size.x<=0 or dest.size.y<=0:
		return false
	canvas.draw_texture_rect(tex,dest,false,tint)
	return true

func at_feet(canvas: CanvasItem,key: String,x: float,y: float,height: float,tint: Color=Color.WHITE) -> void:
	var tex: Texture2D = textures.get(key) as Texture2D
	if tex==null:
		return
	var width: float = height*float(tex.get_width())/float(tex.get_height())
	piece(canvas,key,Rect2(x-width*0.5,y-height,width,height),tint)

func visible(x: float,w: float,camera: float,view: float=640.0) -> bool:
	return x+w>=camera-220.0 and x<=camera+view+220.0

func draw_bays(canvas: CanvasItem,camera: float,clock: float) -> void:
	# Each panel is kept near its source aspect ratio. Columns cover joins.
	for i in range(BACKGROUNDS.size()):
		var left: float = BOUNDS[i]
		var right: float = BOUNDS[i+1]
		if not visible(left,right-left,camera):
			continue
		var key: String = BACKGROUNDS[i]
		var tex: Texture2D = textures.get(key) as Texture2D
		if tex==null:
			continue
		var h := 270.0
		var w: float = h*float(tex.get_width())/float(tex.get_height())
		var first: int = maxi(0,floori((camera-220.0-left)/w))
		var last: int = mini(ceili((right-left)/w),ceili((camera+860.0-left)/w))
		for j in range(first,last):
			var x: float = left+float(j)*w
			var width: float = minf(w,right-x)
			if width<=0.0:
				continue
			canvas.draw_texture_rect_region(tex,Rect2(x,30,width,h),Rect2(0,0,float(tex.get_width())*width/w,float(tex.get_height())),Color(0.94,0.94,0.97),false,true)
			canvas.draw_rect(Rect2(x,30,6,h),Color("#403541"))
			canvas.draw_rect(Rect2(x+6,30,2,h),Color("#91745e"))
		if i>0 and visible(left-33,66,camera):
			at_feet(canvas,"arch_wood",left,300.0,270.0,Color(0.86,0.81,0.79))
	for j in range(maxi(0,floori((camera-250)/480.0)),mini(12,ceili((camera+900)/480.0))):
		var x: float = float(j)*480+180.0
		at_feet(canvas,"light_rig",x,96,76.0)
	# Architecture-only secondary props. Not collision objects.
	for p in [[320,"door_wood",134.0],[680,"door_double",145.0],[1600,"door_metal",137.0],[2410,"ladder_folded",122.0],[2750,"stairs",100.0],[3680,"door_metal",135.0],[4070,"curtain_open",256.0],[4675,"curtain_swag",170.0]]:
		if visible(float(p[0])-140,280,camera):
			at_feet(canvas,String(p[1]),float(p[0]),300.0 if String(p[1])!="curtain_swag" else 180.0,float(p[2]))

func draw_floor(canvas: CanvasItem,surface: Rect2,camera: float) -> bool:
	if not has("floor_wood") or not has("floor_industrial"):
		return false
	# Only draw the visible strip. Floor top matches collision y exactly.
	var step := 164.0
	var first: int = maxi(0,floori((camera-220.0-surface.position.x)/step))
	var last: int = mini(ceili(surface.size.x/step),ceili((camera+860.0-surface.position.x)/step))
	for i in range(first,last):
		var x: float = surface.position.x+float(i)*step
		var w: float = minf(step,surface.end.x-x)
		var key: String = "floor_industrial" if x>=2600.0 and x<3800.0 else "floor_wood"
		var tex: Texture2D = textures[key]
		if w>0.0:
			canvas.draw_texture_rect_region(tex,Rect2(x,surface.position.y,w,surface.size.y),Rect2(0,0,float(tex.get_width())*w/step,float(tex.get_height())),Color.WHITE,false,true)
	return true

func draw_platform(canvas: CanvasItem,surface: Rect2,moving: bool=false,suspended: bool=false,support_y: float=300.0) -> bool:
	var key := "deck_metal" if moving or (surface.position.x>=2600.0 and surface.position.x<3800.0) else "deck_wood"
	if not has(key):
		return false
	if not moving and not suspended and has("scaffold") and int(surface.position.x)!=4590:
		var available: float = maxf(0.0,support_y-surface.position.y-surface.size.y)
		for x in [surface.position.x+surface.size.x*0.24,surface.position.x+surface.size.x*0.76]:
			at_feet(canvas,"scaffold",float(x),support_y,available,Color(0.79,0.75,0.75))
	if int(surface.position.x)==4590 and not moving:
		# Scenic low passage: supports at the ends, clear visible opening beneath the deck.
		for px in [surface.position.x+5.0,surface.end.x-9.0]:
			canvas.draw_rect(Rect2(px,surface.end.y,4,support_y-surface.end.y),Color("#77606a"))
	if suspended:
		for anchor_x in [surface.position.x+12.0,surface.end.x-12.0]:
			canvas.draw_line(Vector2(anchor_x,minf(28.0,surface.position.y-125.0)),Vector2(anchor_x,surface.position.y),Color("#66505a"),4)
			canvas.draw_line(Vector2(anchor_x,minf(28.0,surface.position.y-125.0)),Vector2(anchor_x,surface.position.y),Color("#bb9d7c"),1)
		canvas.draw_rect(Rect2(surface.position.x,surface.end.y,surface.size.x,8),Color("#51404a"))
		for n in range(ceili(surface.size.x/55.0)):
			var left: float = surface.position.x+float(n)*55.0
			var right: float = minf(surface.end.x,left+55.0)
			canvas.draw_line(Vector2(left,surface.end.y),Vector2(right,surface.end.y+19),Color("#9b795e"),2)
	# Use the upper deck portion at the physical top. Never put collision on ropes/railings.
	if not moving and has("catwalk") and surface.size.x>=140 and surface.position.y<=235:
		# Draw rear railing above deck, never a collision surface.
		var rail: Texture2D = textures["catwalk"]
		canvas.draw_texture_rect_region(rail,Rect2(surface.position.x,surface.position.y-30.0,surface.size.x,30.0),Rect2(0,0,float(rail.get_width()),float(rail.get_height())*0.35),Color(0.82,0.79,0.80),false,true)
	var tex: Texture2D = textures[key]
	var top_h: float = minf(float(tex.get_height()),34.0)
	var tile_width: float = clampf(float(tex.get_width())*surface.size.y/top_h,48.0,144.0)
	for tile in range(ceili(surface.size.x/tile_width)):
		var x: float = surface.position.x+float(tile)*tile_width
		var w: float = minf(tile_width,surface.end.x-x)
		canvas.draw_texture_rect_region(tex,Rect2(x,surface.position.y,w,surface.size.y),Rect2(0,0,float(tex.get_width())*w/tile_width,top_h),Color.WHITE,false,true)
	canvas.draw_line(surface.position,Vector2(surface.end.x,surface.position.y),Color("#d4b185"),1.0)
	for joint in range(1,ceili(surface.size.x/68.0)):
		var bolt_x: float = surface.position.x+float(joint)*68.0
		canvas.draw_rect(Rect2(bolt_x,surface.position.y+5,3,3),Color("#74606a"))
	if not moving:
		var support_h: float = minf(35.0,maxf(0.0,support_y-surface.end.y))
		if support_h>0.0 and float(tex.get_height())>top_h:
			canvas.draw_texture_rect_region(tex,Rect2(surface.position.x,surface.end.y,surface.size.x,support_h),Rect2(0,top_h,float(tex.get_width()),float(tex.get_height())-top_h),Color(0.88,0.84,0.83),false,true)
	return true

func draw_ladder(canvas: CanvasItem,rect: Rect2) -> bool:
	return piece(canvas,"ladder",rect)

func draw_moving(canvas: CanvasItem,rect: Rect2) -> bool:
	if not has("deck_suspended"):
		return draw_platform(canvas,rect,true)
	var tex: Texture2D = textures["deck_suspended"]
	# Actual deck is the bottom 32% of the image. Top of deck at physical y.
	var sy: float = float(tex.get_height())*0.68
	canvas.draw_texture_rect_region(tex,rect,Rect2(0,sy,float(tex.get_width()),float(tex.get_height())-sy),Color.WHITE,false,true)
	return true
