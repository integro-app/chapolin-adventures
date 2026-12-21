extends RefCounted
# CA-F07-BLOCKOUT-001. Original PNGs remain unmodified; these are provisional surfaces.
const Safe = preload("res://scripts/safe_texture.gd")
const Stage = preload("res://scripts/stage_f07.gd")
const SOURCES := {"ceu":"art/f05/ceu.png","cidade":"art/f05/bairro.png","moradora":"cast/checkpoint_purple.png"}
const KEYS := ["ceu","cidade","moradora"]
var textures: Dictionary = {}
var ready := false

func prepare() -> void:
	if ready:
		return
	for key in KEYS:
		var tex := Safe.load_texture("res://assets/"+SOURCES[key])
		if tex!=null:
			textures[key]=tex
	ready=textures.size()==KEYS.size()

func _strip(c: CanvasItem,key: String,cam: Vector2,height: int,top: int,ratio: float,color: Color) -> void:
	var tex: Texture2D=textures.get(key)
	if tex==null:
		return
	var size := Vector2(roundf(height*tex.get_width()/float(tex.get_height())),height)
	var offset := floorf(cam.x*ratio)
	var start := floori(offset/size.x)
	for i in range(start,start+ceili(640.0/size.x)+1):
		c.draw_texture_rect(tex,Rect2(Vector2(float(i)*size.x-offset,float(top)-cam.y),size),false,color)

func background(c: CanvasItem,cam: Vector2) -> void:
	c.draw_set_transform(Vector2.ZERO,0,Vector2.ONE)
	c.draw_rect(Rect2(0,0,640,360),Color("#211f3b"))
	_strip(c,"ceu",cam,470,-215,0.12,Color("#9a88a7"))
	_strip(c,"cidade",cam,290,10,0.28,Color("#918498"))

func architecture(c: CanvasItem,cam: Vector2,_hero: Vector2) -> void:
	var view := Rect2(cam,Vector2(640,360))
	for x in range(0,4720,192):
		var wall := Rect2(x,117,192,183)
		if view.intersects(wall):
			var color := Color("#793f46") if floori(float(x)/192.0)%3==0 else Color("#6b4653")
			c.draw_rect(wall,color)
			c.draw_rect(Rect2(x,267,192,33),Color("#574048"))
			# Windows are scenic; the tiled lines below alone indicate a supporting floor.
			var window := Rect2(x+45,149,76,65)
			c.draw_rect(window,Color("#483949"))
			c.draw_rect(window.grow(-5),Color("#9d7562"))
			c.draw_rect(Rect2(x+82,151,3,60),Color("#5b4350"))
			c.draw_rect(Rect2(x+47,181,72,3),Color("#5b4350"))
			c.draw_rect(Rect2(x+40,214,86,6),Color("#bf926a"))
		var cellar := Rect2(x,362,192,150)
		if view.intersects(cellar):
			c.draw_rect(cellar,Color("#3a3142"))
			for y in [385,409,433,457,481]:
				c.draw_line(Vector2(x,y),Vector2(x+192,y),Color("#594550"))
	if c.lever_states.size()==3 and not c.lever_states[1] and view.intersects(Rect2(2455,176,140,124)):
		var resident: Texture2D=textures.get("moradora")
		if resident!=null:
			var width := roundf(86.0*resident.get_width()/float(resident.get_height()))
			c.draw_texture_rect(resident,Rect2(2525-width*0.5,214,width,86),false)
	if c.lever_states.size()==3 and c.lever_states[2] and c.f07_chase_clock<Stage.CHASE_DURATION:
		var p := Stage.villain_position(c.f07_chase_clock)
		if view.grow(75).has_point(p):
			if not c._draw_tripa_frame(p,1.0,"run",-1,0.0,c.f07_chase_clock):
				c.draw_rect(Rect2(p-Vector2(14,78),Vector2(28,78)),Color("#252133"))
			c.draw_string(ThemeDB.fallback_font,p-Vector2(47,118),"TRIPA SECA",HORIZONTAL_ALIGNMENT_CENTER,94,10,Color("#f1be83"))

func surface(c: CanvasItem,r: Rect2,ground: bool,cam: Vector2) -> void:
	if not r.intersects(Rect2(cam,Vector2(640,360))):
		return
	var tint := Color("#6a4b53") if ground and r.position.y<480 else Color("#4d4159")
	if not ground:
		tint=Color("#925651") if r.position.y<=100 else Color("#765846")
	c.draw_rect(r,tint)
	c.draw_rect(Rect2(r.position,Vector2(r.size.x,3)),Color("#e0ad77"))
	for x in range(maxi(int(r.position.x),int(cam.x)-64),mini(int(r.end.x),int(cam.x)+656),36):
		var rx := float(x)-fposmod(float(x)-r.position.x,36.0)
		if rx>=r.position.x:
			c.draw_rect(Rect2(rx,r.position.y+5,1,r.size.y-6),Color("#3d3449"))

func ladder(c: CanvasItem,r: Rect2,cam: Vector2) -> void:
	if not r.intersects(Rect2(cam,Vector2(640,360))):
		return
	for x in [r.position.x+3.0,r.end.x-5.0]:
		c.draw_rect(Rect2(float(x),r.position.y,3,r.size.y),Color("#ad795b"))
	for y in range(int(r.position.y)+3,int(r.end.y),12):
		c.draw_rect(Rect2(r.position.x+4,y,r.size.x-8,2),Color("#dbb082"))

func machine(c: CanvasItem,r: Rect2,_spec: Dictionary,cam: Vector2,held: bool) -> void:
	surface(c,r,false,cam)
	c.draw_circle(r.get_center(),2,Color("#f0b16f") if held else Color("#b4c294"))

func checkpoint(c: CanvasItem,mark: Vector2,active: bool,cam: Vector2) -> void:
	var r := Rect2(mark-Vector2(13,62),Vector2(26,62))
	if r.intersects(Rect2(cam,Vector2(640,360))):
		c.draw_rect(r,Color("#654959"))
		c.draw_rect(Rect2(mark-Vector2(8,54),Vector2(16,12)),Color("#ace5a5") if active else Color("#f2ba7e"))

func station(c: CanvasItem,base: Vector2,index: int,active: bool,cam: Vector2) -> void:
	var r := Rect2(base-Vector2(75,96),Vector2(150,96))
	if not r.intersects(Rect2(cam,Vector2(640,360))):
		return
	var color := Color("#ace5a5") if active else Color("#f2ba7e")
	var y := -103.0 if index==1 else -62.0
	c.draw_rect(Rect2(base+Vector2(-70,y-12),Vector2(140,16)),Color("#332b42"))
	c.draw_string(ThemeDB.fallback_font,base+Vector2(-67,y),Stage.LABELS[index],HORIZONTAL_ALIGNMENT_CENTER,134,10,color)
	if index!=1:
		c.draw_rect(Rect2(base-Vector2(10,32),Vector2(20,32)),Color("#7b5a64"))
		c.draw_rect(Rect2(base-Vector2(4,26),Vector2(8,5)),color)
