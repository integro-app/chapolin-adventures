extends RefCounted
const Stage = preload("res://scripts/stage_f05.gd")
# CA-F05-001 • A construção. Atlas coordinates from CA-F05-ART-001.
const Safe = preload("res://scripts/safe_texture.gd")
const ROOT := "res://assets/art/f05/"
const KEYS := ["andaimes", "bairro", "casa", "ceu", "fios", "fundacoes", "interior", "lajes", "mecanismos", "obra", "paredes", "subsolo", "travessia"]
const REGIONS := {
	"laje_esquerda":["lajes",Rect2(0,0,64,60)],
	"laje_centro":["lajes",Rect2(64,0,64,60)],
	"laje_direita":["lajes",Rect2(128,0,64,60)],
	"laje_rachada":["lajes",Rect2(192,0,64,60)],
	"andaime_esquerda":["andaimes",Rect2(0,0,64,18)],
	"andaime_centro":["andaimes",Rect2(64,0,64,18)],
	"andaime_direita":["andaimes",Rect2(128,0,64,18)],
	"andaime_gasto":["andaimes",Rect2(192,0,64,18)],
	"tijolo":["paredes",Rect2(0,0,64,64)],
	"reboco_azulejo":["paredes",Rect2(64,0,64,64)],
	"pedra":["paredes",Rect2(128,0,64,64)],
	"terra":["paredes",Rect2(192,0,64,64)],
	"porta_fechada":["casa",Rect2(36,20,88,136)],
	"porta_aberta":["casa",Rect2(196,20,88,136)],
	"vao_tijolo":["casa",Rect2(350,20,100,136)],
	"arco_rebocado":["casa",Rect2(502,14,116,142)],
	"janela_bruta":["casa",Rect2(36,232,87,84)],
	"janela_florida":["casa",Rect2(194,219,91,97)],
	"pilar_armado":["casa",Rect2(383,160,34,156)],
	"pilar_pronto":["casa",Rect2(541,160,38,156)],
	"frontao":["casa",Rect2(5,405,150,71)],
	"parede_inacabada":["casa",Rect2(170,364,140,112)],
	"sacada":["casa",Rect2(333,390,134,86)],
	"caixa_dagua":["casa",Rect2(511,348,98,128)],
	"escada_madeira":["travessia",Rect2(69,72,22,84)],
	"escada_ferro":["travessia",Rect2(229,72,22,84)],
	"escada_corda":["travessia",Rect2(389,72,22,84)],
	"corda":["travessia",Rect2(549,12,22,144)],
	"elevador":["travessia",Rect2(40,184,80,132)],
	"tablado_suspenso":["travessia",Rect2(187,210,106,106)],
	"carro_trilho":["travessia",Rect2(353,290,94,26)],
	"ponte":["travessia",Rect2(492,267,136,49)],
	"trampolim_alto":["travessia",Rect2(47,440,66,36)],
	"trampolim_baixo":["travessia",Rect2(207,440,66,36)],
	"alcapao_fechado":["travessia",Rect2(366,430,68,46)],
	"alcapao_aberto":["travessia",Rect2(526,430,68,46)],
	"betoneira":["obra",Rect2(32,70,95,86)],
	"carrinho_massa":["obra",Rect2(199,108,82,48)],
	"tijolos":["obra",Rect2(368,107,63,49)],
	"sacos_cimento":["obra",Rect2(531,110,58,46)],
	"mesa_planta":["obra",Rect2(28,252,104,64)],
	"tabuas":["obra",Rect2(190,278,99,38)],
	"carretel":["obra",Rect2(369,254,61,62)],
	"ferramentas":["obra",Rect2(534,280,52,36)],
	"balde_massa":["obra",Rect2(61,436,37,40)],
	"cavalete":["obra",Rect2(200,424,80,52)],
	"garrafa_lanche":["obra",Rect2(382,446,35,30)],
	"capacete":["obra",Rect2(540,428,40,48)],
	"alavanca_esq":["mecanismos",Rect2(60,118,40,38)],
	"alavanca_dir":["mecanismos",Rect2(220,118,40,38)],
	"placa_alta":["mecanismos",Rect2(377,138,46,18)],
	"placa_baixa":["mecanismos",Rect2(537,138,46,18)],
	"portao_fechado":["mecanismos",Rect2(32,184,96,132)],
	"portao_aberto":["mecanismos",Rect2(192,184,96,132)],
	"guincho":["mecanismos",Rect2(364,260,72,56)],
	"contrapeso":["mecanismos",Rect2(545,250,30,66)],
	"checkpoint_apagado":["mecanismos",Rect2(52,390,56,86)],
	"checkpoint_aceso":["mecanismos",Rect2(212,390,56,86)],
	"caixa_inteira":["mecanismos",Rect2(383,442,34,34)],
	"caixa_quebrada":["mecanismos",Rect2(543,442,34,34)],
	"cano_reto":["fundacoes",Rect2(40,130,80,26)],
	"cotovelo":["fundacoes",Rect2(214,105,51,51)],
	"registro":["fundacoes",Rect2(384,88,32,68)],
	"bomba":["fundacoes",Rect2(521,87,78,69)],
	"luminaria":["fundacoes",Rect2(67,277,25,39)],
	"escoramento":["fundacoes",Rect2(187,200,106,116)],
	"grelha":["fundacoes",Rect2(369,255,61,61)],
	"agua":["fundacoes",Rect2(514,301,92,15)],
	"vergalhoes":["fundacoes",Rect2(48,405,64,71)],
	"estrutura_andaime":["fundacoes",Rect2(184,352,112,124)],
	"aviso":["fundacoes",Rect2(378,405,43,71)],
	"argamassa":["fundacoes",Rect2(530,458,59,18)],
}
var textures: Dictionary = {}
var missing: Array[String] = []
var ready := false

func prepare() -> void:
	if ready:
		return
	missing.clear()
	for key in KEYS:
		var tex := Safe.load_texture(ROOT+key+".png")
		if tex==null:
			missing.append(key)
		else:
			textures[key]=tex
	ready=missing.is_empty()
	print("F05 ART | ",textures.size(),"/",KEYS.size()," | ausentes ",missing)

func piece(c: CanvasItem,key: String,r: Rect2,tint: Color=Color.WHITE) -> bool:
	var entry: Array=REGIONS[key]
	var tex: Texture2D=textures.get(entry[0])
	if tex==null:
		return false
	c.draw_texture_rect_region(tex,r,entry[1],tint)
	return true

func panorama(c: CanvasItem,key: String,cam: Vector2,y: float,h: float,speed: float,light: float) -> void:
	var tex: Texture2D=textures.get(key)
	if tex==null or y-cam.y>360 or y+h<cam.y:
		return
	var width := roundf(h*tex.get_width()/tex.get_height())
	var offset := roundf(cam.x*speed)
	var first := floori(offset/width)
	for i in range(first,first+2):
		var x := i*width-offset
		var flip := i%2!=0
		c.draw_texture_rect(tex,Rect2(x,y-cam.y,-width if flip else width,h),false,Color(light,light,light))

func background(c: CanvasItem,cam: Vector2) -> void:
	c.draw_set_transform(Vector2.ZERO,0,Vector2.ONE)
	c.draw_rect(Rect2(0,0,640,360),Color("#181528"))
	panorama(c,"ceu",cam,-360,420,0.12,0.96)
	panorama(c,"bairro",cam,-180,240,0.26,0.78)
	panorama(c,"fios",cam,-225,224,0.44,1.0)
	panorama(c,"interior",cam,60,240,0.26,0.71)
	panorama(c,"subsolo",cam,300,240,0.26,0.85)

# Left edge and baseline of each decoration in world space.
const PROPS := [
	["pilar_armado",142,60,34,156],["parede_inacabada",310,60,140,112],
	["tijolos",451,60,63,49],["tabuas",772,60,99,38],["vergalhoes",1110,60,64,71],
	["vao_tijolo",1220,60,100,136],["sacos_cimento",1530,60,58,46],
	["caixa_dagua",1720,60,98,128],["janela_bruta",2005,60,87,84],
	["parede_inacabada",2340,60,140,112],["guincho",2580,60,72,56],
	["contrapeso",2610,145,30,66],["carretel",3020,60,61,62],
	["betoneira",3340,60,95,86],["tijolos",3530,60,63,49],
	["pilar_pronto",3910,60,38,156],["arco_rebocado",4210,60,116,142],
	["caixa_dagua",4620,60,98,128],
	["capacete",206,300,40,48],
	["carrinho_massa",484,300,82,48],["aviso",594,300,43,71],
	["tijolos",785,300,63,49],["sacos_cimento",1070,300,58,46],
	["betoneira",1170,300,95,86],["balde_massa",1320,300,37,40],
	["ferramentas",1500,300,36,25],["tabuas",1672,300,99,38],
	["porta_fechada",1880,300,88,136],["garrafa_lanche",2110,300,35,30],
	["estrutura_andaime",2590,300,112,124],
	["guincho",2970,300,72,56],["aviso",3315,300,43,71],
	["pilar_pronto",3530,300,38,156],["sacada",3630,160,134,86],
	["argamassa",3740,300,59,18],["janela_florida",3860,238,87,93],
	["arco_rebocado",4180,300,116,142],["pilar_pronto",4550,300,38,156],
	["frontao",4629,178,142,67],
	["escoramento",115,540,106,116],["grelha",394,488,61,61],
	["caixa_quebrada",575,540,34,34],["aviso",1060,540,43,71],
	["luminaria",1410,405,25,39],["tabuas",1600,540,99,38],
	["escoramento",1990,540,106,116],["ferramentas",2310,540,52,36],
	["cano_reto",2760,509,80,26],["cotovelo",2840,509,51,51],
	["registro",2849,458,32,68],["bomba",2860,540,78,69],
	["agua",3090,540,92,15],["luminaria",3240,405,25,39],
	["escoramento",3910,540,106,116],
	["agua",4090,540,92,15],["bomba",4550,540,78,69]
]

func architecture(c: CanvasItem,cam: Vector2,hero: Vector2) -> void:
	var view := Rect2(cam,Vector2(640,360))
	for x in [0,1792,4480]:
		for i in range(5):
			for j in range(3):
				var tile := Rect2(x+i*64,108+j*64,64,64)
				if view.intersects(tile):
					piece(c,"reboco_azulejo" if j==2 else "tijolo",tile,Color("#af998f"))
	for p in PROPS:
		var r := Rect2(p[1],p[2]-p[4],p[3],p[4])
		if view.intersects(r):
			piece(c,p[0],r,Color("#e2d6cd"))
	for shaft in c.ladders:
		if shaft.position.y!=300:
			continue
		var x: float=shaft.get_center().x
		var hatch := Rect2(x-24,274,48,26)
		if view.intersects(hatch):
			piece(c,"alcapao_aberto" if absf(hero.x-x)<30 and hero.y>=296 else "alcapao_fechado",hatch)

func panel(c: CanvasItem,key: String,r: Rect2,index: int,tint: Color=Color.WHITE) -> void:
	var tex: Texture2D=textures.get(key)
	if tex!=null:
		c.draw_texture_rect_region(tex,r,Rect2(64*index,0,64,tex.get_height()),tint)
	else:
		c.draw_rect(r,Color("#785344"))

func surface(c: CanvasItem,r: Rect2,floor_surface: bool,cam: Vector2) -> void:
	var view := Rect2(cam,Vector2(640,360))
	if not floor_surface and r.size.y==1.0:
		for prop in Stage.SCENERY_SUPPORTS:
			if r!=Stage.scenery_surface(prop):
				continue
			if view.intersects(prop.sprite):
				piece(c,prop.asset,prop.sprite)
				c.draw_rect(r,Color(0.92,0.76,0.51,0.38))
			return
	if not view.intersects(r.grow_individual(0,92,0,0)):
		return
	var below := r.position.y>=540
	var key := "paredes" if below else ("lajes" if floor_surface else "andaimes")
	if r.size.x==154:
		if r.position.y==170:
			piece(c,"tablado_suspenso",Rect2(r.position-Vector2(0,92),Vector2(r.size.x,110)))
		else:
			piece(c,"ponte",Rect2(r.position-Vector2(0,36),Vector2(r.size.x,54)))
	var count := ceili(r.size.x/64.0)
	var step := r.size.x/count
	for i in range(maxi(0,floori((cam.x-r.position.x)/step)),mini(count,ceili((cam.x+640-r.position.x)/step))):
		var idx := 0 if i==0 else (2 if i==count-1 else (3 if i%5==3 else 1))
		panel(c,key,Rect2(r.position+Vector2(i*step,0),Vector2(step,r.size.y)),(3 if i%8 in [0,1] else 2) if below else idx)
	c.draw_line(r.position,Vector2(r.end.x,r.position.y),Color("#eac38a"),1)

func ladder(c: CanvasItem,r: Rect2,cam: Vector2) -> void:
	if not r.intersects(Rect2(cam,Vector2(640,360))):
		return
	var key := "escada_corda" if r.size.y<150 else ("escada_ferro" if r.position.y==300 else "escada_madeira")
	var n := roundi(r.size.y/80.0)
	for i in range(n):
		piece(c,key,Rect2(r.position+Vector2(0,i*r.size.y/n),Vector2(r.size.x,r.size.y/n)))

func spring(c: CanvasItem,r: Rect2,pulse: float) -> void:
	piece(c,"trampolim_baixo" if pulse>0.45 else "trampolim_alto",Rect2(r.position,Vector2(r.size.x,36)))

func machine(c: CanvasItem,r: Rect2,spec: Dictionary,cam: Vector2,held: bool) -> void:
	if spec.axis=="y":
		for x in [r.position.x+6,r.end.x-6]:
			c.draw_line(Vector2(x,spec.min_y-128),Vector2(x,spec.max_y+12),Color("#957457"),3)
		piece(c,"guincho",Rect2(r.get_center().x-20,spec.min_y-172,40,44))
		c.draw_line(Vector2(r.get_center().x,spec.min_y-128),r.get_center()-Vector2(0,126),Color("#ce9959"),2)
		piece(c,"elevador",Rect2(r.position-Vector2(0,122),Vector2(r.size.x,136)))
	else:
		piece(c,"carro_trilho",Rect2(r.position,Vector2(r.size.x,27)))
	c.draw_line(r.position,Vector2(r.end.x,r.position.y),Color("#f2c781"),2)
	c.draw_circle(r.position+Vector2(6,5),2,Color("#ef7954") if held else Color("#91ffb2"))

	if (spec.label=="GUINCHO" or spec.label=="VIGA MÓVEL") and Rect2(cam,Vector2(640,360)).intersects(r.grow(45)):
		var label_position:=r.position+Vector2(4,27)
		c.draw_string(ThemeDB.fallback_font,label_position,spec.label,HORIZONTAL_ALIGNMENT_LEFT,-1,10,Color("#f4d29a"))
