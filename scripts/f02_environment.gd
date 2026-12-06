extends RefCounted
const Scale = preload("res://scripts/character_scale.gd")
const Living = preload("res://scripts/f02_living.gd")
const LiveArt = preload("res://scripts/f02_live_art.gd")
const Scenic = preload("res://scripts/f02_scenic.gd")
const Depth = preload("res://scripts/f02_depth.gd")
const Cast = preload("res://scripts/tutorial_cast.gd")
const BOUNDS := [0.0,750.0,1650.0,2600.0,3800.0,5400.0]
const LABELS := ["RECEPÇÃO","CINEMA MUDO","SALA DE SOM","GALPÃO DE CENÁRIOS","ÚLTIMA SESSÃO"]
const WALLS := ["wall_ochre","wall_purple","wall_blue","wall_green","wall_rose"]
const TINTS := [Color("#8b7770"),Color("#776a72"),Color("#657789"),Color("#80735d"),Color("#875e61")]
const GUESTS := [["gordo","edgar_vivar",1000.0],["magro","chapolin",1110.0],["pantera","ramon_valdes",1700.0],["professor_aloprado","carlos_villagran",2600.0],["frankenstein","ruben_aguirre",3445.0]]
const GAG_GROUPS := [1055.0,1700.0,2600.0,3445.0]
var gag_group := -1
var gag_start := 0.0
var armed: Array[bool] = [true,true,true,true]

func reset() -> void:
	gag_group = -1
	armed.fill(true)

func update(hero_x: float, clock: float) -> void:
	if gag_group>=0 and clock-gag_start>=2.4:
		gag_group=-1
	for i in range(GAG_GROUPS.size()):
		var distance: float = absf(hero_x-float(GAG_GROUPS[i]))
		if distance>155.0:
			armed[i]=true
		if distance<=95.0 and armed[i] and gag_group<0:
			armed[i]=false
			gag_group=i
			gag_start=clock
			break

static func visible(x: float, width: float, camera: float) -> bool:
	return x+width>=camera-240.0 and x<=camera+880.0

static func label_at(canvas: CanvasItem, text: String, x: float, y: float, width: float) -> void:
	canvas.draw_rect(Rect2(x,y,width,22),Color("#322936"))
	canvas.draw_rect(Rect2(x+2,y+2,width-4,18),Color("#6e5142"))
	canvas.draw_string(ThemeDB.fallback_font,Vector2(x,y+15),text,HORIZONTAL_ALIGNMENT_CENTER,width,12,Color("#f0d4a5"))

static func background(canvas: CanvasItem, art, camera: float, clock: float, hd, projector_on: bool=false) -> void:
	if hd!=null and hd.depth_ready:
		Depth.background(canvas,hd,camera,clock)
		_draw_story_props(canvas,camera,clock,hd,projector_on)
		return
	if hd!=null and hd.scenic_ready:
		Scenic.background(canvas,hd,camera)
		_draw_story_props(canvas,camera,clock,hd,projector_on)
		return
	if hd!=null and hd.cinematic_ready:
		hd.draw_cinematic_background(canvas,camera,clock)
		# Preserve the piano, comic safe and final screen in the old scene below.
		_draw_story_props(canvas,camera,clock,hd,projector_on)
		return
	# Interior modular bays, not a repeat of the cardboard street.
	canvas.draw_rect(Rect2(camera-850,-360,2350,800),Color("#252839"))
	for i in range(BOUNDS.size()-1):
		var left: float = BOUNDS[i]
		var right: float = BOUNDS[i+1]
		if not visible(left,right-left,camera):
			continue
		var first: int = maxi(0,floori((camera-240-left)/180.0))
		var last: int = mini(ceili((right-left)/180.0),ceili((camera+880-left)/180.0))
		for j in range(first,last):
			var x: float = left+float(j)*180.0
			var w: float = minf(180.0,right-x)
			canvas.draw_rect(Rect2(x,25,w,275),TINTS[i].darkened(0.35))
			if art.ready:
				art.piece(canvas,WALLS[i],Rect2(x,32,w,268),TINTS[i].lightened(0.25))
			canvas.draw_rect(Rect2(x,32,8,268),Color("#443945"))
			canvas.draw_rect(Rect2(x+8,32,3,268),Color("#93765e"))
			canvas.draw_rect(Rect2(x+14,52,w-22,3),Color("#a48a6e"))
			canvas.draw_rect(Rect2(x+14,256,w-22,4),Color("#554451"))
			for k in range(3):
				canvas.draw_rect(Rect2(x+20+float(k)*48,275,22,4),Color("#51414a"))
			if j%2==0 and w>=140:
				var poster := Rect2(x+48,85,82,112)
				canvas.draw_rect(poster,Color("#332b38"))
				canvas.draw_rect(poster.grow(-5),TINTS[i].darkened(0.05))
				canvas.draw_rect(Rect2(poster.position+Vector2(9,9),Vector2(64,13)),Color("#c5a478"))
				canvas.draw_circle(poster.position+Vector2(41,49),22,Color("#483b4b"))
				canvas.draw_rect(Rect2(poster.position+Vector2(16,83),Vector2(50,4)),Color("#e0c4a2"))
				canvas.draw_rect(Rect2(poster.position+Vector2(22,91),Vector2(38,3)),Color("#ad8d71"))
		canvas.draw_rect(Rect2(left,28,right-left,14),Color("#483b47"))
		if visible(left+20,220,camera):
			label_at(canvas,LABELS[i],left+20,54,220)
	if hd!=null:
		hd.draw_bays(canvas,camera,clock)
	# Fixed rig and hanging cables, bounded by viewport.
	for i in range(maxi(0,floori((camera-220)/180)),mini(31,ceili((camera+860)/180))):
		var x: float = float(i)*180.0
		canvas.draw_rect(Rect2(x,20,180,7),Color("#53414a"))
		canvas.draw_line(Vector2(x,27),Vector2(x+90,9),Color("#97775f"),2)
		canvas.draw_line(Vector2(x+90,9),Vector2(x+180,27),Color("#97775f"),2)
		canvas.draw_rect(Rect2(x+83,26,14,12),Color("#302d3a"))
		canvas.draw_rect(Rect2(x+85,36,10,3),Color("#d6ad72"))
		canvas.draw_colored_polygon(PackedVector2Array([Vector2(x+85,39),Vector2(x+95,39),Vector2(x+155,292),Vector2(x+25,292)]),Color(1,0.79,0.48,0.035))
	for i in range(BOUNDS.size()-1):
		var left: float = BOUNDS[i]
		if visible(left+20,220,camera):
			label_at(canvas,LABELS[i],left+20,54,220)
	# Set dressing using existing HD camera, carts, curtains and crates.
	if art.ready:
		for p in [[430,"camera",86],[630,"case",42],[900,"camera_small",74],[1430,"cart",56],[1680,"spotlight",82],[2530,"case_medium",42],[2690,"table",70],[2950,"cardboard_stack",65],[3420,"spotlight_front",74],[3820,"curtain_l",245],[4100,"handcart",60],[4810,"curtain_r",245],[5110,"spotlight",82]]:
			if visible(float(p[0])-100,200,camera):
				art.at_feet(canvas,String(p[1]),float(p[0]),300.0,float(p[2]))
	_draw_story_props(canvas,camera,clock,hd,projector_on)

static func _draw_story_props(canvas: CanvasItem,camera: float,clock: float,hd,projector_on: bool) -> void:
	# Art-specific props: cofre, piano, projector, movie sets, rain, screen.
	if (hd==null or not hd.depth_ready) and visible(970,210,camera):
		var safe := Rect2(1050,221,48,79)
		canvas.draw_rect(safe,Color("#353340"))
		canvas.draw_rect(safe.grow(-4),Color("#66616a"))
		canvas.draw_rect(safe.grow(-9),Color("#484650"))
		canvas.draw_arc(safe.get_center(),11,0,TAU,20,Color("#d3ac76"),3)
		canvas.draw_line(safe.get_center()-Vector2(11,0),safe.get_center()+Vector2(11,0),Color("#c49d72"),2)
	if (hd==null or not hd.depth_ready) and visible(1890,280,camera):
		canvas.draw_rect(Rect2(1870,218,280,42),Color("#42303a"))
		canvas.draw_rect(Rect2(1876,224,268,19),Color("#714c40"))
		for j in range(21):
			canvas.draw_rect(Rect2(1880+float(j)*12,242,10,15),Color("#e7d6bd"))
			if j%3!=2:
				canvas.draw_rect(Rect2(1887+float(j)*12,242,6,9),Color("#282534"))
		canvas.draw_rect(Rect2(1885,260,12,40),Color("#4f3940"))
		canvas.draw_rect(Rect2(2123,260,12,40),Color("#4f3940"))
	if (hd==null or not hd.depth_ready) and visible(2900,480,camera):
		for j in range(2):
			var x: float = 2940+float(j)*235
			canvas.draw_rect(Rect2(x,145,116,137),Color("#62464a"))
			canvas.draw_colored_polygon(PackedVector2Array([Vector2(x-10,145),Vector2(x+58,106),Vector2(x+126,145)]),Color("#917457"))
			canvas.draw_rect(Rect2(x+40,195,37,87),Color("#39303a"))
			canvas.draw_rect(Rect2(x-8,281,132,8),Color("#58444b"))
			canvas.draw_circle(Vector2(x+13,292),7,Color("#35323b"))
			canvas.draw_circle(Vector2(x+101,292),7,Color("#35323b"))
	if (hd==null or not hd.depth_ready) and visible(3880,470,camera):
		for j in range(24):
			var x: float = 3900.0+float(j)*18
			var y: float = 76.0+fposmod(clock*95.0+float(j*41),192.0)
			canvas.draw_line(Vector2(x,y),Vector2(x-3,y+9),Color(0.7,0.82,0.92,0.37),1)
	if visible(4790,450,camera):
		canvas.draw_rect(Rect2(4880,73,265,133),Color("#352c38"))
		canvas.draw_rect(Rect2(4885,78,255,123),Color("#b9ac98"))
		canvas.draw_rect(Rect2(4892,86,241,107),Color("#d8ccb5") if projector_on else Color("#817b79"))
		canvas.draw_string(ThemeDB.fallback_font,Vector2(4892,141),"A ÚLTIMA SESSÃO",HORIZONTAL_ALIGNMENT_CENTER,241,15,Color("#6b5b59"))
		Living.draw_projector(canvas,hd,clock,projector_on)
		LiveArt.draw_screen(canvas,Rect2(4892,86,241,107),clock,projector_on,true)

func draw_guests(canvas: CanvasItem, cast, camera: float, clock: float, body_height: float) -> void:
	for i in range(GUESTS.size()):
		var guest: Array = GUESTS[i]
		var id: String = guest[0]
		var x: float = guest[2]
		if not visible(x-60,120,camera):
			continue
		if not cast.actors.has(id):
			# No invented replacement face; preserve missing-art visibility.
			canvas.draw_string(ThemeDB.fallback_font,Vector2(x-45,225),id.to_upper(),HORIZONTAL_ALIGNMENT_CENTER,90,9,Color("#e0c4a2"))
			continue
		var actor: Dictionary = cast.actors[id]
		var anims: Dictionary = actor["animations"]
		var group: int = maxi(0,i-1)
		var elapsed: float = clock-gag_start
		var key := "idle"
		if gag_group==group:
			key = "gag" if elapsed<1.2 else "reaction"
			if not anims.has(key):
				key="walk" if anims.has("walk") else "idle"
		var spec: Dictionary = anims[key]
		var tex: Texture2D = spec["tex"]
		var size: Vector2 = spec["size"]
		var anchor: Vector2 = spec["anchor"]
		var scale_factor: float = Scale.calibrated_pixels_for_actor(String(guest[1]),body_height)/float(actor["body_px"])*float(spec["scale"])
		var frame: int = posmod(floori(clock*float(spec["fps"])),8)
		if key in ["gag","reaction"]:
			frame=clampi(floori(fposmod(elapsed,1.2)*float(spec["fps"])),0,7)
		canvas.draw_texture_rect_region(tex,Rect2(Vector2(x,300)-anchor*scale_factor,size*scale_factor),Rect2(Vector2(float(frame)*size.x,0),size),Color.WHITE,false,true)

static func draw_reel(canvas: CanvasItem, pos: Vector2, clock: float, art=null) -> void:
	var center: Vector2 = pos+Vector2(0,roundf(sin(clock*3.0)*3.0))
	if art!=null and art.cinematic_ready and art.piece(canvas,"cin_reel",Rect2(center-Vector2(14,14),Vector2(28,28))):
		canvas.draw_string(ThemeDB.fallback_font,center+Vector2(-23,-21),"FILME",HORIZONTAL_ALIGNMENT_CENTER,46,10,Color("#ffe0a0"))
		return
	canvas.draw_circle(center,14,Color("#453948"))
	canvas.draw_circle(center,12,Color("#d8b479"))
	for i in range(5):
		var angle: float = float(i)*TAU/5.0+clock*0.7
		canvas.draw_circle(center+Vector2(cos(angle),sin(angle))*7.0,3,Color("#61515b"))
	canvas.draw_circle(center,2,Color("#faf0d1"))
	canvas.draw_string(ThemeDB.fallback_font,center+Vector2(-23,-21),"FILME",HORIZONTAL_ALIGNMENT_CENTER,46,10,Color("#ffe0a0"))

static func draw_route_signs(canvas: CanvasItem,camera: float) -> void:
	for sign in [[390.0,260.0,"SUBA NO ELEVADOR"],[1245.0,80.0,"FILME ↑"],[1375.0,188.0,"CARRO / DEPÓSITO"],[1458.0,490.0,"EMPURRE A CAIXA →"],[1795.0,141.0,"CABINE ↑"],[2075.0,-68.0,"REFLETORES"],[2790.0,260.0,"SUBSOLO ↓"],[3075.0,550.0,"ACESSO"],[3250.0,550.0,"RETORNO ↑"],[3790.0,193.0,"PONTE OU CORDA →"],[4620.0,272.0,"NANICOLINA"],[4890.0,260.0,"ESCADAS ↑"],[5050.0,0.0,"FILME FINAL"]]:
		if visible(float(sign[0])-70,140,camera):
			var x: float = float(sign[0])
			var y: float = float(sign[1])
			canvas.draw_rect(Rect2(x-65,y-16,130,19),Color("#342c3b"))
			canvas.draw_rect(Rect2(x-65,y-16,130,1),Color("#b58c5f"))
			canvas.draw_string(ThemeDB.fallback_font,Vector2(x-65,y-3),String(sign[2]),HORIZONTAL_ALIGNMENT_CENTER,130,9,Color("#f3d69e"))

static func draw_rolling_reel(canvas: CanvasItem,c: Vector2,clock: float,index: int) -> void:
	if index==0:
		# Small wheeled safe prop, same collision footprint as the reel.
		canvas.draw_rect(Rect2(c-Vector2(14,14),Vector2(28,24)),Color("#403642"))
		canvas.draw_rect(Rect2(c-Vector2(11,11),Vector2(22,18)),Color("#81787a"))
		canvas.draw_rect(Rect2(c-Vector2(8,8),Vector2(16,12)),Color("#514752"))
		canvas.draw_circle(c-Vector2(0,2),5,Color("#b9a17c"))
		canvas.draw_line(c+Vector2(-4,-2),c+Vector2(4,-2),Color("#403642"),2)
		for dx in [-8.0,8.0]:
			canvas.draw_circle(c+Vector2(dx,10),4,Color("#282733"))
			canvas.draw_circle(c+Vector2(dx,10),2,Color("#b9a17c"))
		return
	canvas.draw_circle(c+Vector2(0,2),15,Color("#312b37"))
	canvas.draw_circle(c,14,Color("#a87d55"))
	canvas.draw_circle(c,12,Color("#d0ad7d"))
	var angle: float = clock+float(index)
	for i in range(5):
		var direction: Vector2 = Vector2(cos(angle+float(i)*TAU/5.0),sin(angle+float(i)*TAU/5.0))
		canvas.draw_circle(c+direction*7.0,3.0,Color("#51424b"))
	canvas.draw_circle(c,3,Color("#4d404b"))
	canvas.draw_arc(c,12,-PI,0,12,Color("#f2d19d"),1)
