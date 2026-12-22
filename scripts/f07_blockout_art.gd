extends RefCounted
# CA-F07-ART-001. World surfaces and the three visual parallax layers are separate.
const Safe = preload("res://scripts/safe_texture.gd")
const Cast = preload("res://scripts/tutorial_cast.gd")
const Scale = preload("res://scripts/character_scale.gd")
const Stage = preload("res://scripts/stage_f07.gd")
const ROOT := "res://assets/art/f07/"
const KEYS := ["ceu","bairro","casa","porao","pisos","telhados","objetos"]
const PROPS := ["vaso","telha","janela","porta","mesa","caixote","lampiao","portao"]
const NIGHT := {"ceu":"ceu_noite","bairro":"bairro_noite","casa":"casa_noite","porao":"porao_noite"}
# Luminárias e móveis acompanham os quatro atos, não um padrão repetido.
const DECOR := [

	["vaso",Rect2(367,273,26,27)],
	["caixote",Rect2(744,270,32,30)],
	["caixote",Rect2(1067,460,42,40)],["mesa",Rect2(1227,440,99,60)],

	["mesa",Rect2(1813,244,116,56)],["caixote",Rect2(2065,263,39,37)],
	["mesa",Rect2(2310,249,103,51)],

	["vaso",Rect2(3052,75,22,25)],["vaso",Rect2(3110,75,23,25)],
	["caixote",Rect2(3435,68,36,32)],["vaso",Rect2(3727,76,19,24)],
	["lampiao",Rect2(3831,121,31,57)],["vaso",Rect2(3890,155,20,23)],

	["vaso",Rect2(4310,77,19,23)]
]
# World-fixed façades. x/y are tied to the walkable building, not to parallax.
const FACADE_BAYS := [
	{"wall":Rect2(194,118,846,182),"sample_x":14.0,"tone":Color("#f2d6bd")},
	{"wall":Rect2(1264,111,722,189),"sample_x":720.0,"tone":Color("#d2c3c8")},
	{"wall":Rect2(1986,100,716,200),"sample_x":508.0,"tone":Color("#f5dac3")},
	{"wall":Rect2(2702,100,898,200),"sample_x":1174.0,"tone":Color("#cbc1d0")},
	{"wall":Rect2(3704,100,865,200),"sample_x":210.0,"tone":Color("#b8b8d5")},
	{"wall":Rect2(4670,100,260,200),"sample_x":159.0,"tone":Color("#bdacaf")},
	{"wall":Rect2(5020,100,290,200),"sample_x":857.0,"tone":Color("#a9b7ca")},
	{"wall":Rect2(5410,100,360,200),"sample_x":1130.0,"tone":Color("#c8adb3")},
	{"wall":Rect2(5870,100,480,200),"sample_x":395.0,"tone":Color("#dfbfaa")}
]

static func facade_openings() -> Array[Rect2]:
	return [Stage.ENTRY_ARCH,Stage.lever_gate(),Stage.RESCUE_ARCH]

static func facade_faces(wall: Rect2) -> Array[Rect2]:
	var faces: Array[Rect2]=[wall]
	for aperture in facade_openings()+[Stage.LOOKOUT_WINDOW]:
		var next: Array[Rect2]=[]
		for face in faces:
			var cut := face.intersection(aperture)
			if not cut.has_area():
				next.append(face)
				continue
			for segment in [
				Rect2(face.position,Vector2(face.size.x,cut.position.y-face.position.y)),
				Rect2(face.position.x,cut.end.y,face.size.x,face.end.y-cut.end.y),
				Rect2(face.position.x,cut.position.y,cut.position.x-face.position.x,cut.size.y),
				Rect2(cut.end.x,cut.position.y,face.end.x-cut.end.x,cut.size.y)
			]:
				if segment.has_area():
					next.append(segment)
		faces=next
	return faces

const LIGHTS := [
	[196,154,112], [610,50,108], [978,162,82], [1090,381,112], [1264,382,96],
	[1455,391,102], [1765,392,95], [2018,385,117],
	[1700,163,116], [1970,148,86], [2346,120,104], [2526,151,129],
	[2828,160,104], [3004,-25,122], [3264,14,96], [3712,106,81], [4230,-8,106], [4462,6,126], [4740,120,105], [5087,102,97], [5530,-31,148], [5953,91,88], [6203,-9,119]
]

var textures: Dictionary = {}
var regions: Dictionary = {}
var ready := false
var puppy: Texture2D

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
	puppy=Safe.load_texture(ROOT+"bebe.png")
	ready=textures.size()==8 and regions.size()==PROPS.size() and puppy!=null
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

func _fixed_facade(c: CanvasItem,view: Rect2) -> void:
	var texture: Texture2D=textures.get("casa")
	for bay in FACADE_BAYS:
		var wall: Rect2=bay.wall
		if not wall.intersects(view):
			continue
		for bounds in facade_faces(wall):
			var face := bounds.intersection(view)
			if not face.has_area():
				continue
			if texture!=null:
				var y_scale := float(texture.get_height()-185)/wall.size.y
				var rel := face.position-wall.position
				var uv := Rect2(float(bay.sample_x)+rel.x*1.12,185.0+rel.y*y_scale,face.size.x*1.12,face.size.y*y_scale)
				c.draw_texture_rect_region(texture,face,uv,bay.tone,false,true)
			else:
				c.draw_rect(face,Color("#6b4a50"))
		# Roof/skirting belong to the wall itself; no highlight implying a floor.
		c.draw_rect(Rect2(wall.position,Vector2(wall.size.x,3)),Color("#45374c"))

func _masonry(c: CanvasItem,r: Rect2,pale: bool=false) -> void:
	c.draw_rect(r,Color("#684650") if pale else Color("#4d3850"))
	c.draw_rect(Rect2(r.position,Vector2(2,r.size.y)),Color("#a47471") if pale else Color("#785566"))
	for row in range(9,int(r.size.y),15):
		c.draw_rect(Rect2(r.position+Vector2(1,row),Vector2(r.size.x-1,1)),Color(0.12,0.09,0.17,0.39))

func _open_arch(c: CanvasItem,arch: Rect2) -> void:
	c.draw_rect(arch,Color("#282039"))
	c.draw_rect(arch.grow(-5),Color("#413043"))
	var vanishing := arch.get_center()+Vector2(0,15)
	c.draw_colored_polygon(PackedVector2Array([Vector2(arch.position.x,arch.end.y),Vector2(arch.end.x,arch.end.y),vanishing+Vector2(13,14),vanishing+Vector2(-13,14)]),Color("#5f434e"))
	c.draw_line(Vector2(arch.position.x,arch.end.y-4),vanishing+Vector2(-15,14),Color("#846052"))
	c.draw_line(Vector2(arch.end.x,arch.end.y-4),vanishing+Vector2(15,14),Color("#846052"))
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
	_masonry(c,Rect2(gate.position-Vector2(14,32),Vector2(gate.size.x+28,22)),true)
	if not opened:
		if not piece(c,"portao",gate):
			c.draw_rect(gate.grow(-2),Color("#624958"))
	else:
		c.draw_rect(Rect2(gate.position.x+1,gate.position.y+2,gate.size.x-2,8),Color("#96ad80"))
	var message := "PASSAGEM ABERTA" if opened else ("CHAVE NO PORÃO" if sala else "TRINCO NO PORÃO")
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
	if not ready_to_leave:
		_sign(c,r.position+Vector2(-1,63),"SIGA AS PEGADAS",96)

func _lookout_window(c: CanvasItem,view: Rect2,hero: Vector2) -> void:
	var r := Stage.LOOKOUT_WINDOW
	if not r.grow(18.0).intersects(view):
		return
	# This inset is a narrative glimpse, never a ledge or an opening for the player.
	c.draw_rect(r,Color("#352938"))
	var inside := r.grow(-7.0)
	c.draw_rect(inside,Color("#81593f"))
	_masonry(c,Rect2(r.position-Vector2(4,0),Vector2(10,r.size.y)),true)
	_masonry(c,Rect2(r.end.x-6,r.position.y,10,r.size.y),true)
	_masonry(c,Rect2(r.position-Vector2(6,7),Vector2(r.size.x+12,8)),true)
	c.draw_rect(Rect2(r.position.x-5,r.end.y-3,r.size.x+10,6),Color("#c3946d"))
	if not c.f07_has_key and hero.x<r.end.x+8.0:
		var frames: Dictionary=c.tripa_frame_textures.get("idle",{})
		var right: Array=frames.get("left",[])
		if not right.is_empty():
			var tex: Texture2D=right[0]
			if tex!=null:
				var size := tex.get_size()
				var source := Rect2(size*Vector2(0.25,0.10),size*Vector2(0.50,0.46))
				c.draw_texture_rect_region(tex,inside,source,Color("#d19d85"),false,true)
		else:
			c.draw_circle(inside.get_center()-Vector2(0,8),11,Color("#362835"))
			c.draw_rect(Rect2(inside.get_center()-Vector2(12,4),Vector2(24,24)),Color("#463343"))
	c.draw_rect(Rect2(r.get_center().x-1,inside.position.y,2,inside.size.y),Color("#5a393d"))
	c.draw_rect(Rect2(inside.position.x,inside.position.y+17,inside.size.x,2),Color("#5a393d"))

func _service_hatch(c: CanvasItem,view: Rect2,hero: Vector2) -> void:
	var exit := Stage.FORWARD_HATCH
	var lip := Rect2(exit-Vector2(33,9),Vector2(66,9))
	if not lip.grow(74.0).intersects(view):
		return
	var approach: bool=absf(hero.x-exit.x)<35.0 and hero.y>=exit.y-10.0
	c.draw_rect(lip,Color("#302938") if approach else Color("#76525c"))
	c.draw_rect(Rect2(lip.position,Vector2(lip.size.x,2)),Color("#ce9a6e"))
	_sign(c,exit-Vector2(46,28),"SAÍDA DO PORÃO",96)
	_sign(c,exit+Vector2(-62,102),"SUBA PARA A SALA",124)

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
			_sign(c,key-Vector2(34,31),"CHAVE DO QUARTO",68)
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
	_fixed_facade(c,view)
	for deck in Stage.decks():
		_attached_deck(c,deck,view)
	for arch in facade_openings():
		if arch.grow(16).intersects(view):
			_open_arch(c,arch)
	for info in [[277,139,"ENTRADA"],[932,247,"CHAVE NO PORÃO  ↓"],[1360,447,"SIGA PELO PORÃO  →"],[1760,436,"SAÍDA PARA A SALA  →"],[2471,139,"QUARTO DE BEBÊ"],[2877,224,"TELHADOS  ↑"],[3468,83,"SALTE O VÃO  →"],[3646,166,"VARANDA DE CONTORNO  →"],[3871,162,"VOLTE AO TELHADO  ↑"],[4480,79,"CASAS VIZINHAS  →"],[4615,167,"SUBA PELA ESCADA  ↑"],[5063,175,"SUBA PELA ESCADA  ↑"],[5455,164,"SUBA PELA ESCADA  ↑"],[5934,169,"SUBA PELA ESCADA  ↑"]]:
		if view.grow(95).has_point(Vector2(info[0],info[1])):
			_sign(c,Vector2(info[0],info[1]),info[2])
	for lamp in LIGHTS:
		var origin := Vector2(lamp[0],lamp[1])
		if view.grow(float(lamp[2])).has_point(origin):
			if origin.y<100.0 or origin.x<205.0:
				var floor_y := 300.0 if origin.x<205.0 else (159.0 if origin.x<1000.0 else 100.0)
				var pole := Rect2(origin.x-15,origin.y-10,7,floor_y-origin.y+10)
				_masonry(c,pole)
				c.draw_rect(Rect2(pole.position.x-3,pole.end.y-4,13,4),Color("#594051"))
			_lamp(c,origin,float(lamp[2]),c.scene_ambience_clock)
	_guidance(c,view)
	_key_cabinet(c,view,true,c.f07_has_key)
	_lookout_window(c,view,_hero)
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
	# The parents wait on the pavement outside the cut doorway, not in a cell.
	if view.intersects(Rect2(172,172,100,128)):
		var mother: Texture2D=textures.get("moradora")
		Cast.draw_ambient_worker(c,Vector2(198,300),Scale.calibrated_pixels_for_actor("ruben_aguirre",101.0),1.0,Color("#d4c1b7"))
		if mother!=null:
			var width := roundf(91.0*mother.get_width()/float(mother.get_height()))
			c.draw_texture_rect(mother,Rect2(248-width*0.5,209,width,91),false,Color("#f0d7be"))
		_sign(c,Vector2(137,170),"BEBÊ FICOU LÁ DENTRO!" if not c.f07_has_key else "O QUARTO FICA NO FIM DO CORREDOR",148 if not c.f07_has_key else 190)
	_continuity(c,view)
	if c.lever_states.size()==3 and c.lever_states[2] and c.f07_chase_clock<Stage.CHASE_DURATION:
		var p := Stage.villain_position(c.f07_chase_clock)
		if view.grow(75).has_point(p):
			var waiting := Stage.villain_waiting(c.f07_chase_clock)
			if not c._draw_tripa_frame(p,-1.0 if waiting else 1.0,"idle" if waiting else "run",-1,0.0,c.f07_chase_clock):
				c.draw_rect(Rect2(p-Vector2(14,78),Vector2(28,78)),Color("#252133"))
			c.draw_string(ThemeDB.fallback_font,p-Vector2(47,118),"TRIPA SECA",HORIZONTAL_ALIGNMENT_CENTER,94,10,Color("#f1be83"))

func _continuity(c: CanvasItem,view: Rect2) -> void:
	# The room belongs to the couple who asked for help, not a captive resident.
	var room := Rect2(2547,274,53,26)
	if view.grow(18).intersects(room):
		piece(c,"caixote",room,Color("#dab19a"))
		c.draw_rect(Rect2(room.position+Vector2(4,3),Vector2(44,5)),Color("#876460"))
		_sign(c,room.position+Vector2(-13,-4),"CESTA VAZIA",76)
	# At roof level, warm highlights trace the route across real spans only.
	for x in [4420,4492,4697,4789,4886,5060,5154,5248,5460,5587,5688,5953,6062]:
		if view.grow(36).has_point(Vector2(x,99)):
			c.draw_rect(Rect2(x,98,6,2),Color("#d59c79"))
			c.draw_rect(Rect2(x+9,95,6,2),Color("#e7b48b"))
	# This fixed signpost is bolted to the last facade, it is not an exit portal.
	var pole := Rect2(6171,198,6,102)
	if view.grow(110).intersects(pole):
		_masonry(c,pole,true)
		_sign(c,pole.position-Vector2(83,2),"BAIRRO / CANTINA  →",148)
	if not view.grow(20).has_point(Stage.DOG) or c.f07_chase_clock<Stage.CHASE_DURATION:
		return
	_lit_area(c,Stage.DOG-Vector2(0,52),61.0,1.37)
	if puppy!=null:
		var frame := int(floor(c.scene_ambience_clock*3.0))%2
		c.draw_texture_rect_region(puppy,Rect2(Stage.DOG-Vector2(26,35),Vector2(52,36)),Rect2(frame*52,0,52,36))
	_sign(c,Stage.DOG-Vector2(45,42),"ACHEI O BEBÊ!",90)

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
	var label: String = ["TRINCO ABERTO","O QUARTO ESTÁ VAZIO","RASTRO SEGUIDO"][index] if active else Stage.LABELS[index]
	c.draw_rect(Rect2(base+Vector2(-70,y-12),Vector2(140,16)),Color(0.17,0.11,0.17,0.90))
	c.draw_string(ThemeDB.fallback_font,base+Vector2(-67,y),label,HORIZONTAL_ALIGNMENT_CENTER,134,10,color)
	if index==2:
		for offset in [22,38,59]:
			c.draw_rect(Rect2(base+Vector2(offset,-2),Vector2(7,2)),color)
	elif index==0:
		_masonry(c,Rect2(base-Vector2(11,40),Vector2(22,40)))
		c.draw_line(base-Vector2(0,32),base-Vector2(-12,46),color,3)
		c.draw_rect(Rect2(base-Vector2(-9,49),Vector2(6,5)),color)
