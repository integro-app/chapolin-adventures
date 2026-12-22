extends RefCounted
const Stage = preload("res://scripts/stage_f04.gd")
# CA-F04-001 • rects in the four 720×540 atlases, excluding transparent gutters.
const Safe = preload("res://scripts/safe_texture.gd")
const ROOT := "res://assets/art/f04/"
const KEYS := ["palco","passarela","paineis","camarins","plataformas","aderecos","mecanismos","plateia","camarotes","cortinas","sotao","oficina"]
const REGIONS := {
	"porta_estrela_fechada":["camarins",Rect2(36,7,108,170)],
	"porta_lua_fechada":["camarins",Rect2(216,7,107,171)],
	"porta_estrela_aberta":["camarins",Rect2(388,2,124,176)],
	"porta_lua_aberta":["camarins",Rect2(568,2,123,176)],
	"penteadeira_estrela":["camarins",Rect2(17,184,144,174)],
	"penteadeira_lua":["camarins",Rect2(198,182,143,176)],
	"guarda_roupa":["camarins",Rect2(367,182,165,176)],
	"arara":["camarins",Rect2(547,183,166,174)],
	"arco_estrela":["camarins",Rect2(2,364,175,170)],
	"arco_lua":["camarins",Rect2(182,365,175,170)],
	"espelho":["camarins",Rect2(390,362,119,175)],
	"painel_cidade":["camarins",Rect2(542,369,175,162)],
	"escada_madeira":["plataformas",Rect2(63,2,53,176)],
	"escada_ferro":["plataformas",Rect2(244,3,50,174)],
	"escada_corda":["plataformas",Rect2(418,2,63,176)],
	"corda":["plataformas",Rect2(607,2,45,176)],
	"elevador":["plataformas",Rect2(16,182,146,176)],
	"plataforma_suspensa":["plataformas",Rect2(191,183,157,174)],
	"carro_trilho":["plataformas",Rect2(362,245,176,49)],
	"ponte":["plataformas",Rect2(543,223,175,93)],
	"trampolim_estendido":["plataformas",Rect2(3,392,173,116)],
	"trampolim_comprimido":["plataformas",Rect2(183,392,174,116)],
	"alcapao_fechado":["plataformas",Rect2(366,402,168,133)],
	"alcapao_aberto":["plataformas",Rect2(543,365,174,170)],
	"microfone":["aderecos",Rect2(51,2,77,176)],
	"monitor_de_palco":["aderecos",Rect2(182,30,175,119)],
	"toca_discos":["aderecos",Rect2(363,4,174,172)],
	"cabideiro":["aderecos",Rect2(585,2,90,176)],
	"bau_estrela":["aderecos",Rect2(2,201,175,137)],
	"bau_lua":["aderecos",Rect2(183,201,174,137)],
	"caixa":["aderecos",Rect2(363,188,174,164)],
	"carrinho_bagagem":["aderecos",Rect2(543,188,174,164)],
	"mascaras":["aderecos",Rect2(3,363,173,174)],
	"banco":["aderecos",Rect2(184,363,171,174)],
	"arandela":["aderecos",Rect2(363,368,174,164)],
	"prateleira":["aderecos",Rect2(546,362,167,175)],
	"alavanca_esquerda":["mecanismos",Rect2(4,11,172,157)],
	"alavanca_direita":["mecanismos",Rect2(183,11,174,157)],
	"placa_alta":["mecanismos",Rect2(367,22,166,136)],
	"placa_baixa":["mecanismos",Rect2(543,22,174,136)],
	"portao_fechado":["mecanismos",Rect2(10,183,160,174)],
	"portao_aberto":["mecanismos",Rect2(190,183,160,174)],
	"roldana":["mecanismos",Rect2(369,183,161,174)],
	"contrapeso":["mecanismos",Rect2(596,183,67,174)],
	"checkpoint_apagado":["mecanismos",Rect2(23,363,134,174)],
	"checkpoint_aceso":["mecanismos",Rect2(203,362,134,175)],
	"passagem_fechada":["mecanismos",Rect2(367,363,165,174)],
	"passagem_aberta":["mecanismos",Rect2(547,362,165,175)],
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
	print("F04 ART | ",textures.size(),"/",KEYS.size()," | ausentes ",missing)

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
	var width := h*3.0
	var offset := roundf(cam.x*speed)
	var first := floori(offset/width)
	for i in range(first,first+2):
		var x := i*width-offset
		var flip := i%2!=0
		c.draw_texture_rect(tex,Rect2(x,y-cam.y,-width if flip else width,h),false,Color(light,light,light))

func background(c: CanvasItem,cam: Vector2) -> void:
	c.draw_set_transform(Vector2.ZERO,0,Vector2.ONE)
	c.draw_rect(Rect2(0,0,640,360),Color("#181528"))
	panorama(c,"sotao",cam,-240,300,0.26,0.78)
	panorama(c,"plateia",cam,60,240,0.12,0.72)
	panorama(c,"camarotes",cam,60,240,0.26,0.73)
	panorama(c,"cortinas",cam,60,240,0.44,0.98)
	panorama(c,"oficina",cam,300,240,0.26,0.76)

const PROPS := [
	["penteadeira_estrela",22,300,103,124],["arco_estrela",227,300,164,167],
	["cabideiro",687,300,56,114],
	["monitor_de_palco",915,300,49,34],["microfone",1070,300,36,86],
	["painel_cidade",1130,300,149,138],["mascaras",1418,218,76,74],
	["toca_discos",1442,300,78,78],
	["espelho",1810,300,48,80],["espelho",2220,300,90,138],
	["arandela",2330,164,36,32],["espelho",2388,300,90,138],
	["arara",2938,300,92,97],["guarda_roupa",3225,300,111,124],
	["carrinho_bagagem",3428,300,84,76],["penteadeira_lua",3668,300,103,124],
	["arco_lua",3864,300,164,167],
	["prateleira",202,540,118,124],["painel_cidade",340,540,115,108],
	["arara",1950,540,107,120],["cabideiro",2564,540,55,109],
	["guarda_roupa",3290,540,108,119],["prateleira",4173,540,121,125],
	["roldana",414,-58,52,56],["contrapeso",472,32,22,61],
	["roldana",1384,-60,54,60],["contrapeso",1442,48,22,62],
	["roldana",3340,-62,50,55],["contrapeso",3300,18,22,64]
]

func architecture(c: CanvasItem,cam: Vector2,hero: Vector2) -> void:
	var view := Rect2(cam,Vector2(640,360))
	for x in [0,3648]:
		if view.intersects(Rect2(x,87,448,213)):
			for i in range(7):
				panel(c,"paineis",Rect2(x+i*64,87,64,213),1 if x==0 else 0,Color("#8c7d91"))
	for p in PROPS:
		var r := Rect2(p[1],p[2]-p[4],p[3],p[4])
		if view.intersects(r):
			piece(c,p[0],r,Color("#dfd4cf"))
	for x in [309,3946]:
		var door := Rect2(x-38,182,76,118)
		if view.intersects(door):
			var close := absf(hero.x-x)<48 and absf(hero.y-300)<10
			piece(c,("porta_estrela_" if x==309 else "porta_lua_")+("aberta" if close else "fechada"),door)
	for x in [661,992,1871,2921,4051]:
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
	if r.size.y==1.0:
		for prop in Stage.SUPPORT_PROPS:
			if r==prop.top:
				if view.intersects(prop.art):
					piece(c,prop.asset,prop.art)
					c.draw_rect(r,Color(0.91,0.74,0.49,0.42))
				return
	if not view.intersects(r):
		return
	var below := r.position.y>=540
	var key := "paineis" if below else ("palco" if floor_surface else "passarela")
	if r.size.x==154:
		if r.position.y==170:
			piece(c,"plataforma_suspensa",Rect2(r.position-Vector2(0,92),Vector2(r.size.x,110)))
		else:
			piece(c,"ponte",Rect2(r.position-Vector2(0,36),Vector2(r.size.x,54)))
	var count := ceili(r.size.x/64.0)
	var step := r.size.x/count
	for i in range(maxi(0,floori((cam.x-r.position.x)/step)),mini(count,ceili((cam.x+640-r.position.x)/step))):
		var idx := 0 if i==0 else (2 if i==count-1 else (3 if i%5==3 else 1))
		panel(c,key,Rect2(r.position+Vector2(i*step,0),Vector2(step,r.size.y)),3 if below else idx)
	c.draw_line(r.position,Vector2(r.end.x,r.position.y),Color("#eac38a"),1)

func ladder(c: CanvasItem,r: Rect2,cam: Vector2) -> void:
	if not r.intersects(Rect2(cam,Vector2(640,360))):
		return
	var key := "escada_corda" if r.size.y<150 else ("escada_ferro" if r.position.y==300 else "escada_madeira")
	var n := roundi(r.size.y/80.0)
	for i in range(n):
		piece(c,key,Rect2(r.position+Vector2(0,i*r.size.y/n),Vector2(r.size.x,r.size.y/n)))

func spring(c: CanvasItem,r: Rect2,pulse: float) -> void:
	piece(c,"trampolim_comprimido" if pulse>0.45 else "trampolim_estendido",Rect2(r.position,Vector2(r.size.x,36)))

func machine(c: CanvasItem,r: Rect2,spec: Dictionary,_cam: Vector2,held: bool) -> void:
	if spec.axis=="y":
		for x in [r.position.x+6,r.end.x-6]:
			c.draw_line(Vector2(x,spec.min_y-128),Vector2(x,spec.max_y+12),Color("#957457"),3)
		piece(c,"roldana",Rect2(r.get_center().x-20,spec.min_y-172,40,44))
		c.draw_line(Vector2(r.get_center().x,spec.min_y-128),r.get_center()-Vector2(0,126),Color("#ce9959"),2)
		piece(c,"elevador",Rect2(r.position-Vector2(0,122),Vector2(r.size.x,136)))
	else:
		piece(c,"carro_trilho",Rect2(r.position,Vector2(r.size.x,27)))
	c.draw_line(r.position,Vector2(r.end.x,r.position.y),Color("#f2c781"),2)
	c.draw_circle(r.position+Vector2(6,5),2,Color("#ef7954") if held else Color("#91ffb2"))
