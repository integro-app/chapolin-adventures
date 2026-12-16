extends RefCounted
# CA-F02-BUNDLED-SCENERY-001. Self-contained fallback composition candidate.
# Existing native raster layers, no full concept image, no new external pack.
const Safe=preload("res://scripts/safe_texture.gd")
const Detail=preload("res://scripts/f02_details.gd")
const Env=preload("res://scripts/f02_environment.gd")
const ROOT:="res://assets/art/reference_001/"
const BOUNDS:=[0.0,750.0,1650.0,2600.0,3800.0,5400.0]
const WALL:=[Color("#40363f"),Color("#3f354b"),Color("#2d4054"),Color("#3d4145"),Color("#47323f")]
const RIM:=[Color("#8b7059"),Color("#857489"),Color("#718ba0"),Color("#8e8169"),Color("#9b6d69")]
var far: Texture2D
var mid: Texture2D
var ready:=false
var attempted:=false

func prepare() -> void:
	if attempted:
		return
	attempted=true
	far=Safe.load_texture(ROOT+"studio_far.png")
	mid=Safe.load_texture(ROOT+"studio_mid.png")
	ready=far!=null and far.get_size()==Vector2(1536,512)
	if mid!=null and mid.get_size()!=Vector2(1536,512):
		mid=null

func active(master_ready: bool,reference_mode: bool,external_ready: bool) -> bool:
	return ready and not reference_mode and not master_ready and not external_ready

static func window(camera_x: float,camera_y: float,speed: float) -> Rect2:
	return Rect2(roundf(clampf(camera_x*speed,0.0,896.0)),roundf(clampf(76.0+camera_y*clampf(speed,0.0,1.0),0.0,152.0)),640,360)

static func pilot_weight(x: float) -> float:
	# Only the cinema/sound transition uses the experimental intermediate mural.
	# No repetition of its recognizable features across the five acts.
	return smoothstep(660.0,950.0,x)*(1.0-smoothstep(2200.0,2510.0,x))

func draw_far(canvas: CanvasItem,camera_x: float,camera_y: float) -> void:
	canvas.draw_set_transform(Vector2.ZERO,0.0,Vector2.ONE)
	canvas.draw_texture_rect_region(far,Rect2(0,0,640,360),window(camera_x,camera_y,0.12),Color(0.72,0.76,0.85),false,true)
	if mid!=null:
		var weight: float=pilot_weight(camera_x+320.0)
		if weight>0.0:
			canvas.draw_texture_rect_region(mid,Rect2(0,0,640,360),window(camera_x-650.0,camera_y,0.26),Color(0.70,0.67,0.73,weight*0.76),false,true)

static func panel(canvas: CanvasItem,r: Rect2,base: Color,rim: Color,kind: int,variant: int) -> void:
	# Recessed sections, subdued lines; never a physical platform.
	canvas.draw_rect(r,Color(0.07,0.08,0.13,0.34))
	canvas.draw_rect(r.grow(-3),Color(base.r,base.g,base.b,0.45))
	canvas.draw_rect(Rect2(r.position,Vector2(3,r.size.y)),rim.darkened(0.44))
	canvas.draw_rect(Rect2(r.position+Vector2(3,0),Vector2(1,r.size.y)),rim.darkened(0.22))
	canvas.draw_rect(Rect2(r.end.x-3,r.position.y,3,r.size.y),rim.darkened(0.55))
	var c: Vector2=r.get_center()
	match kind:
		0:
			# Dressing room woodwork and frosted transoms.
			for i in range(2):
				var v:=Rect2(r.position+Vector2(15+float(i)*(r.size.x-23)*0.5,19),Vector2(maxf(8.0,(r.size.x-38)*0.5),57.0))
				canvas.draw_rect(v,rim.darkened(0.65))
				canvas.draw_rect(v.grow(-3),Color("#424956"))
				canvas.draw_rect(Rect2(v.position+Vector2(4,4),Vector2(v.size.x-8,2)),Color("#626574"))
		1:
			# Film archive: recessed shelf with non-collectible dark cans.
			for row in range(2):
				var y: float=r.position.y+58+float(row)*48
				canvas.draw_rect(Rect2(r.position.x+11,y-34,r.size.x-22,35),Color("#282735"))
				for col in range(4):
					var x: float=r.position.x+17+float(col)*maxf(9.0,(r.size.x-42)/4.0)
					canvas.draw_rect(Rect2(x,y-25,12,24),Color("#555363"))
					canvas.draw_rect(Rect2(x+2,y-22,8,2),Color("#77717c"))
				canvas.draw_rect(Rect2(r.position.x+11,y,r.size.x-22,3),rim.darkened(0.46))
		2:
			# Acoustic absorbers, separated from interactable powered meters.
			for i in range(5):
				var x: float=r.position.x+14+float(i)*maxf(8.0,(r.size.x-34)/5.0)
				canvas.draw_rect(Rect2(x,r.position.y+24,5,r.size.y-48),Color("#253444"))
				canvas.draw_rect(Rect2(x+1,r.position.y+24,1,r.size.y-48),Color("#526575"))
		3:
			# Scenic storage: X braces recessed into a tall dark panel.
			canvas.draw_line(r.position+Vector2(10,14),r.end-Vector2(10,14),rim.darkened(0.45),4)
			canvas.draw_line(Vector2(r.end.x-10,r.position.y+14),Vector2(r.position.x+10,r.end.y-14),rim.darkened(0.45),4)
		4:
			# Theater folds and warm brass mounting points.
			for i in range(7):
				var x: float=r.position.x+5+float(i)*maxf(3.0,(r.size.x-10)/7.0)
				canvas.draw_rect(Rect2(x,r.position.y+5,4,r.size.y-10),Color("#553b4c"))
				canvas.draw_rect(Rect2(x+1,r.position.y+5,1,r.size.y-10),Color("#765060"))
			canvas.draw_rect(Rect2(c.x-9,c.y-2,18,4),rim.darkened(0.18))
	if variant%3==0:
		canvas.draw_rect(Rect2(c.x-6,r.position.y+7,12,3),rim.darkened(0.3))

func draw_architecture(canvas: CanvasItem,camera: Vector2,clock: float,hd,projector_on: bool) -> void:
	# All sectors receive different modular architecture, native logical scale.
	for sector in range(5):
		var left: float=BOUNDS[sector]
		var right: float=BOUNDS[sector+1]
		var world:=Rect2(left,-360,right-left,1080)
		if not Detail.visible(world,camera.x,camera.y):
			continue
		var tint: Color=WALL[sector]
		var rim: Color=RIM[sector]
		var x0: int=maxi(0,floori((camera.x-240.0-left)/160.0))
		var x1: int=mini(ceili((right-left)/160.0),ceili((camera.x+880.0-left)/160.0))
		for bay in range(x0,x1):
			var x: float=left+float(bay)*160.0
			var w: float=minf(160.0,right-x)
			for level in [-300.0,0.0,300.0]:
				var band:=Rect2(x,float(level),w,300)
				if not Detail.visible(band,camera.x,camera.y):
					continue
				var lower: bool=float(level)>=300.0
				# Interior depth remains visible in the upper galleries and basements.
				var wall_tint: Color=tint.darkened(0.25) if lower else tint
				canvas.draw_rect(band,Color(wall_tint.r,wall_tint.g,wall_tint.b,0.40))
				if w>38.0:
					panel(canvas,Rect2(x+13,float(level)+35,w-26,220),wall_tint,rim.darkened(0.2) if lower else rim,3 if lower else sector,bay)
				# Pillars span exactly the architectural bay; no bright false ledge.
				canvas.draw_rect(Rect2(x,float(level),9,300),rim.darkened(0.65))
				canvas.draw_rect(Rect2(x+2,float(level),2,300),rim.darkened(0.38))
				for yy in [float(level)+8,float(level)+285]:
					canvas.draw_rect(Rect2(x,yy,9,4),rim.darkened(0.48))
		# Portals at act transitions visually mark the change of set.
		if sector>0 and Detail.visible(Rect2(left-11,-300,22,900),camera.x,camera.y):
			canvas.draw_rect(Rect2(left-10,-300,20,900),Color("#282632"))
			canvas.draw_rect(Rect2(left-8,-300,2,900),rim.darkened(0.20))
			canvas.draw_rect(Rect2(left+7,-300,2,900),rim.darkened(0.52))
	# Existing narrative props are retained instead of replacing them with mockups.
	Env._draw_story_props(canvas,camera.x,clock,hd,projector_on)
