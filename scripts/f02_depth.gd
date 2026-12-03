extends RefCounted
# CA-F02-PARALLAX-006. Three independent decorative planes, behind gameplay.
const FAR_SPEED := 0.12
const MID_SPEED := 0.26
const NEAR_SPEED := 0.44
const MAX_FAR_SCALE := 1.25
const BOUNDS := [0.0,750.0,1650.0,2600.0,3800.0,5400.0]
const FAR := ["far_backstage","far_noir","far_sound","far_storage","far_theater","far_archive","far_machines"]
const MID := ["mid_truss","mid_arch","mid_sound","mid_shelf","mid_theater","mid_archive","mid_pipe"]
const COLORS := [Color("#383440"),Color("#303748"),Color("#2e4045"),Color("#3e3438"),Color("#44323d"),Color("#2d3943"),Color("#293740")]
const ROOMS := [[460.0,860.0,-279.0,-15.0,0],[1170.0,1370.0,-150.0,110.0,1],[1590.0,2300.0,-360.0,30.0,2],[4840.0,5240.0,-225.0,40.0,4],[1260.0,1630.0,300.0,540.0,5],[2830.0,3290.0,300.0,600.0,6]]

static func visible(room: Rect2,camera: float) -> bool:
	return room.end.x>=camera-60.0 and room.position.x<=camera+700.0

static func offset(camera: float,anchor: float,speed: float) -> float:
	return (camera-anchor)*(1.0-speed)

static func clipped_source(dest: Rect2,clip: Rect2,size: Vector2) -> Rect2:
	if dest.size.x<=0.0 or dest.size.y<=0.0:
		return Rect2()
	var area: Rect2 = dest.intersection(clip)
	if not area.has_area():
		return Rect2()
	return Rect2((area.position-dest.position)/dest.size*size,area.size/dest.size*size)

static func draw_clip(canvas: CanvasItem,tex: Texture2D,dest: Rect2,clip: Rect2,tint: Color) -> void:
	if tex==null:
		return
	var area: Rect2 = dest.intersection(clip)
	if not area.has_area():
		return
	var src: Rect2 = clipped_source(dest,clip,tex.get_size())
	canvas.draw_texture_rect_region(tex,area,src,tint,false,true)

static func art_at(canvas: CanvasItem,art,key: String,center: Vector2,height: float,clip: Rect2,tint: Color) -> void:
	var tex: Texture2D = art.textures.get(key) as Texture2D
	if tex==null or height<=0.0:
		return
	var w: float = height*float(tex.get_width())/float(tex.get_height())
	draw_clip(canvas,tex,Rect2(center-Vector2(w*0.5,height),Vector2(w,height)),clip,tint)

# Compute a proportional source window; never enlarge a small source to the entire room height.
static func far_window(room: Rect2,size: Vector2,camera: float) -> Dictionary:
	if size.x<=0.0 or size.y<=0.0:
		return {}
	var h: float = minf(size.y*MAX_FAR_SCALE,room.size.y*0.68)
	var scale: float = h/size.y
	var max_width: float = size.x*scale
	var left: float = maxf(room.position.x,camera-60.0)
	var right: float = minf(room.end.x,camera+700.0)
	if right<=left:
		return {}
	var width: float = right-left
	# A wider-than-screen source is required for the authored panorama. If a
	# narrow texture is substituted, center a single panel rather than tile it.
	width=minf(width,max_width)
	var mid: float = (camera-room.position.x)*FAR_SPEED+left-camera
	var sx: float = clampf(mid+100.0,0.0,maxf(0.0,max_width-width))
	return {"dest":Rect2(left,room.end.y-h,width,h),"src":Rect2(sx/scale,0,width/scale,size.y),"scale":scale}

static func room_background(canvas: CanvasItem,art,room: Rect2,index: int,camera: float,clock: float) -> void:
	if not visible(room,camera):
		return
	var base: Color = COLORS[index]
	# Architecture replaces earlier wall renderers. Upper band is a real
	# architectural zone, not a second opaque picture over the distant mural.
	var clip: Rect2 = room.intersection(Rect2(camera-60.0,room.position.y,760.0,room.size.y))
	if not clip.has_area():
		return
	canvas.draw_rect(clip,base.darkened(0.18))
	var tex: Texture2D = art.textures.get(FAR[index]) as Texture2D
	if tex==null:
		return
	var window: Dictionary = far_window(room,tex.get_size(),camera)
	if window.is_empty():
		return
	var mural: Rect2 = window["dest"]
	canvas.draw_texture_rect_region(tex,mural,window["src"],Color(0.79,0.77,0.82),false,true)
	var top: float = room.position.y
	var seam: float = mural.position.y
	var upper := Rect2(room.position.x,top,room.size.x,maxf(0.0,seam-top))
	var upper_clip: Rect2 = upper.intersection(clip)
	if upper_clip.has_area():
		# Four horizontal bands of muted wall material, no stretched PNG.
		for i in range(4):
			var band_y: float = top+upper.size.y*float(i)/4.0
			canvas.draw_rect(Rect2(upper_clip.position.x,band_y,upper_clip.size.x,upper.size.y/4.0+0.5),base.lightened(float(i)*0.035))
		# Structural framing drifts at the intermediate rate; repeat simple beams,
		# not whole rooms, to retain clarity and avoid duplicated equipment.
		var origin: float = room.position.x+offset(camera,room.position.x,MID_SPEED)
		var first: int = floori((upper_clip.position.x-origin)/180.0)
		var last: int = ceili((upper_clip.end.x-origin)/180.0)
		for i in range(first,last+1):
			var x: float = origin+float(i)*180.0
			var post: Rect2 = Rect2(x,top,8,upper.size.y).intersection(upper_clip)
			if post.has_area():
				canvas.draw_rect(post,base.darkened(0.36))
				var rim: Rect2 = Rect2(x+2,top,1,upper.size.y).intersection(upper_clip)
				if rim.has_area():
					canvas.draw_rect(rim,Color(0.66,0.56,0.47,0.25))
		# Single curated mid-layer feature per room. The alpha arches and trusses
		# preserve their openings; opaque sound/archive inserts occupy their own bay.
		var count: int = maxi(1,floori(room.size.x/280.0))
		var slot: float = room.size.x/float(count)
		var shift: float = offset(camera,room.get_center().x-320.0,MID_SPEED)
		if count==1:
			shift=clampf(shift,-room.size.x*0.18,room.size.x*0.18)
		for j in range(count):
			var key: String = MID[index]
			if j%3==1:
				key="mid_theater" if index==4 else "mid_column"
			elif j%3==2 and index<5:
				key="mid_truss" if index!=4 else "mid_theater"
			var detail: Texture2D = art.textures.get(key) as Texture2D
			if detail==null:
				continue
			var h: float = minf(minf(upper.size.y-20.0,112.0),(slot-18.0)*float(detail.get_height())/float(detail.get_width()))
			var middle_x: float = room.position.x+slot*(float(j)+0.5)+shift
			if h>12.0:
				art_at(canvas,art,key,Vector2(middle_x,seam-3.0),h,upper_clip,Color(0.78,0.75,0.76))
		# Near layer only in the ceiling strip, outside the intermediate insert.
		var near_x: float = room.position.x+offset(camera,room.position.x,NEAR_SPEED)
		var near_clip := Rect2(upper_clip.position.x,top,upper_clip.size.x,minf(19.0,upper.size.y))
		var rig: Texture2D = art.textures.get("near_rig") as Texture2D
		if rig!=null:
			var rig_width: float = 18.0*float(rig.get_width())/float(rig.get_height())
			var first_rig: int = floori((near_clip.position.x-near_x)/rig_width)
			var last_rig: int = ceili((near_clip.end.x-near_x)/rig_width)
			for i in range(first_rig,last_rig):
				draw_clip(canvas,rig,Rect2(near_x+float(i)*rig_width,top,rig_width,18.0),near_clip,Color(0.78,0.72,0.70))
		# Subtle lip at the boundary, deliberately dimmer than walkable surfaces.
		canvas.draw_rect(Rect2(upper_clip.position.x,seam-3,upper_clip.size.x,3),base.darkened(0.38))
	# Near scenic details at sparse, room-relative niches in the backdrop.
	# Clip to the room so no object crosses an adjoining set.
	var niche_x: float = room.position.x+90.0+offset(camera,room.position.x,NEAR_SPEED)
	var key: String = ["near_camera","near_chain","near_grille","near_case","near_curtain","near_case","near_grille"][index]
	var niche_height: float = minf(44.0,mural.size.y*0.3)
	var hanging: bool = key=="near_chain" or key=="near_curtain" or key=="near_grille"
	var niche_y: float = seam+niche_height if hanging else room.end.y-2.0
	var niche_clip: Rect2 = Rect2(clip.position.x,seam,clip.size.x,mural.size.y)
	art_at(canvas,art,key,Vector2(niche_x,niche_y),niche_height,niche_clip,Color(0.74,0.71,0.74))
	# Atmospheric sprites have transparent, feathered edges and remain behind actors.
	var fx: String = "fx_haze" if index>=5 else ("fx_cool" if index==1 or index==2 else "fx_warm")
	var fx_x: float = room.position.x+room.size.x*0.75+offset(camera,room.position.x,NEAR_SPEED)
	var fx_alpha: float = 0.26+0.035*sin(clock*0.7+float(index))
	art_at(canvas,art,fx,Vector2(fx_x,room.end.y-10.0),minf(92.0,mural.size.y),clip,Color(1.0,1.0,1.0,fx_alpha))
	# Side boundaries remain fixed in the world, not in the parallax layer.
	for x in [room.position.x,room.end.x-5.0]:
		var frame: Rect2 = Rect2(x,top,5,room.size.y).intersection(clip)
		if frame.has_area():
			canvas.draw_rect(frame,base.darkened(0.38))

static func background(canvas: CanvasItem,art,camera: float,clock: float) -> void:
	canvas.draw_rect(Rect2(camera-300.0,-360.0,1300.0,1080.0),Color("#252633"))
	for i in range(5):
		room_background(canvas,art,Rect2(BOUNDS[i],15.0,BOUNDS[i+1]-BOUNDS[i],285.0),i,camera,clock)
	# Upper rooms replace the underlying backdrop in their own rectangle;
	# lower rooms remain separate from the main lane.
	for room in ROOMS:
		room_background(canvas,art,Rect2(float(room[0]),float(room[2]),float(room[1])-float(room[0]),float(room[3])-float(room[2])),int(room[4]),camera,clock)
	# Keep mission clues and puzzle wiring visible over the decorative backdrop.
	if visible(Rect2(1260,300,370,240),camera):
		canvas.draw_rect(Rect2(1360,335,180,20),Color("#342f3a"))
		canvas.draw_string(ThemeDB.fallback_font,Vector2(1360,349),"DEPÓSITO DE FILMES",HORIZONTAL_ALIGNMENT_CENTER,180,10,Color("#e0c5a0"))
		canvas.draw_line(Vector2(1458,534),Vector2(1458,510),Color("#a18362"),2)
		canvas.draw_line(Vector2(1458,510),Vector2(1480,510),Color("#a18362"),2)
	if visible(Rect2(1590,-360,710,390),camera):
		canvas.draw_rect(Rect2(1850,-210,190,21),Color("#302936"))
		canvas.draw_string(ThemeDB.fallback_font,Vector2(1850,-195),"CABINE DE ILUMINAÇÃO",HORIZONTAL_ALIGNMENT_CENTER,190,11,Color("#e4c49b"))
	if visible(Rect2(2830,300,460,300),camera):
		canvas.draw_rect(Rect2(2960,345,190,22),Color("#302936"))
		canvas.draw_string(ThemeDB.fallback_font,Vector2(2960,360),"SUBSOLO • MECANISMOS",HORIZONTAL_ALIGNMENT_CENTER,190,11,Color("#e4c49b"))
