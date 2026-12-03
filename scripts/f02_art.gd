extends RefCounted
# CA-F02-ENV-001: native PNGs, loaded incrementally outside drawing.
const ROOT := "res://assets/stage/ca_f02_env_001/"
const KEYS := ["bg_reception","bg_silent_film","bg_sound_room","bg_prop_storage","bg_theater","floor_wood","floor_industrial","deck_wood","deck_metal","deck_suspended","scaffold","catwalk","stairs","ladder","ladder_folded","light_rig","door_wood","door_metal","door_double","curtain_open","curtain_swag","arch_wood"]
const CIN_ROOT := "res://assets/stage/ca_f02_cinematic_001/"
const CIN_KEYS := ["cin_wood_tile","cin_stone_tile","cin_metal_tile","cin_hazard_tile","cin_wood_beam","cin_support","cin_railing","cin_ladder_unit","cin_projection_window","cin_steel_wall","cin_brick_arch","cin_brick_tile","cin_scenic_house","cin_scenic_fountain","cin_crate","cin_brick_break","cin_shutter","cin_hatch","cin_stage_lamp","cin_truss","cin_rope_hook","cin_moon_panel","cin_rocket_panel","cin_carrier","cin_lift","cin_pulley","cin_camera","cin_projector","cin_reel","cin_reel_stack","cin_case","cin_column","cin_bust","cin_cactus","cin_barrel","cin_plate_up","cin_plate_down","cin_shutter_full","cin_shutter_open","cin_spotlight","cin_light_bank","cin_dressing","cin_flag","cin_alarm","cin_spring","cin_awning","cin_sandwich","cin_sandwich_rare","cin_medal","cin_capsule","cin_lever","cin_crate_break","cin_dust","cin_spark","cin_sky_band","cin_theater_band","cin_rig_band","cin_gallery_band","cin_sets_band","cin_depot_band","cin_foreground_band","cin_cloud_band"]
const SCENIC_ROOT := "res://assets/stage/ca_f02_cinematic_004/"
const SCENIC_KEYS := ["sc_wall_backstage","sc_wall_noir","sc_wall_sound","sc_wall_storage","sc_wall_theater","sc_wall_depot","sc_wall_service","sc_set_day","sc_set_night","sc_set_lab","sc_set_archive","sc_set_blue","sc_floor_stone","sc_floor_wood","sc_floor_metal","sc_floor_brick","sc_floor_dark","sc_deck_stone","sc_deck_wood","sc_deck_metal","sc_deck_hazard","sc_deck_stage","sc_ladder","sc_crate","sc_camera","sc_chair","sc_case","sc_projector_reel","sc_pipe_valve"]
const DEPTH_ROOT := "res://assets/stage/ca_f02_parallax_006/"
const DEPTH_KEYS := ["far_backstage","far_noir","far_sound","far_storage","far_theater","far_archive","far_machines","mid_truss","mid_arch","mid_column","mid_sound","mid_shelf","mid_theater","mid_archive","mid_pipe","near_curtain","near_rig","near_camera","near_case","near_grille","near_chain","fx_warm","fx_cool","fx_haze"]
const Scenic = preload("res://scripts/f02_scenic.gd")
const Polish = preload("res://scripts/f02_polish.gd")
const BACKGROUNDS := ["bg_reception","bg_silent_film","bg_sound_room","bg_prop_storage","bg_theater"]
const BOUNDS := [0.0,750.0,1650.0,2600.0,3800.0,5400.0]
var textures: Dictionary = {}
var attempted := 0
var missing: Array[String] = []
var ready := false
var cinematic_ready := false
var scenic_ready := false
var depth_ready := false

func begin_load() -> void:
	textures.clear()
	missing.clear()
	attempted=0
	ready=false
	cinematic_ready=false
	scenic_ready=false
	depth_ready=false

func load_next() -> bool:
	if attempted>=total_keys():
		return false
	var key: String = ""
	if attempted<KEYS.size():
		key=KEYS[attempted]
	elif attempted<KEYS.size()+CIN_KEYS.size():
		key=CIN_KEYS[attempted-KEYS.size()]
	elif attempted<KEYS.size()+CIN_KEYS.size()+SCENIC_KEYS.size():
		key=SCENIC_KEYS[attempted-KEYS.size()-CIN_KEYS.size()]
	else:
		key=DEPTH_KEYS[attempted-KEYS.size()-CIN_KEYS.size()-SCENIC_KEYS.size()]
	attempted+=1
	var path: String = ROOT+key+".png"
	if key.begins_with("cin_"):
		path=CIN_ROOT+key.substr(4)+".png"
	elif key.begins_with("sc_"):
		path=SCENIC_ROOT+key.substr(3)+".png"
	elif key in DEPTH_KEYS:
		path=DEPTH_ROOT+key+".png"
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
	ready=true
	for old_key in KEYS:
		if not textures.has(old_key):
			ready=false
	cinematic_ready=attempted>=KEYS.size()+CIN_KEYS.size()
	if cinematic_ready:
		for new_key in CIN_KEYS:
			if not textures.has(new_key):
				cinematic_ready=false
	scenic_ready=attempted>=KEYS.size()+CIN_KEYS.size()+SCENIC_KEYS.size()
	if scenic_ready:
		for scenic_key in SCENIC_KEYS:
			if not textures.has(scenic_key):
				scenic_ready=false
	depth_ready=attempted==total_keys()
	if depth_ready:
		for depth_key in DEPTH_KEYS:
			if not textures.has(depth_key):
				depth_ready=false
	return true

static func total_keys() -> int:
	return KEYS.size()+CIN_KEYS.size()+SCENIC_KEYS.size()+DEPTH_KEYS.size()

func load_all() -> void:
	begin_load()
	for _i in range(total_keys()):
		load_next()

func has(key: String) -> bool:
	return textures.has(key)

func piece(canvas: CanvasItem,key: String,dest: Rect2,tint: Color=Color.WHITE) -> bool:
	var selected: String = "sc_crate" if scenic_ready and key=="cin_crate" else key
	var tex: Texture2D = textures.get(selected) as Texture2D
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
	if scenic_ready:
		# Split long floors at the act boundaries; do not stretch or overlay materials.
		for i in range(Scenic.BOUNDS.size()-1):
			var l: float = maxf(surface.position.x,Scenic.BOUNDS[i])
			var r: float = minf(surface.end.x,Scenic.BOUNDS[i+1])
			if r<=l:
				continue
			var strip := Rect2(l,surface.position.y,r-l,surface.size.y)
			_tile_strip(canvas,Scenic.floor_key(l,surface.position.y),strip,camera,60.0)
		return true
	if cinematic_ready:
		var key: String = "cin_brick_tile" if surface.position.y>300.0 else ("cin_metal_tile" if surface.position.x>=2600.0 and surface.position.x<3800.0 else "cin_wood_tile")
		_tile_strip(canvas,key,surface,camera,60.0)
		canvas.draw_line(surface.position,Vector2(surface.end.x,surface.position.y),Color("#d3b287"),1.0)
		return true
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
	if scenic_ready:
		# No rail or decorative support extends into the neighboring playable lane.
		# Short dark underside stays entirely within the authored collision rectangle.
		_tile_strip(canvas,"sc_deck_hazard" if moving else Scenic.deck_key(surface.get_center().x,surface.position.y),surface,surface.position.x,100.0)
		canvas.draw_line(surface.position,Vector2(surface.end.x,surface.position.y),Color("#e5c291"),1.0)
		return true
	if cinematic_ready:
		return _cinematic_platform(canvas,surface,moving,suspended,support_y)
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
	Polish.ladder(canvas,rect)
	return true

func draw_legacy_ladder(canvas: CanvasItem,rect: Rect2) -> bool:
	if scenic_ready or cinematic_ready:
		var tex: Texture2D = textures["sc_ladder" if scenic_ready else "cin_ladder_unit"]
		var step: float = float(tex.get_height())*rect.size.x/float(tex.get_width())
		for i in range(ceili(rect.size.y/step)):
			var h: float = minf(step,rect.size.y-float(i)*step)
			canvas.draw_texture_rect_region(tex,Rect2(rect.position+Vector2(0,float(i)*step),Vector2(rect.size.x,h)),Rect2(0,0,tex.get_width(),float(tex.get_height())*h/step),Color.WHITE,false,true)
		return true
	return piece(canvas,"ladder",rect)

func draw_moving(canvas: CanvasItem,rect: Rect2) -> bool:
	if scenic_ready:
		_tile_strip(canvas,"sc_deck_hazard",rect,rect.position.x,60.0)
		return true
	if cinematic_ready:
		_tile_strip(canvas,"cin_hazard_tile",rect,rect.position.x,40.0)
		return true
	if not has("deck_suspended"):
		return draw_platform(canvas,rect,true)
	var tex: Texture2D = textures["deck_suspended"]
	# Actual deck is the bottom 32% of the image. Top of deck at physical y.
	var sy: float = float(tex.get_height())*0.68
	canvas.draw_texture_rect_region(tex,rect,Rect2(0,sy,float(tex.get_width()),float(tex.get_height())-sy),Color.WHITE,false,true)
	return true

# Native art strips clipped to the physical surface; never extend collision.
func _tile_strip(canvas: CanvasItem,key: String,rect: Rect2,camera: float,step: float) -> void:
	var tex: Texture2D = textures.get(key) as Texture2D
	if tex==null or rect.size.x<=0 or rect.size.y<=0:
		return
	var first: int = maxi(0,floori((camera-260.0-rect.position.x)/step))
	var last: int = mini(ceili(rect.size.x/step),ceili((camera+900.0-rect.position.x)/step))
	for i in range(first,last):
		var x: float = rect.position.x+float(i)*step
		var w: float = minf(step,rect.end.x-x)
		if w>0.0:
			canvas.draw_texture_rect_region(tex,Rect2(x,rect.position.y,w,rect.size.y),Rect2(0,0,float(tex.get_width())*w/step,float(tex.get_height())),Color.WHITE,false,true)

func _cinematic_platform(canvas: CanvasItem,rect: Rect2,moving: bool,suspended: bool,support_y: float) -> bool:
	var key: String = "cin_metal_tile" if moving or (rect.position.x>=2600.0 and rect.position.x<3800.0) else "cin_wood_tile"
	if not moving and rect.position.x!=4590.0:
		if suspended:
			for ax in [rect.position.x+12.0,rect.end.x-12.0]:
				canvas.draw_line(Vector2(ax,rect.position.y-125.0),Vector2(ax,rect.position.y),Color("#79615b"),3.0)
		else:
			var h: float = minf(74.0,maxf(0.0,support_y-rect.end.y))
			if h>0.0:
				for ax in [rect.position.x+rect.size.x*0.24,rect.position.x+rect.size.x*0.76]:
					at_feet(canvas,"cin_support",float(ax),rect.end.y+h,h,Color(0.74,0.70,0.73))
	if not moving and rect.size.x>=125.0 and rect.position.y<=235.0:
		for i in range(ceili(rect.size.x/74.0)):
			var x: float = rect.position.x+float(i)*74.0
			var w: float = minf(74.0,rect.end.x-x)
			var rail: Texture2D = textures["cin_railing"]
			canvas.draw_texture_rect_region(rail,Rect2(x,rect.position.y-25.0,w,25.0),Rect2(0,0,float(rail.get_width())*w/74.0,float(rail.get_height())),Color(0.70,0.65,0.65),false,true)
	_tile_strip(canvas,key,rect,rect.position.x,52.0)
	canvas.draw_line(rect.position,Vector2(rect.end.x,rect.position.y),Color("#e5bc85"),1.0)
	return true

# World-space parallax: keep local room bounds fixed while texture offset changes.
func _band(canvas: CanvasItem,key: String,left: float,right: float,y: float,h: float,camera: float,depth: float,tint: Color=Color.WHITE) -> void:
	var tex: Texture2D = textures.get(key) as Texture2D
	if tex==null or h<=0.0:
		return
	var w: float = h*float(tex.get_width())/float(tex.get_height())
	var lo: float = maxf(left,camera-220.0)
	var hi: float = minf(right,camera+860.0)
	if hi<=lo:
		return
	var origin: float = left+(camera-left)*(1.0-depth)
	var x: float = origin+floor((lo-origin)/w)*w
	for i in range(ceili((hi-x)/w)+1):
		var a: float = maxf(lo,x)
		var b: float = minf(hi,x+w)
		if b>a:
			canvas.draw_texture_rect_region(tex,Rect2(a,y,b-a,h),Rect2((a-x)*tex.get_width()/w,0,(b-a)*tex.get_width()/w,tex.get_height()),tint,false,true)
		x+=w

func draw_cinematic_background(canvas: CanvasItem,camera: float,clock: float) -> void:
	canvas.draw_rect(Rect2(camera-300.0,-360.0,1300.0,1080.0),Color("#252535"))
	# Distant backdrop behind stage wall; middle scenery and overhead rig move at different rates.
	_band(canvas,"cin_sky_band",0,5400,-250,220,camera,0.18,Color(0.62,0.66,0.83))
	_band(canvas,"cin_cloud_band",0,5400,-130,92,camera+sin(clock*0.17)*12.0,0.30,Color(0.75,0.78,0.92,0.65))
	for i in range(BOUNDS.size()-1):
		var left: float = BOUNDS[i]
		var right: float = BOUNDS[i+1]
		if not visible(left,right-left,camera):
			continue
		var key: String = ["cin_theater_band","cin_gallery_band","cin_steel_wall","cin_sets_band","cin_theater_band"][i]
		canvas.draw_rect(Rect2(left,15,right-left,285),Color(["#342c39","#342d3a","#303643","#382f37","#392d3b"][i]))
		_band(canvas,key,left,right,35,265,camera,0.24,Color(0.67,0.65,0.70))
		_band(canvas,"cin_rig_band",left,right,-38,94,camera,0.36,Color(0.76,0.72,0.72))
		if i>0:
			canvas.draw_rect(Rect2(left-5,0,10,300),Color("#53414b"))
	# Fixed decorative props, deliberately dimmer than interactive pickups and surfaces.
	for p in [[180.0,"cin_dressing",105.0],[330.0,"cin_case",38.0],[930.0,"cin_camera",88.0],[1140.0,"cin_reel_stack",36.0],[1680.0,"cin_spotlight",84.0],[2370.0,"cin_light_bank",60.0],[2665.0,"cin_column",90.0],[2720.0,"cin_bust",62.0],[3360.0,"cin_cactus",85.0],[3480.0,"cin_barrel",58.0],[4330.0,"cin_moon_panel",125.0],[4500.0,"cin_rocket_panel",110.0],[5220.0,"cin_spotlight",82.0]]:
		if visible(float(p[0])-110.0,220.0,camera):
			at_feet(canvas,String(p[1]),float(p[0]),300.0,float(p[2]),Color(0.76,0.72,0.73))
	# Distinct overhead layer. Lights are decorative and not walkable.
	_band(canvas,"cin_foreground_band",0,5400,-65,115,camera,0.48,Color(0.85,0.76,0.67,0.86))
	for i in range(24):
		var xx: float = camera-40.0+fposmod(float(i)*57.0+clock*4.0,780.0)
		var yy: float = 65.0+fposmod(float(i)*43.0-clock*5.0,212.0)
		canvas.draw_circle(Vector2(xx,yy),1.0,Color(0.97,0.82,0.6,0.15))

func draw_cinematic_depth(canvas: CanvasItem,camera: float) -> void:
	for room in [[460.0,860.0,-279.0,-15.0,"cin_gallery_band"],[1170.0,1370.0,-150.0,110.0,"cin_projection_window"],[1590.0,2300.0,-360.0,30.0,"cin_steel_wall"],[4840.0,5240.0,-225.0,40.0,"cin_gallery_band"],[1260.0,1630.0,300.0,540.0,"cin_depot_band"],[2830.0,3290.0,300.0,600.0,"cin_depot_band"]]:
		var l: float = float(room[0])
		var rr: float = float(room[1])
		var top: float = float(room[2])
		var bottom: float = float(room[3])
		if visible(l,rr-l,camera):
			_band(canvas,String(room[4]),l,rr,top,bottom-top,camera,0.24,Color(0.68,0.68,0.75))
			for x in [l,rr-6.0]:
				canvas.draw_rect(Rect2(x,top,6,bottom-top),Color("#51434d"))

func draw_rotating(canvas: CanvasItem,key: String,center: Vector2,size: Vector2,angle: float) -> bool:
	# Draw rotated corners as a textured quad, without modifying caller transform.
	var tex: Texture2D = textures.get(key) as Texture2D
	if tex==null:
		return false
	var half: Vector2 = size*0.5
	var verts := PackedVector2Array()
	for corner in [Vector2(-half.x,-half.y),Vector2(half.x,-half.y),Vector2(half.x,half.y),Vector2(-half.x,half.y)]:
		verts.append(center+corner.rotated(angle))
	canvas.draw_polygon(verts,PackedColorArray([Color.WHITE]),PackedVector2Array([Vector2(0,0),Vector2(1,0),Vector2(1,1),Vector2(0,1)]),tex)
	return true
