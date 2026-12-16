extends RefCounted
# F02 only: visual dressing, anchored to the existing collision geometry.
const MAX_SHADOW_DROP := 112.0
const BAYS := [Vector3(1260,1630,540),Vector3(2830,3290,600)]
const PORTALS := [750.0,1650.0,2600.0,3800.0]
const PALETTE := [Color("#c5a276"),Color("#baa28c"),Color("#a3b4c5"),Color("#bba07c"),Color("#d6ae83")]

static func sector(x: float) -> int:
	if x<750.0:
		return 0
	if x<1650.0:
		return 1
	if x<2600.0:
		return 2
	if x<3800.0:
		return 3
	return 4

static func visible(rect: Rect2,camera: float,camera_y: float) -> bool:
	# Deliberately generous margins for camera shake and zoom transitions.
	return rect.intersects(Rect2(camera-240.0,camera_y-180.0,1120.0,720.0))

static func shadow_surface(feet: Vector2,groups: Array) -> Rect2:
	var best := Rect2()
	var nearest: float = MAX_SHADOW_DROP+1.0
	for group in groups:
		for surface in group:
			if feet.x<surface.position.x or feet.x>surface.end.x:
				continue
			var distance: float = surface.position.y-feet.y
			if distance>=-1.0 and distance<nearest:
				nearest=distance
				best=surface
	return best

static func shadow_rect(feet: Vector2,surface: Rect2,width: float) -> Rect2:
	if surface.size.x<=0.0 or feet.x<surface.position.x or feet.x>surface.end.x:
		return Rect2()
	var height: float = maxf(0.0,surface.position.y-feet.y)
	if height>MAX_SHADOW_DROP or surface.position.y<feet.y-1.0:
		return Rect2()
	var half: float = maxf(0.0,width)*0.5*(1.0+height/180.0)
	var left: float = maxf(surface.position.x,feet.x-half)
	var right: float = minf(surface.end.x,feet.x+half)
	return Rect2(left,surface.position.y,maxf(0.0,right-left),minf(6.0,surface.size.y))

# Each band is centered on the actor BEFORE clipping, never re-centered
# on a narrow ledge. The central contact stays at the true foot position.
static func shadow_band(feet: Vector2,surface: Rect2,width: float,band: int) -> Rect2:
	if band<0 or band>=4 or width<=0.0:
		return Rect2()
	var footprint: Rect2=shadow_rect(feet,surface,width)
	if not footprint.has_area():
		return Rect2()
	var drop: float=maxf(0.0,surface.position.y-feet.y)
	var half: float=width*0.5*(1.0+drop/180.0)*(1.0-float(band)*0.20)
	var left: float=maxf(surface.position.x,feet.x-half)
	var right: float=minf(surface.end.x,feet.x+half)
	return Rect2(left,surface.position.y,maxf(0.0,right-left),footprint.size.y*(1.0-float(band)*0.22))

static func shadow_with_pads(feet: Vector2,groups: Array,pads: Array) -> Rect2:
	var best: Rect2=shadow_surface(feet,groups)
	for pad in pads:
		var surface: Rect2=pad["rect"]
		if not shadow_rect(feet,surface,1.0).has_area():
			continue
		if not best.has_area() or surface.position.y<best.position.y:
			best=surface
	return best

static func contact(canvas: CanvasItem,feet: Vector2,surface: Rect2,width: float) -> void:
	var footprint: Rect2 = shadow_rect(feet,surface,width)
	if footprint.size.x<1.0 or footprint.size.y<=0.0:
		return
	var fade: float = 1.0-clampf((surface.position.y-feet.y)/MAX_SHADOW_DROP,0.0,1.0)
	# A soft penumbra with a denser core; no filters or texture allocation.
	for i in range(4):
		var band: Rect2=shadow_band(feet,surface,width,i)
		if band.has_area():
			canvas.draw_rect(band,Color(0.055,0.035,0.075,(0.10+float(i)*0.025)*fade))

# The existing tiles remain the base art. Only the exact solid lip and
# underside receive a restrained material bevel, clipped to the viewport.
static func finish_surface(canvas: CanvasItem,surface: Rect2,is_floor: bool,camera: float,camera_y: float) -> void:
	if not visible(surface,camera,camera_y):
		return
	var left: float=maxf(surface.position.x,camera-240.0)
	var right: float=minf(surface.end.x,camera+880.0)
	if right<=left or surface.size.y<4.0:
		return
	var tint: Color=PALETTE[sector(surface.get_center().x)]
	if surface.position.y>300.0:
		tint=Color("#9eaab2")
	var y: float=surface.position.y
	canvas.draw_rect(Rect2(left,y,right-left,1.0),Color(tint.r,tint.g,tint.b,0.85))
	canvas.draw_rect(Rect2(left,y+1.0,right-left,1.0),Color(0.08,0.05,0.09,0.18))
	var depth: float=minf(surface.size.y-2.0,19.0 if is_floor else surface.size.y-2.0)
	canvas.draw_rect(Rect2(left,y+depth,right-left,2.0),Color(0.08,0.055,0.09,0.21))
	if not is_floor:
		canvas.draw_rect(Rect2(left,y+surface.size.y-1.0,right-left,1.0),Color(0.09,0.065,0.10,0.42))

static func trim(canvas: CanvasItem,surface: Rect2,is_floor: bool,camera: float,camera_y: float,clock: float) -> void:
	if not visible(surface,camera,camera_y):
		return
	var l: float = maxf(surface.position.x,camera-220.0)
	var r: float = minf(surface.end.x,camera+860.0)
	if r<=l:
		return
	var y: float = surface.position.y
	var tint: Color = PALETTE[sector(surface.get_center().x)]
	if y>300.0:
		tint=Color("#9eaab2")
	# Upper lip remains exactly the walkable edge; bevels stay within the deck.
	canvas.draw_rect(Rect2(l,y,r-l,1),Color(tint.r,tint.g,tint.b,0.56))
	canvas.draw_rect(Rect2(l,y+2,r-l,2),Color(0.10,0.07,0.11,0.22))
	var depth: float = minf(surface.size.y-2.0,14.0 if is_floor else 12.0)
	if depth>5.0:
		canvas.draw_rect(Rect2(l,y+depth,r-l,2),Color(0.10,0.06,0.10,0.35))
	var first: int = maxi(0,ceili((l-surface.position.x-12.0)/76.0))
	var last: int = mini(ceili(surface.size.x/76.0),ceili((r-surface.position.x)/76.0))
	for i in range(first,last):
		var x: float = surface.position.x+12.0+float(i)*76.0
		if x+4.0>=surface.end.x:
			continue
		canvas.draw_rect(Rect2(x,y+5,3,3),Color("#4e4248"))
		canvas.draw_rect(Rect2(x,y+5,2,1),Color(tint.r,tint.g,tint.b,0.72))
	# Very subtle reflected light, anchored to material rather than the screen.
	for i in range(2):
		var center: float = surface.position.x+surface.size.x*(0.28+float(i)*0.44)
		var left: float = maxf(l,center-23.0)
		var right: float = minf(r,center+23.0)
		if right>left:
			var alpha: float = 0.14+0.025*sin(clock*0.8+center*0.02)
			canvas.draw_rect(Rect2(left,y+1,right-left,1),Color(tint.r,tint.g,tint.b,alpha))

static func draw_portals(canvas: CanvasItem,art,camera: float,camera_y: float) -> void:
	for i in range(PORTALS.size()):
		var x: float = PORTALS[i]
		var frame := Rect2(x-50,-5,100,230)
		if not visible(frame,camera,camera_y):
			continue
		# Recessed scenic wings, strictly behind the functional stage.
		canvas.draw_rect(Rect2(x-48,8,96,214),Color(0.12,0.09,0.15,0.44))
		if not art.piece(canvas,"cin_truss",Rect2(x-51,0,102,22),Color(0.65,0.59,0.63)):
			canvas.draw_rect(Rect2(x-51,0,102,14),Color("#665461"))
		for side in [-1.0,1.0]:
			var xx: float = x+side*44.0
			if not art.piece(canvas,"cin_wood_beam",Rect2(xx-5,12,10,208),Color(0.63,0.55,0.57)):
				canvas.draw_rect(Rect2(xx-4,12,8,208),Color("#54444f"))
			canvas.draw_line(Vector2(xx+3,14),Vector2(xx+3,220),Color(0.74,0.60,0.49,0.25),1)
		# Small numbered studio plaque; not a gate or new interaction.
		canvas.draw_rect(Rect2(x-15,25,30,15),Color("#352d39"))
		canvas.draw_string(ThemeDB.fallback_font,Vector2(x-15,36),"%02d" % (i+2),HORIZONTAL_ALIGNMENT_CENTER,30,9,Color("#c6ad8b"))

static func draw_depth(canvas: CanvasItem,art,camera: float,camera_y: float,clock: float) -> void:
	for bay in BAYS:
		var l: float = bay.x
		var r: float = bay.y
		var bottom: float = bay.z
		if not visible(Rect2(l,300,r-l,bottom-300),camera,camera_y):
			continue
		# Layered lateral occlusion and a cool service wall, no global dark filter.
		for side in [0,1]:
			for i in range(4):
				var x: float = l+float(i)*8.0 if side==0 else r-float(i+1)*8.0
				canvas.draw_rect(Rect2(x,301,8,bottom-301),Color(0.09,0.075,0.12,0.27-float(i)*0.055))
		for i in range(3):
			var x: float = l+(r-l)*(0.22+float(i)*0.28)
			# Service conduits and recessed hardware. All behind gameplay.
			canvas.draw_line(Vector2(x,311),Vector2(x,bottom-18),Color("#57535d"),2)
			canvas.draw_line(Vector2(x+2,312),Vector2(x+2,bottom-18),Color(0.70,0.65,0.57,0.19),1)
			for k in range(3):
				var yy: float = lerpf(330.0,bottom-36.0,float(k)/2.0)
				canvas.draw_rect(Rect2(x-3,yy,8,3),Color("#77707a"))
		var lamp_x: float = (l+r)*0.5
		var lamp_y: float = 322.0
		var glow: float = 0.045+sin(clock*0.7+l)*0.008
		canvas.draw_colored_polygon(PackedVector2Array([Vector2(lamp_x-5,lamp_y),Vector2(lamp_x+5,lamp_y),Vector2(lamp_x+82,bottom),Vector2(lamp_x-82,bottom)]),Color(0.62,0.76,0.93,glow))
		if not art.piece(canvas,"cin_stage_lamp",Rect2(lamp_x-13,lamp_y-19,26,23),Color(0.67,0.73,0.80)):
			canvas.draw_rect(Rect2(lamp_x-10,lamp_y-5,20,5),Color("#a0a8b7"))
		for j in range(3):
			var xx: float = l+42.0+float(j)*(r-l-84.0)/2.0
			canvas.draw_line(Vector2(xx,bottom-8),Vector2(xx+15,bottom-8),Color(0.52,0.64,0.72,0.30),1)

static func machine_glint(canvas: CanvasItem,rect: Rect2,clock: float) -> void:
	var u: float = fposmod(clock*0.22+rect.position.x*0.002,1.0)
	var x: float = rect.position.x+5.0+u*maxf(0.0,rect.size.x-16.0)
	canvas.draw_line(Vector2(x,rect.position.y+3),Vector2(minf(x+9.0,rect.end.x-2.0),rect.position.y+3),Color(1.0,0.86,0.65,0.34),1.0)
