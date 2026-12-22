extends RefCounted
# CA-STAGE-SELECTOR-001. Catalog is independent of campaign progression.
const WORLDS := [
	{"name":"Cidade de Papelão e Estúdios","short":"PAPELÃO E ESTÚDIOS","first":1,"last":8},
	{"name":"Vizinhanças e Aventuras Urbanas","short":"VIZINHANÇAS","first":9,"last":16},
	{"name":"Hospital e Dr. Chapatin","short":"HOSPITAL","first":17,"last":22},
	{"name":"Mistérios e Casas Assombradas","short":"MISTÉRIOS","first":23,"last":30},
	{"name":"Velho Oeste","short":"VELHO OESTE","first":31,"last":38},
	{"name":"Fazendas, Florestas e Pântanos","short":"FAZENDAS E MATAS","first":39,"last":45},
	{"name":"Egito e Pirâmides","short":"EGITO","first":46,"last":50},
	{"name":"Reinos, Lendas e Contos","short":"REINOS E CONTOS","first":51,"last":58},
	{"name":"Inventos e Nanicolina","short":"INVENTOS","first":59,"last":66},
	{"name":"Espaço Sideral","short":"ESPAÇO","first":67,"last":72},
	{"name":"Montanhas e Terras Geladas","short":"MONTANHAS","first":73,"last":76},
	{"name":"Prisões e Minas","short":"PRISÕES E MINAS","first":77,"last":82},
	{"name":"Acapulco, Praias e Ilhas","short":"ACAPULCO E ILHAS","first":83,"last":88},
	{"name":"Piratas do Caribe","short":"PIRATAS","first":89,"last":94},
	{"name":"O Reino de Alma Negra","short":"ALMA NEGRA","first":95,"last":100}
]
const TITLES := {1:"Quem poderá me defender?",2:"O show deve continuar",3:"O ventríloquo",4:"Irmãos gêmeos",5:"A construção",6:"A oficina dos atrapalhados",7:"Operação Tripa Seca",8:"Um bairro muito tranquilo",9:"Goteiras",50:"Ser pequeno tem as suas vantagens",100:"Não contavam com a minha astúcia!"}
const AVAILABLE := {1:"play",2:"play",3:"play",4:"play",5:"play",6:"play",7:"play",8:"play",9:"play"}
const BACK := Rect2(14,312,104,36)
const WORLDS_BUTTON := Rect2(126,312,116,36)
const PREV := Rect2(392,312,112,36)
const NEXT := Rect2(512,312,114,36)
const ART_REFERENCE := 101
const ANIMATION_LAB := 102
const LAB_BUTTON := Rect2(444,31,182,25)
const ART_BUTTON := Rect2(250,312,134,36)
const NO_ACTION := -2
const CLOSE := -1
var world := 0
var overview := false
var focus := 0

static func kind(stage: int) -> String:
	return String(AVAILABLE.get(stage,"planned"))

static func title(stage: int) -> String:
	return String(TITLES.get(stage,"Fase %02d" % stage))

func choose_world(index: int) -> void:
	world = clampi(index,0,WORLDS.size()-1)
	focus = 0
	overview = false

func stage_count() -> int:
	return int(WORLDS[world]["last"])-int(WORLDS[world]["first"])+1

func world_rect(i: int) -> Rect2:
	return Rect2(14+float(i%5)*124,77+float(floori(float(i)/5.0))*72,116,65)

func stage_rect(i: int) -> Rect2:
	return Rect2(14+float(i%2)*310,82+float(floori(float(i)/2.0))*55,302,49)

func selected_stage() -> int:
	return int(WORLDS[world]["first"])+focus

func button(canvas: CanvasItem, rect: Rect2, label: String, active: bool = true) -> void:
	canvas.draw_rect(rect,Color("#5e4b40") if active else Color("#2e2b39"))
	canvas.draw_rect(rect.grow(-2),Color("#3b3443") if active else Color("#272633"))
	canvas.draw_string(ThemeDB.fallback_font,rect.position+Vector2(0,23),label,HORIZONTAL_ALIGNMENT_CENTER,rect.size.x,12,Color("#f4ddbb") if active else Color("#8c8390"))

func draw_on(canvas: CanvasItem, record: Dictionary) -> void:
	var font := ThemeDB.fallback_font
	canvas.draw_rect(Rect2(0,0,640,360),Color("#191a29"))
	canvas.draw_rect(Rect2(0,0,640,62),Color("#342936"))
	canvas.draw_rect(Rect2(0,60,640,2),Color("#c99b65"))
	canvas.draw_string(font,Vector2(15,24),"SELECIONAR FASE",HORIZONTAL_ALIGNMENT_LEFT,-1,21,Color("#f7d6a1"))
	canvas.draw_string(font,Vector2(15,43),"MODO DE TESTE  •  15 MUNDOS  /  100 FASES",HORIZONTAL_ALIGNMENT_LEFT,-1,11,Color("#d4bca5"))
	canvas.draw_string(font,Vector2(381,25),"TESTES NÃO ALTERAM O SAVE",HORIZONTAL_ALIGNMENT_LEFT,244,11,Color("#a8d3b8"))
	button(canvas,LAB_BUTTON,"LAB. ANIMAÇÕES")
	if overview:
		for i in range(WORLDS.size()):
			var w: Dictionary = WORLDS[i]
			var rect: Rect2 = world_rect(i)
			canvas.draw_rect(rect,Color("#957149") if i==focus else Color("#423a49"))
			canvas.draw_rect(rect.grow(-2),Color("#282838"))
			canvas.draw_string(font,rect.position+Vector2(8,18),"MUNDO %02d" % (i+1),HORIZONTAL_ALIGNMENT_LEFT,100,13,Color("#f5d5a6"))
			canvas.draw_string(font,rect.position+Vector2(8,35),String(w["short"]),HORIZONTAL_ALIGNMENT_LEFT,104,9,Color("#eadace"))
			canvas.draw_string(font,rect.position+Vector2(8,52),"%02d–%02d" % [w["first"],w["last"]],HORIZONTAL_ALIGNMENT_LEFT,100,11,Color("#b1a4a5"))
		button(canvas,BACK,"VOLTAR")
		return
	var w: Dictionary = WORLDS[world]
	canvas.draw_string(font,Vector2(15,75),"MUNDO %02d  •  %s" % [world+1,w["name"]],HORIZONTAL_ALIGNMENT_LEFT,610,11,Color("#e8c99f"))
	for i in range(stage_count()):
		var stage: int = int(w["first"])+i
		var type: String = kind(stage)
		var rect: Rect2 = stage_rect(i)
		var accent := Color("#81c29e") if type=="play" else (Color("#deb47d") if type=="cast" else Color("#8f8594"))
		canvas.draw_rect(rect,accent if i==focus else Color("#48414e"))
		canvas.draw_rect(rect.grow(-2),Color("#2c3440") if type!="planned" else Color("#272735"))
		canvas.draw_string(font,rect.position+Vector2(10,21),"%02d" % stage,HORIZONTAL_ALIGNMENT_LEFT,40,20,accent)
		canvas.draw_string(font,rect.position+Vector2(51,19),title(stage),HORIZONTAL_ALIGNMENT_LEFT,242,13,Color("#eee1d4"))
		var status: String = ("GOLD  •  TESTAR FASE" if stage==1 else "MASTER / RUN 003  •  TESTAR FASE") if type=="play" else "PLANEJADA"
		if stage==9:
			status = "GOTEIRAS  •  TESTAR FASE"
		if stage==8:
			status = "BAIRRO • TESTAR FASE"
		if stage in [3,4,5]:
			status = "CENÁRIO / TESTE DE PERCURSO"
		if stage==1 and not record.is_empty():
			status += "  |  RANK "+String(record.get("best_rank","--"))
		canvas.draw_string(font,rect.position+Vector2(51,36),status,HORIZONTAL_ALIGNMENT_LEFT,242,10,accent)
	button(canvas,BACK,"VOLTAR")
	button(canvas,WORLDS_BUTTON,"MUNDOS")
	button(canvas,ART_BUTTON,"CENA MESTRE")
	button(canvas,PREV,"< ANTERIOR",world>0)
	button(canvas,NEXT,"PRÓXIMO >",world<WORLDS.size()-1)

func handle(pos: Vector2) -> int:
	if LAB_BUTTON.has_point(pos):
		return ANIMATION_LAB
	if BACK.has_point(pos):
		if overview:
			choose_world(world)
			return NO_ACTION
		return CLOSE
	if overview:
		for i in range(WORLDS.size()):
			if world_rect(i).has_point(pos):
				choose_world(i)
				break
		return NO_ACTION
	if ART_BUTTON.has_point(pos):
		return ART_REFERENCE
	if WORLDS_BUTTON.has_point(pos):
		overview = true
		focus = world
		return NO_ACTION
	if PREV.has_point(pos):
		choose_world(world-1)
		return NO_ACTION
	if NEXT.has_point(pos):
		choose_world(world+1)
		return NO_ACTION
	for i in range(stage_count()):
		if stage_rect(i).has_point(pos):
			focus = i
			return selected_stage() if kind(selected_stage())!="planned" else NO_ACTION
	return NO_ACTION

func navigate(dx: int, dy: int) -> void:
	if overview:
		focus = clampi(focus+dx+dy*5,0,WORLDS.size()-1)
	else:
		focus = clampi(focus+dx+dy*2,0,stage_count()-1)

func activate() -> int:
	if overview:
		choose_world(focus)
		return NO_ACTION
	return selected_stage() if kind(selected_stage())!="planned" else NO_ACTION

func back() -> int:
	if overview:
		choose_world(world)
		return NO_ACTION
	return CLOSE
