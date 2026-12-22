extends RefCounted
# CA-F06-ART-001. Backdrops never supply collision, and use the original 640x360 viewport.
const Safe = preload("res://scripts/safe_texture.gd")
const Stage = preload("res://scripts/stage_f06.gd")
const ROOT := "res://assets/art/f06/"
const KEYS := ["ceu","rua","oficina","fosso","lajes","andaimes","paredes","oficina_props"]
const PROPS := ["carro_inerte","carro_pronto","elevador","tablado",
	"pneu","bancada","ferramentas","compressor","portao_fechado","portao_aberto","painel","placa"]
const DECOR := [
	["bancada",Rect2(266,239,128,61)],["ferramentas",Rect2(310,189,105,42)],
	["compressor",Rect2(619,234,83,66)],["bancada",Rect2(965,239,128,61)],
	["pneu",Rect2(1204,460,44,40)],["compressor",Rect2(1375,426,88,74)],
	["ferramentas",Rect2(1749,193,112,52)],["bancada",Rect2(2320,40,118,60)],
	["ferramentas",Rect2(2498,-14,112,45)],["compressor",Rect2(2770,244,77,56)],
	["bancada",Rect2(3028,239,128,61)],
	["compressor",Rect2(4020,237,85,63)],["ferramentas",Rect2(4245,159,120,48)],
	["bancada",Rect2(4460,239,128,61)],["compressor",Rect2(4660,80,76,68)],
	["pneu",Rect2(4890,253,48,47)],["ferramentas",Rect2(5240,206,112,45)],
	["bancada",Rect2(5430,55,124,60)],["ferramentas",Rect2(5720,-3,130,59)],
	["bancada",Rect2(5600,239,124,61)],["compressor",Rect2(6500,245,78,55)],
	["pneu",Rect2(6730,252,48,48)]
]
var textures: Dictionary = {}
var missing: Array[String] = []
var prop_regions: Dictionary = {}
var ready := false

func prepare() -> void:
	if ready:
		return
	missing.clear()
	for key in KEYS:
		var texture := Safe.load_texture(ROOT+key+".png")
		if texture==null:
			missing.append(key)
		else:
			textures[key]=texture
	if textures.has("oficina_props"):
		var atlas: Image = textures["oficina_props"].get_image()
		if atlas!=null and atlas.get_width()==512 and atlas.get_height()==384:
			for i in range(PROPS.size()):
				var cell := Rect2i(i%4*128,floori(float(i)/4.0)*128,128,128)
				var bounds := atlas.get_region(cell).get_used_rect()
				if bounds.has_area():
					prop_regions[PROPS[i]]=Rect2(cell.position+bounds.position,bounds.size)
		if prop_regions.size()!=PROPS.size():
			missing.append("oficina_props: células inválidas")
	ready=missing.is_empty()
	print("F06 ART | ",textures.size(),"/",KEYS.size()," | ausentes ",missing)

func piece(c: CanvasItem,key: String,rect: Rect2,tint: Color=Color.WHITE) -> bool:
	var tex: Texture2D = textures.get("oficina_props")
	if tex==null or not prop_regions.has(key):
		return false
	var source: Rect2 = prop_regions[key]
	c.draw_texture_rect_region(tex,rect,source,tint,false,true)
	return true

func panorama(c: CanvasItem,key: String,cam: Vector2,world_y: float,h: float,speed: float,tint: Color) -> void:
	var tex: Texture2D = textures.get(key)
	var y := floorf(world_y-cam.y)
	if tex==null or y>=360.0 or y+h<=0.0:
		return
	var w := maxf(128.0,roundf(h*tex.get_width()/tex.get_height()))
	var offset := floorf(cam.x*speed)
	var first := floori(offset/w)
	for i in range(first,first+ceili(640.0/w)+1):
		var x := float(i)*w-offset
		c.draw_texture_rect(tex,Rect2(x,y,w,h),false,tint)

func background(c: CanvasItem,cam: Vector2) -> void:
	c.draw_set_transform(Vector2.ZERO,0,Vector2.ONE)
	c.draw_rect(Rect2(0,0,640,360),Color("#171b2c"))
	panorama(c,"ceu",cam,-236,554,0.12,Color("#bcb6cb"))
	panorama(c,"rua",cam,-133,433,0.26,Color("#9a8898"))
	panorama(c,"oficina",cam,-119,419,0.44,Color("#cab5a5"))
	panorama(c,"fosso",cam,300,226,0.44,Color("#a1a1b4"))

func architecture(c: CanvasItem,cam: Vector2,_hero: Vector2) -> void:
	var view := Rect2(cam,Vector2(640,360))
	# Ceiling trusses and signage remain behind the hero even at upper camera limits.
	for x in [68,648,1040,1512,2022,2638,2980,3550,3955,4440,4860,5240,5690,6130,6580,6960]:
		var beam := Rect2(x,-126,14,416)
		if view.intersects(beam):
			c.draw_rect(beam,Color("#47404c"))
			c.draw_rect(Rect2(x+2,-126,2,406),Color("#956959"))
	for entry in DECOR:
		if view.intersects(entry[1]):
			piece(c,entry[0],entry[1],Color("#cfb6a9"))
	# Gancho e tubo voltados ao fundo da vala; a viga frontal usa o mesmo
	# retângulo de colisão no compositor compartilhado da fase.
	var duct: Rect2=Stage.COMPRESSOR_DUCT
	if view.intersects(duct.grow(80)):
		for x in [duct.position.x+6.0,duct.end.x-6.0]:
			c.draw_rect(Rect2(x-3,321,7,duct.position.y-321),Color("#514351"))
			c.draw_rect(Rect2(x,322,2,duct.position.y-322),Color("#8f7a73"))
		c.draw_rect(Rect2(duct.position-Vector2(9,-7),Vector2(8,22)),Color("#7a6163"))
		var warning:=Rect2(duct.position+Vector2(-3,-21),Vector2(75,16))
		c.draw_rect(warning,Color("#4e3640"))
		c.draw_rect(warning.grow(-1),Color("#a97546"))
		c.draw_string(ThemeDB.fallback_font,warning.position+Vector2(0,11),"DUTO BAIXO",HORIZONTAL_ALIGNMENT_CENTER,warning.size.x,9,Color("#ffe5b4"))
	for gate_rim in [Vector2(1166,300),Vector2(1452,300),Vector2(3668,300),Vector2(3870,300)]:
		if view.has_point(gate_rim):
			c.draw_rect(Rect2(gate_rim-Vector2(15,6),Vector2(30,6)),Color("#d9a54c"))
			for j in range(5):
				c.draw_rect(Rect2(gate_rim.x-15+float(j)*6,gate_rim.y-6,3,6),Color("#432f39"))
	for car in Stage.PARKED_CARS:
		var body := Stage.car_rect(car)
		if view.intersects(body):
			c.draw_rect(Rect2(body.position.x+8,body.end.y-3,body.size.x-16,3),Color(0.07,0.045,0.075,0.55))
			piece(c,"carro_pronto",body,car.paint)
	var status: Array[bool]=c.lever_states
	var elapsed: float=c.f06_test_elapsed
	var started: bool=status.size()==4 and status[2]
	var u := clampf(elapsed/Stage.TEST_DURATION,0.0,1.0)
	var car := Stage.CAR_START+Vector2(136*smoothstep(0.0,1.0,u),0)
	if started and u<0.42:
		car.y-=roundf(absf(sin(u*58))*4.0)
	var car_box := Rect2(car-Vector2(74,68),Vector2(148,68))
	if view.intersects(car_box):
		c.draw_rect(Rect2(car.x-66,294,132,5),Color(0.04,0.035,0.065,0.40))
		piece(c,"carro_pronto" if started else "carro_inerte",car_box)
		if started and u>0.17 and u<0.85:
			for n in range(4):
				var d := fposmod(elapsed*19+float(n*5),21.0)
				var smoke := car+Vector2(-67-d,-9-d*0.5)
				c.draw_rect(Rect2(smoke,Vector2(4+d*0.2,3)),Color(0.76,0.69,0.67,0.6-d*0.022))

func surface(c: CanvasItem,r: Rect2,is_floor: bool,cam: Vector2) -> void:
	if not r.grow(70).intersects(Rect2(cam,Vector2(640,360))):
		return
	if r.size.y==1.0:
		for car in Stage.PARKED_CARS:
			if r==Stage.roof_rect(car):
				c.draw_rect(r,Color(0.88,0.68,0.49,0.52))
				return
		for prop in Stage.PROP_SUPPORTS:
			if r==prop.top:
				piece(c,prop.kind,prop.art)
				c.draw_rect(r,Color("#dab179"))
				return
	var tile_name := "paredes" if r.position.y>=500.0 else ("lajes" if is_floor else "andaimes")
	var tex: Texture2D = textures.get(tile_name)
	var tiles := ceili(r.size.x/64.0)
	var step := r.size.x/float(tiles)
	var start := maxi(0,floori((cam.x-r.position.x)/step))
	var end := mini(tiles,ceili((cam.x+640.0-r.position.x)/step))
	for i in range(start,end):
		var rect := Rect2(r.position+Vector2(float(i)*step,0),Vector2(step,r.size.y))
		var variant := 0 if i==0 else (2 if i==tiles-1 else (3 if i%7==4 else 1))
		if tex!=null:
			c.draw_texture_rect_region(tex,rect,Rect2(variant*64,0,64,tex.get_height()),Color.WHITE,false,true)
		else:
			c.draw_rect(rect,Color("#64525d") if is_floor else Color("#805b55"))
		var shade := Color("#a98e8a") if r.position.y>=500 else Color("#e1b27d")
		if is_floor:
			c.draw_rect(Rect2(rect.position,Vector2(step,1)),shade)
		else:
			c.draw_rect(Rect2(rect.position,Vector2(step,2)),shade)

func ladder(c: CanvasItem,r: Rect2,cam: Vector2) -> void:
	if not r.intersects(Rect2(cam,Vector2(640,360))):
		return
	for dx in [2.0,r.size.x-5.0]:
		c.draw_rect(Rect2(r.position+Vector2(dx,0),Vector2(4,r.size.y)),Color("#594351"))
		c.draw_line(r.position+Vector2(dx,0),Vector2(r.position.x+dx,r.end.y),Color("#d69463"))
	for y in range(int(r.position.y)+3,int(r.end.y),12):
		c.draw_rect(Rect2(r.position.x+4,y,r.size.x-8,3),Color("#af7f61"))
		c.draw_rect(Rect2(r.position.x+4,y,r.size.x-8,1),Color("#dbac80"))

func spring(c: CanvasItem,r: Rect2,pulse: float) -> void:
	# Dobradiça, chapa e listras: contato no próprio capô, não num pad genérico.
	var rise := 8.0-roundf(pulse*8.0)
	var hinge := r.position+Vector2(-6,6)
	var tip := r.position+Vector2(r.size.x,0)
	c.draw_colored_polygon(PackedVector2Array([
		hinge,hinge-Vector2(0,4),tip-Vector2(0,rise),tip+Vector2(0,3)
	]),Color("#a74f30"))
	c.draw_line(hinge-Vector2(0,4),tip-Vector2(0,rise),Color("#f7cb72"),2)
	c.draw_line(hinge,tip,Color("#6f3c35"),2)
	c.draw_rect(Rect2(r.position+Vector2(4,0),Vector2(r.size.x-7,1)),Color("#ffdc95"))
	for dx in [9.0,17.0,25.0]:
		var mark := r.position+Vector2(dx,2)
		c.draw_line(mark,mark+Vector2(4,-3),Color("#f9c85e"))


func machine(c: CanvasItem,r: Rect2,spec: Dictionary,_cam: Vector2,held: bool) -> void:
	if spec.axis=="y":
		for dx in [6.0,r.size.x-7.0]:
			var x := r.position.x+float(dx)
			c.draw_line(Vector2(x,float(spec.min_y)-34),Vector2(x,float(spec.max_y)+8),Color("#655262"),6)
			c.draw_line(Vector2(x+1,float(spec.min_y)-34),Vector2(x+1,float(spec.max_y)+8),Color("#b59075"),2)
		piece(c,"elevador",Rect2(r.position+Vector2(4,4),Vector2(r.size.x-8,42)))
	else:
		c.draw_rect(Rect2(float(spec.min_x),r.position.y-43,float(spec.max_x)-float(spec.min_x)+r.size.x,5),Color("#97737a"))
		c.draw_line(r.position+Vector2(12,-38),r.position+Vector2(12,0),Color("#9a7c71"),2)
		c.draw_line(r.position+Vector2(r.size.x-12,-38),r.position+Vector2(r.size.x-12,0),Color("#9a7c71"),2)
		piece(c,"tablado",Rect2(r.position+Vector2(0,2),Vector2(r.size.x,19)))
	c.draw_rect(Rect2(r.position,Vector2(r.size.x,5)),Color("#825455"))
	c.draw_rect(Rect2(r.position,Vector2(r.size.x,1)),Color("#e6b370"))
	c.draw_rect(Rect2(r.end.x-8,r.position.y+8,5,3),Color("#dd8d74") if held else Color("#88cb9d"))

func station(c: CanvasItem,base: Vector2,index: int,active: bool,cam: Vector2) -> void:
	var box := Rect2(base-Vector2(25,66),Vector2(50,66))
	if not box.grow(90).intersects(Rect2(cam,Vector2(640,360))):
		return
	if not piece(c,"painel",box):
		c.draw_rect(box,Color("#51475a"))
	var glow := Color("#94d7a2") if active else Color("#edb262")
	c.draw_circle(base-Vector2(0,49),4,glow)
	c.draw_string(ThemeDB.fallback_font,base-Vector2(60,72),str(index+1)+" • "+Stage.STATION_LABELS[index],HORIZONTAL_ALIGNMENT_CENTER,120,10,glow)

func checkpoint(c: CanvasItem,mark: Vector2,active: bool,cam: Vector2) -> void:
	var box := Rect2(mark-Vector2(24,71),Vector2(48,71))
	if not box.grow(32).intersects(Rect2(cam,Vector2(640,360))):
		return
	if not piece(c,"placa",box):
		c.draw_rect(box,Color("#4d4755"))
	var light := Color("#9cdaa5") if active else Color("#d8a265")
	c.draw_circle(mark-Vector2(0,51),4,light)
	c.draw_string(ThemeDB.fallback_font,mark-Vector2(48,75),"CHECKPOINT",HORIZONTAL_ALIGNMENT_CENTER,96,10,light)

func duct(c: CanvasItem,r: Rect2,cam: Vector2) -> void:
	if not r.grow(8).intersects(Rect2(cam,Vector2(640,360))):
		return
	# A borda inferior do exaustor é a altura que o jogador deve ler.
	c.draw_rect(r,Color("#3e3543"))
	c.draw_rect(r.grow(-3),Color("#69606a"))
	c.draw_rect(Rect2(r.position+Vector2(4,5),Vector2(r.size.x-8,8)),Color("#a28a7f"))
	for x in range(int(r.position.x)+10,int(r.end.x)-4,9):
		c.draw_rect(Rect2(x,r.position.y+16,4,11),Color("#493e4c"))
		c.draw_rect(Rect2(x+1,r.position.y+18,2,8),Color("#867374"))
	for x in [r.position.x+4,r.end.x-6]:
		c.draw_rect(Rect2(x,r.end.y-8,3,4),Color("#a4917b"))
	c.draw_rect(Rect2(r.position.x+2,r.end.y-3,r.size.x-4,2),Color("#e4b877"))
