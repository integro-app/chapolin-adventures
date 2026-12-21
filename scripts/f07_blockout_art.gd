extends RefCounted
# CA-F07-ART-001. World surfaces and the three visual parallax layers are separate.
const Safe = preload("res://scripts/safe_texture.gd")
const Stage = preload("res://scripts/stage_f07.gd")
const ROOT := "res://assets/art/f07/"
const KEYS := ["ceu","bairro","casa","porao","pisos","telhados","objetos"]
const PROPS := ["vaso","telha","janela","porta","mesa","caixote","lampiao","portao"]
const NIGHT := {"ceu":"ceu_noite","bairro":"bairro_noite","casa":"casa_noite","porao":"porao_noite"}
# Luminárias e móveis acompanham os quatro atos, não um padrão repetido.
const DECOR := [
	["janela",Rect2(148,149,70,96)],
	["vaso",Rect2(367,273,26,27)],["janela",Rect2(548,48,77,108)],
	["caixote",Rect2(744,270,32,30)],["janela",Rect2(949,149,61,102)],
	["caixote",Rect2(1067,460,42,40)],["mesa",Rect2(1227,440,99,60)],
	["janela",Rect2(1527,130,72,110)],["janela",Rect2(1655,130,70,111)],
	["mesa",Rect2(1813,244,116,56)],["caixote",Rect2(2065,263,39,37)],
	["janela",Rect2(2260,55,83,110)],["mesa",Rect2(2310,249,103,51)],
	["janela",Rect2(2800,147,76,102)],
	["vaso",Rect2(3052,75,22,25)],["vaso",Rect2(3110,75,23,25)],
	["caixote",Rect2(3435,68,36,32)],["vaso",Rect2(3727,76,19,24)],
	["lampiao",Rect2(3831,121,31,57)],["vaso",Rect2(3890,155,20,23)],
	["janela",Rect2(3923,153,86,95)],["janela",Rect2(4178,163,74,83)],
	["vaso",Rect2(4310,77,19,23)]
]
const LIGHTS := [
	[196,154,112], [610,50,108], [978,162,82], [1090,381,112], [1264,382,96],
	[1700,163,116], [1970,148,86], [2346,120,104], [2526,151,129],
	[2828,160,104], [3004,-25,122], [3264,14,96], [3712,106,81], [4230,-8,106], [4462,6,126]
]

var textures: Dictionary = {}
var regions: Dictionary = {}
var ready := false

func prepare() -> void:
	if ready:
		return
	for key in KEYS:
		var tex := Safe.load_texture(ROOT+String(NIGHT.get(key,key))+".png")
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
	c.draw_rect(Rect2(0,0,640,360),Color("#12182e"))
	_strip(c,"ceu",cam,555,-246,0.12,Color("#d1d9ed"))
	_strip(c,"bairro",cam,367,-67,0.26,Color("#b7bbd5"))
	_strip(c,"casa",cam,330,-30,0.44,Color.WHITE)
	_strip(c,"porao",cam,235,300,0.44,Color("#d9bec6"))

func _lit_area(c: CanvasItem,origin: Vector2,depth: float,amount: float=1.0) -> void:
	for i in range(3):
		var width := depth*(0.60-float(i)*0.115)
		var tip_y := origin.y+depth-float(i)*13
		var polygon := PackedVector2Array([origin+Vector2(-4,0),origin+Vector2(4,0),Vector2(origin.x+width,tip_y),Vector2(origin.x-width,tip_y)])
		c.draw_colored_polygon(polygon,Color(1.0,0.67,0.35,(0.032+float(i)*0.008)*amount))
	for radius in [22.0,13.0,7.0]:
		c.draw_circle(origin+Vector2(0,3),radius,Color(1.0,0.71,0.40,0.045*amount))

func _lamp(c: CanvasItem,origin: Vector2,depth: float,clock: float) -> void:
	var flicker := 0.92+0.06*sin(clock*3.4+origin.x*0.04)+0.025*sin(clock*7.1+origin.x)
	_lit_area(c,origin+Vector2(0,10),depth,flicker)
	piece(c,"lampiao",Rect2(origin-Vector2(18,14),Vector2(34,46)))

func _masonry(c: CanvasItem,r: Rect2,pale: bool=false) -> void:
	c.draw_rect(r,Color("#684650") if pale else Color("#4d3850"))
	c.draw_rect(Rect2(r.position,Vector2(2,r.size.y)),Color("#a47471") if pale else Color("#785566"))
	for row in range(9,int(r.size.y),15):
		c.draw_rect(Rect2(r.position+Vector2(1,row),Vector2(r.size.x-1,1)),Color(0.12,0.09,0.17,0.39))

func _open_arch(c: CanvasItem,arch: Rect2) -> void:
	c.draw_rect(arch,Color(0.12,0.085,0.14,0.77))
	_masonry(c,Rect2(arch.position-Vector2(11,0),Vector2(12,arch.size.y)),true)
	_masonry(c,Rect2(arch.end.x-1,arch.position.y,12,arch.size.y),true)
	_masonry(c,Rect2(arch.position-Vector2(13,11),Vector2(arch.size.x+26,12)),true)
	c.draw_rect(Rect2(arch.position.x,arch.end.y-3,arch.size.x,3),Color("#ad7d60"))

func _attached_deck(c: CanvasItem,r: Rect2,view: Rect2) -> void:
	# The dark wall or timber bents are behind the actual walking surface.
	if not view.intersects(Rect2(r.position,Vector2(r.size.x,300.0-r.position.y))):
		return
	var from_y := r.end.y-3.0
	var height := 300.0-from_y
	if height<=0.0:
		return
	if r.position.y==100.0:
		c.draw_rect(Rect2(r.position.x,from_y,r.size.x,12),Color("#3c3047"))
		# Avoid false bearings on the narrow roof landing itself.
		if r.size.x>49.0:
			for x in [r.position.x+12.0,r.end.x-24.0]:
				_masonry(c,Rect2(float(x),from_y,11,height))
		return
	var bearings := [r.position.x+11.0,r.end.x-20.0]
	if r.size.x>245.0:
		bearings.insert(1,r.get_center().x-4.0)
	for x in bearings:
		var xx := float(x)
		_masonry(c,Rect2(xx,from_y,9,height),true)
		c.draw_line(Vector2(xx+4,from_y+38),Vector2(xx+(24 if xx<r.get_center().x else -24),from_y+4),Color("#8c655c"),3)
		c.draw_rect(Rect2(xx-3,295,15,5),Color("#6b4953"))

func _sign(c: CanvasItem,p: Vector2,text: String,w: float=106.0) -> void:
	c.draw_rect(Rect2(p-Vector2(0,10),Vector2(w,14)),Color(0.22,0.14,0.19,0.92))
	c.draw_rect(Rect2(p-Vector2(0,11),Vector2(w,1)),Color("#af7e64"))
	c.draw_string(ThemeDB.fallback_font,p+Vector2(1,0),text,HORIZONTAL_ALIGNMENT_CENTER,w-2,9,Color("#ffd29a"))

func partition(c: CanvasItem,gate: Rect2,opened: bool,cam: Vector2,sala: bool=false) -> void:
	var view := Rect2(cam,Vector2(640,360))
	if not gate.grow(32).intersects(view):
		return
	_open_arch(c,gate)
	_masonry(c,Rect2(gate.position-Vector2(14,32),Vector2(gate.size.x+28,22)),true)
	if not opened:
		if not piece(c,"portao",gate):
			c.draw_rect(gate.grow(-2),Color("#624958"))
	else:
		c.draw_rect(Rect2(gate.position.x+1,gate.position.y+2,gate.size.x-2,8),Color("#96ad80"))
	var message := "SALA ABERTA" if opened else ("CHAVE NA GALERIA" if sala else "TRINCO NO PORÃO")
	if sala:
		var mark := Vector2(gate.get_center().x,gate.position.y-5)
		c.draw_circle(mark,4,Color("#b1cd95") if opened else Color("#e5a95f"))
	_sign(c,gate.position+Vector2(-31,-17),message,gate.size.x+62)

func escape_edge(c: CanvasItem,r: Rect2,ready_to_leave: bool,cam: Vector2) -> void:
	var view := Rect2(cam,Vector2(640,360))
	if not r.grow(32).intersects(view):
		return
	# No door at the roof: only a low parapet and the direction of the escape.
	for x in [r.position.x-11,r.end.x+3]:
		_masonry(c,Rect2(x,r.end.y-17,8,17))
	var tone := Color("#f1bd87") if ready_to_leave else Color("#ad8ca0")
	for n in range(3):
		var p := Vector2(r.position.x+22.0+float(n)*20,r.end.y-5)
		c.draw_line(p-Vector2(4,5),p, tone)
		c.draw_line(p-Vector2(4,-2),p,tone)
	_sign(c,r.position+Vector2(-1,63),"FUGA PELO BEIRAL" if ready_to_leave else "SIGA AS PEGADAS",96)

func _key_cabinet(c: CanvasItem,view: Rect2,ready_to_open: bool,has_key: bool) -> void:
	var key := Stage.RESCUE_KEY
	var case_rect := Rect2(key-Vector2(18,19),Vector2(36,81))
	if not view.grow(14).intersects(case_rect):
		return
	_masonry(c,Rect2(case_rect.position+Vector2(2,20),Vector2(32,61)),true)
	_masonry(c,Rect2(case_rect.position,Vector2(36,24)),true)
	c.draw_rect(Rect2(case_rect.position+Vector2(4,2),Vector2(28,21)),Color("#302940"))
	if not has_key:
		var tone := Color("#ffda89") if ready_to_open else Color("#a78b72")
		c.draw_circle(key-Vector2(4,2),4,tone)
		c.draw_circle(key-Vector2(4,2),2,Color("#33283b"))
		c.draw_rect(Rect2(key-Vector2(1,3),Vector2(12,2)),tone)
		c.draw_rect(Rect2(key+Vector2(7,-1),Vector2(2,4)),tone)
		if ready_to_open:
			_lit_area(c,key-Vector2(0,9),59.0,1.15)
			_sign(c,key-Vector2(34,31),"CHAVE DA SALA",68)
	else:
		_sign(c,key-Vector2(36,31),"CHAVE RETIRADA",72)

func _guidance(c: CanvasItem,view: Rect2) -> void:
	if c.lever_states.size()!=3:
		return
	var target := Vector2(1180,451)
	if c.lever_states[0]:
		target=Stage.RESCUE_KEY-Vector2(0,31)
	if c.f07_has_key:
		target=Vector2(2525,177)
	if c.lever_states[1]:
		target=Stage.MAIN_CHECKPOINT-Vector2(0,106) if not c.checkpoint_active else Vector2(2948,189)
	if c.lever_states[2]:
		return
	if view.grow(70).has_point(target):
		_lit_area(c,target,104.0,1.37)
		c.draw_circle(target,2.5,Color("#ffd89a"))

func architecture(c: CanvasItem,cam: Vector2,_hero: Vector2) -> void:
	var view := Rect2(cam,Vector2(640,360))
	for deck in Stage.decks():
		_attached_deck(c,deck,view)
	for arch in [Stage.ENTRY_ARCH,Stage.RESCUE_ARCH]:
		if arch.grow(16).intersects(view):
			_open_arch(c,arch)
	for info in [[277,139,"ENTRADA"],[932,247,"PORÃO  ↓"],[2070,229,"CHAVE NA GALERIA  ↑"],[2471,139,"SALA DO RESGATE"],[2877,224,"TELHADOS  ↑"],[3468,83,"SALTE O VÃO  →"],[3646,166,"VARANDA DE CONTORNO  →"],[3871,162,"VOLTE AO TELHADO  ↑"]]:
		if view.grow(95).has_point(Vector2(info[0],info[1])):
			_sign(c,Vector2(info[0],info[1]),info[2])
	for lamp in LIGHTS:
		var origin := Vector2(lamp[0],lamp[1])
		if view.grow(float(lamp[2])).has_point(origin):
			_lamp(c,origin,float(lamp[2]),c.scene_ambience_clock)
	_guidance(c,view)
	_key_cabinet(c,view,c.lever_states.size()==3 and c.lever_states[0],c.f07_has_key)
	for entry in DECOR:
		var r: Rect2=entry[1]
		if view.intersects(r):
			piece(c,entry[0],r,Color("#b9afc7") if r.position.y<98.0 else Color("#e5cec8"))
	for prop in Stage.FURNITURE:
		if view.intersects(prop.art):
			piece(c,prop.asset,prop.art,Color("#dbc5b6"))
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
	if r.size.y==1.0:
		c.draw_rect(r,Color("#b9947d"))
		return
	var tile: Texture2D=textures.get("pisos" if ground else "telhados")
	var tint := Color("#9d8ba5") if r.position.y>450.0 else (Color("#b1aec7") if r.position.y<=100.0 else Color("#d9bdac"))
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
		c.draw_rect(Rect2(dest.position,Vector2(width,1)),Color("#b5a5be") if r.position.y<=100.0 else Color("#d3a372"))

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
	var recess := Rect2(mark-Vector2(48,135),Vector2(96,135))
	if not recess.intersects(Rect2(cam,Vector2(640,360))):
		return
	# Seta e placa fixas confirmam a posição de retorno, sem obstáculo novo.
	c.draw_rect(recess,Color(0.15,0.12,0.16,0.60))
	var light := Color("#afdda4") if active else Color("#ffd28e")
	_lit_area(c,mark-Vector2(0,100),100.0,1.38)
	piece(c,"lampiao",Rect2(mark-Vector2(17,126),Vector2(31,51)))
	c.draw_rect(Rect2(mark-Vector2(44,58),Vector2(88,17)),Color("#503643"))
	c.draw_string(ThemeDB.fallback_font,mark-Vector2(43,46),"PONTO SEGURO",HORIZONTAL_ALIGNMENT_CENTER,86,10,light)
	c.draw_rect(Rect2(mark-Vector2(46,4),Vector2(92,3)),Color(0.74,0.56,0.37,0.52))
	if active:
		c.draw_circle(mark-Vector2(0,69),4,light)

func station(c: CanvasItem,base: Vector2,index: int,active: bool,cam: Vector2) -> void:
	var r := Rect2(base-Vector2(75,96),Vector2(150,96))
	if not r.intersects(Rect2(cam,Vector2(640,360))):
		return
	var color := Color("#bee5a0") if active else Color("#ffce87")
	var y := -103.0 if index==1 else -62.0
	var label: String = ["TRINCO ABERTO","MORADORA A SALVO","RASTRO SEGUIDO"][index] if active else Stage.LABELS[index]
	c.draw_rect(Rect2(base+Vector2(-70,y-12),Vector2(140,16)),Color(0.17,0.11,0.17,0.90))
	c.draw_string(ThemeDB.fallback_font,base+Vector2(-67,y),label,HORIZONTAL_ALIGNMENT_CENTER,134,10,color)
	if index==2:
		for offset in [22,38,59]:
			c.draw_rect(Rect2(base+Vector2(offset,-2),Vector2(7,2)),color)
	elif index==0:
		_masonry(c,Rect2(base-Vector2(11,40),Vector2(22,40)))
		c.draw_line(base-Vector2(0,32),base-Vector2(-12,46),color,3)
		c.draw_rect(Rect2(base-Vector2(-9,49),Vector2(6,5)),color)
