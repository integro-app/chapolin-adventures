extends RefCounted
# CA-F07-ART-001. World surfaces and the three visual parallax layers are separate.
const Safe = preload("res://scripts/safe_texture.gd")
const Stage = preload("res://scripts/stage_f07.gd")
const ROOT := "res://assets/art/f07/"
const KEYS := ["ceu","bairro","casa","porao","pisos","telhados","objetos"]
const PROPS := ["vaso","telha","janela","porta","mesa","caixote","lampiao","portao"]
const DECOR := [
	["lampiao",Rect2(200,182,27,58)],["janela",Rect2(320,134,81,112)],
	["mesa",Rect2(462,242,108,58)],["caixote",Rect2(787,266,35,34)],
	["porta",Rect2(876,180,57,120)],["lampiao",Rect2(988,406,27,58)],
	["caixote",Rect2(1096,454,45,46)],["mesa",Rect2(1227,442,106,58)],
	["janela",Rect2(1450,62,72,105)],["mesa",Rect2(1798,247,104,53)],
	["lampiao",Rect2(2057,166,28,61)],["janela",Rect2(2291,147,83,104)],
	["mesa",Rect2(2622,249,103,51)],["caixote",Rect2(2820,269,36,31)],
	["lampiao",Rect2(3022,21,23,50)],["vaso",Rect2(3128,76,22,24)],
	["caixote",Rect2(3406,69,34,31)],["vaso",Rect2(3720,76,18,24)],
	["janela",Rect2(3915,158,78,90)],["caixote",Rect2(4167,68,33,32)]
]
var textures: Dictionary = {}
var regions: Dictionary = {}
var ready := false

func prepare() -> void:
	if ready:
		return
	for key in KEYS:
		var tex := Safe.load_texture(ROOT+key+".png")
		if tex!=null:
			textures[key]=tex
	var resident := Safe.load_texture("res://assets/cast/checkpoint_purple.png")
	if resident!=null:
		textures["moradora"]=resident
	var atlas: Texture2D=textures.get("objetos")
	if atlas!=null and atlas.get_width()==512 and atlas.get_height()==256:
		var pixels := atlas.get_image()
		if pixels!=null:
			for i in range(PROPS.size()):
				var cell := Rect2i(i%4*128,floori(float(i)/4.0)*128,128,128)
				var bounds := pixels.get_region(cell).get_used_rect()
				if bounds.has_area():
					regions[PROPS[i]]=Rect2(cell.position+bounds.position,bounds.size)
	ready=textures.size()==8 and regions.size()==PROPS.size()
	print("F07 ART | ",textures.size()-int(textures.has("moradora")),"/7 | props ",regions.size(),"/8")

func piece(c: CanvasItem,key: String,rect: Rect2,tint: Color=Color.WHITE) -> bool:
	var texture: Texture2D=textures.get("objetos")
	if texture==null or not regions.has(key):
		return false
	c.draw_texture_rect_region(texture,rect,regions[key],tint,false,true)
	return true

func _strip(c: CanvasItem,key: String,cam: Vector2,height: int,top: int,ratio: float,color: Color) -> void:
	var tex: Texture2D=textures.get(key)
	var yy := float(top)-cam.y
	if tex==null or yy>=360.0 or yy+height<=0.0:
		return
	var size := Vector2(maxf(128.0,roundf(height*tex.get_width()/float(tex.get_height()))),height)
	var offset := floorf(cam.x*ratio)
	var start := floori(offset/size.x)
	for i in range(start,start+ceili(640.0/size.x)+1):
		c.draw_texture_rect(tex,Rect2(Vector2(float(i)*size.x-offset,yy),size),false,color)

func background(c: CanvasItem,cam: Vector2) -> void:
	c.draw_set_transform(Vector2.ZERO,0,Vector2.ONE)
	c.draw_rect(Rect2(0,0,640,360),Color("#201d33"))
	_strip(c,"ceu",cam,565,-243,0.12,Color("#c8b9d8"))
	_strip(c,"bairro",cam,362,-62,0.26,Color("#bba3ae"))
	_strip(c,"casa",cam,464,-164,0.44,Color("#e2c7ac"))
	_strip(c,"porao",cam,235,300,0.44,Color("#c2a4a6"))

func architecture(c: CanvasItem,cam: Vector2,_hero: Vector2) -> void:
	var view := Rect2(cam,Vector2(640,360))
	for entry in DECOR:
		var r: Rect2=entry[1]
		if view.intersects(r):
			piece(c,entry[0],r,Color("#decbc7"))
	# Props stay out of the travel lanes; cues and tiles are rendered by their own pass.
	for rim in [Vector2(1026,300),Vector2(1282,300)]:
		if view.grow(10).has_point(rim):
			c.draw_rect(Rect2(rim-Vector2(16,5),Vector2(32,5)),Color("#724342"))
			for m in range(4):
				c.draw_rect(Rect2(rim+Vector2(-15+8*m,-5),Vector2(4,3)),Color("#ddae78"))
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
	var tile: Texture2D=textures.get("pisos" if ground else "telhados")
	var tint := Color("#cab0ba") if r.position.y>450.0 else (Color.WHITE if r.position.y<=100.0 else Color("#f0d8bf"))
	var end_index:=ceili(r.size.x/64.0)
	var first:=maxi(0,floori((cam.x-r.position.x)/64.0))
	var last:=mini(end_index,ceili((cam.x+640.0-r.position.x)/64.0))
	for i in range(first,last):
		var width := minf(64.0,r.size.x-float(i)*64.0)
		var height := minf(60.0,r.size.y) if ground else minf(18.0,r.size.y)
		var dest := Rect2(r.position+Vector2(i*64,0),Vector2(width,height))
		var variant := 0 if i==0 else (2 if i==end_index-1 else (3 if i%6==4 else 1))
		if tile!=null:
			c.draw_texture_rect_region(tile,dest,Rect2(variant*64,0,width,height),tint,false,true)
		else:
			c.draw_rect(dest,Color("#79515c"))
		c.draw_rect(Rect2(dest.position,Vector2(width,1)),Color("#edbe83"))

func ladder(c: CanvasItem,r: Rect2,cam: Vector2) -> void:
	if not r.intersects(Rect2(cam,Vector2(640,360))):
		return
	for x in [r.position.x+3.0,r.end.x-5.0]:
		c.draw_rect(Rect2(float(x)-1.0,r.position.y,5,r.size.y),Color("#4a3342"))
		c.draw_rect(Rect2(float(x),r.position.y,2,r.size.y),Color("#b08059"))
	for y in range(int(r.position.y)+3,int(r.end.y),12):
		c.draw_rect(Rect2(r.position.x+4,y,r.size.x-8,3),Color("#855746"))
		c.draw_rect(Rect2(r.position.x+4,y,r.size.x-8,1),Color("#deb77f"))

func machine(c: CanvasItem,r: Rect2,_spec: Dictionary,cam: Vector2,held: bool) -> void:
	surface(c,r,false,cam)
	c.draw_circle(r.get_center(),2,Color("#f0b16f") if held else Color("#b4c294"))

func checkpoint(c: CanvasItem,mark: Vector2,active: bool,cam: Vector2) -> void:
	var r := Rect2(mark-Vector2(12,58),Vector2(24,58))
	if r.intersects(Rect2(cam,Vector2(640,360))):
		piece(c,"lampiao",r)
		var glow := Color("#afe5a6") if active else Color("#f5bd76")
		c.draw_circle(mark-Vector2(0,34),4,glow)
		c.draw_string(ThemeDB.fallback_font,mark-Vector2(45,63),"CHECKPOINT",HORIZONTAL_ALIGNMENT_CENTER,90,10,glow)

func station(c: CanvasItem,base: Vector2,index: int,active: bool,cam: Vector2) -> void:
	var r := Rect2(base-Vector2(75,96),Vector2(150,96))
	if not r.intersects(Rect2(cam,Vector2(640,360))):
		return
	var color := Color("#bee5a0") if active else Color("#ffce87")
	var y := -103.0 if index==1 else -62.0
	c.draw_rect(Rect2(base+Vector2(-70,y-12),Vector2(140,16)),Color(0.17,0.11,0.17,0.90))
	c.draw_string(ThemeDB.fallback_font,base+Vector2(-67,y),Stage.LABELS[index],HORIZONTAL_ALIGNMENT_CENTER,134,10,color)
	if index!=1:
		c.draw_rect(Rect2(base-Vector2(10,32),Vector2(20,32)),Color("#654b58"))
		c.draw_rect(Rect2(base-Vector2(4,26),Vector2(8,5)),color)
