extends RefCounted
# One backdrop per bay. The room limits are presentation-only.
const Polish = preload("res://scripts/f02_polish.gd")
const BOUNDS := [0.0,750.0,1650.0,2600.0,3800.0,5400.0]
const WALLS := ["sc_wall_backstage","sc_wall_noir","sc_wall_sound","sc_wall_storage","sc_wall_theater"]
const FLOORS := ["sc_floor_wood","sc_floor_stone","sc_floor_metal","sc_floor_wood","sc_floor_dark"]
const DECKS := ["sc_deck_wood","sc_deck_stone","sc_deck_metal","sc_deck_wood","sc_deck_stage"]
# Reserved scenic features replace a wall bay, rather than adding another image over it.
const FEATURES := [[0.0,235.0,"sc_set_day"],[750.0,970.0,"sc_set_night"],[2650.0,2820.0,"sc_set_lab"],[3515.0,3680.0,"sc_set_archive"]]
const ROOMS := [[460.0,860.0,-279.0,-15.0,"sc_wall_backstage"],[1170.0,1370.0,-150.0,110.0,"sc_wall_noir"],[1590.0,2300.0,-360.0,30.0,"sc_wall_sound"],[4840.0,5240.0,-225.0,40.0,"sc_wall_theater"],[1260.0,1630.0,300.0,540.0,"sc_wall_depot"],[2830.0,3290.0,300.0,600.0,"sc_wall_service"]]

static func sector(x: float) -> int:
	for i in range(BOUNDS.size()-1):
		if x<BOUNDS[i+1]:
			return i
	return 4

static func floor_key(x: float,y: float) -> String:
	return "sc_floor_brick" if y>300.0 else FLOORS[sector(x)]

static func deck_key(x: float,y: float) -> String:
	return "sc_deck_metal" if y>300.0 else DECKS[sector(x)]

static func fit_source(size: Vector2,dest: Vector2,pan: float=0.5) -> Rect2:
	if size.x<=0.0 or size.y<=0.0 or dest.x<=0.0 or dest.y<=0.0:
		return Rect2()
	var ratio: float = dest.x/dest.y
	var w: float = minf(size.x,size.y*ratio)
	var h: float = minf(size.y,size.x/ratio)
	return Rect2((size.x-w)*clampf(pan,0.0,1.0),(size.y-h)*0.5,w,h)

static func panel(canvas: CanvasItem,art,key: String,rect: Rect2,camera: float,feature: bool=false) -> void:
	var tex: Texture2D = art.textures.get(key) as Texture2D
	if tex==null or rect.size.x<=0.0 or rect.size.y<=0.0:
		return
	var pan: float = clampf(0.5-(camera-rect.get_center().x+320.0)*0.00012,0.0,1.0) if feature else 0.5
	var src: Rect2 = fit_source(tex.get_size(),rect.size,pan)
	# Background contrast is deliberately lower than the solid platforms and characters.
	var tint := Color(0.68,0.66,0.72) if feature else Color(0.61,0.59,0.66)
	canvas.draw_texture_rect_region(tex,rect,src,tint,false,true)

static func has_panorama(art,key: String) -> bool:
	var tex: Texture2D = art.textures.get(key) as Texture2D
	return tex!=null and tex.get_width()>tex.get_height()*4

static func wall_run(canvas: CanvasItem,art,key: String,l: float,r: float,top: float,bottom: float,camera: float) -> void:
	if r<=l or bottom<=top or not art.visible(l,r-l,camera):
		return
	var tex: Texture2D = art.textures.get(key) as Texture2D
	if tex==null:
		return
	var height: float = bottom-top
	var step: float = maxf(96.0,height*float(tex.get_width())/float(tex.get_height()))
	var start: float = maxf(l,camera-220.0)
	var end: float = minf(r,camera+860.0)
	if end<=start:
		return
	if has_panorama(art,key) and step>=end-start:
		# Whole original strip; sampling moves at 24% of foreground speed.
		var margin: float = maxf(0.0,(step-(r-l)*Polish.WALL_SPEED-640.0)*0.5)
		var sample_x: float = clampf(margin+(camera-l)*Polish.WALL_SPEED+(start-camera),0.0,step-(end-start))
		var source := Rect2(sample_x*tex.get_width()/step,0,(end-start)*tex.get_width()/step,tex.get_height())
		canvas.draw_texture_rect_region(tex,Rect2(start,top,end-start,height),source,Color(0.71,0.69,0.76),false,true)
		return
	var origin: float = l+(camera-l)*(1.0-Polish.WALL_SPEED)
	var x: float = origin+floorf((start-origin)/step)*step
	for i in range(ceili((end-x)/step)+1):
		var left: float = maxf(start,x)
		var right: float = minf(end,x+step)
		if right>left:
			var src := Rect2((left-x)*tex.get_width()/step,0,(right-left)*tex.get_width()/step,tex.get_height())
			canvas.draw_texture_rect_region(tex,Rect2(left,top,right-left,height),src,Color(0.72,0.70,0.77),false,true)
		x+=step

static func background(canvas: CanvasItem,art,camera: float) -> void:
	canvas.draw_rect(Rect2(camera-300,-360,1300,1080),Color("#242532"))
	# Partition horizontally: feature panels and architectural modules never share the same bay.
	for i in range(WALLS.size()):
		var l: float = BOUNDS[i]
		var r: float = BOUNDS[i+1]
		if not art.visible(l,r-l,camera):
			continue
		if has_panorama(art,WALLS[i]):
			wall_run(canvas,art,WALLS[i],l,r,15.0,300.0,camera)
			continue
		var cursor: float = l
		for feature in FEATURES:
			var a: float = float(feature[0])
			var b: float = float(feature[1])
			if a<l or b>r:
				continue
			wall_run(canvas,art,WALLS[i],cursor,a,15.0,300.0,camera)
			panel(canvas,art,String(feature[2]),Rect2(a,15,b-a,285),camera,true)
			cursor=b
		wall_run(canvas,art,WALLS[i],cursor,r,15.0,300.0,camera)
		if i>0:
			canvas.draw_rect(Rect2(l-3,15,6,285),Color("#50424b"))
	# The upper and lower rooms replace the backdrop in their own rectangle.
	for room in ROOMS:
		var l: float = float(room[0])
		var r: float = float(room[1])
		var top: float = float(room[2])
		var bottom: float = float(room[3])
		if not art.visible(l,r-l,camera):
			continue
		canvas.draw_rect(Rect2(l,top,r-l,bottom-top),Color("#282936"))
		if l==2830.0 and not has_panorama(art,String(room[4])):
			wall_run(canvas,art,String(room[4]),l,2990.0,top,bottom,camera)
			panel(canvas,art,"sc_set_blue",Rect2(2990,top,150,bottom-top),camera,true)
			wall_run(canvas,art,String(room[4]),3140.0,r,top,bottom,camera)
		else:
			wall_run(canvas,art,String(room[4]),l,r,top,bottom,camera)
		for x in [l,r-5.0]:
			canvas.draw_rect(Rect2(x,top,5,bottom-top),Color("#51444e"))
	# Keep puzzle information visible, not covered by props.
	if art.visible(1260,370,camera):
		canvas.draw_rect(Rect2(1360,335,180,20),Color("#342f3a"))
		canvas.draw_string(ThemeDB.fallback_font,Vector2(1360,349),"DEPÓSITO DE FILMES",HORIZONTAL_ALIGNMENT_CENTER,180,10,Color("#e0c5a0"))
		canvas.draw_line(Vector2(1458,534),Vector2(1458,510),Color("#a18362"),2)
		canvas.draw_line(Vector2(1458,510),Vector2(1480,510),Color("#a18362"),2)
	if art.visible(1590,710,camera):
		canvas.draw_rect(Rect2(1850,-210,190,21),Color("#302936"))
		canvas.draw_string(ThemeDB.fallback_font,Vector2(1850,-195),"CABINE DE ILUMINAÇÃO",HORIZONTAL_ALIGNMENT_CENTER,190,11,Color("#e4c49b"))
	if art.visible(2830,460,camera):
		canvas.draw_rect(Rect2(2960,345,190,22),Color("#302936"))
		canvas.draw_string(ThemeDB.fallback_font,Vector2(2960,360),"SUBSOLO • MECANISMOS",HORIZONTAL_ALIGNMENT_CENTER,190,11,Color("#e4c49b"))
	# Curated props, fixed in safe niches, never added to every bay.
	if art.visible(12,68,camera):
		art.piece(canvas,"sc_camera",Rect2(12,226,68,74),Color(0.74,0.71,0.74))
	if art.visible(1345,52,camera):
		art.piece(canvas,"sc_pipe_valve",Rect2(1345,362,52,30),Color(0.62,0.67,0.74))
