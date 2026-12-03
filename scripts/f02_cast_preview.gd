extends RefCounted
# Standalone non-gameplay cast review, not part of the F01 collision world.
const ROOT := "res://assets/characters/film_guests/"
const Scale = preload("res://scripts/character_scale.gd")
const IDS := ["gordo","magro","pantera","professor_aloprado","frankenstein"]
const ACTORS := ["edgar_vivar","chapolin","ramon_valdes","carlos_villagran","ruben_aguirre"]
const NAMES := ["Gordo","Magro","Pantera","Professor","Frankenstein"]
const MODES := ["idle","walk","gag","reaction"]
const MODE_NAMES := ["PARADO","CAMINHAR","GAG","REAÇÃO"]
const BACK := Rect2(12,307,100,40)
var actors: Dictionary = {}
var loaded := false
var mode := 0
var started_at := 0.0

var pending_entries: Array = []
var pending_index := 0

func begin_prepare() -> void:
	actors.clear()
	loaded=false
	pending_entries.clear()
	pending_index=0
	var f := FileAccess.open(ROOT+"manifest.json",FileAccess.READ)
	if f==null:
		loaded=true
		return
	var parsed: Variant = JSON.parse_string(f.get_as_text())
	f.close()
	if not parsed is Dictionary:
		loaded=true
		return
	var entries: Variant = parsed.get("actors",[])
	if entries is Array:
		pending_entries=entries
	loaded=pending_entries.is_empty()

func prepare_next_actor() -> void:
	if pending_index>=pending_entries.size():
		loaded=true
		return
	var entry: Variant = pending_entries[pending_index]
	pending_index+=1
	_prepare_actor(entry)
	loaded=pending_index>=pending_entries.size()

func prepare() -> void:
	begin_prepare()
	for _i in range(pending_entries.size()):
		prepare_next_actor()

func _prepare_actor(entry: Variant) -> void:
	if not entry is Dictionary:
		return
	var id: String = String(entry.get("id",""))
	if not id in IDS:
		return
	var body_px: float = float(entry.get("idle_body_px",0))
	if body_px<1.0:
		return
	var animations: Dictionary = {}
	for spec in entry.get("anims",[]):
		var key: String = String(spec.get("id",""))
		if not key in MODES:
			continue
		var path: String = ROOT+id+"/"+key+".png"
		var tex: Texture2D = null
		if ResourceLoader.exists(path,"Texture2D"):
			tex=load(path) as Texture2D
		elif FileAccess.file_exists(path):
			var img := Image.load_from_file(path)
			if img!=null and not img.is_empty():
				tex=ImageTexture.create_from_image(img)
		var cell: Array = spec.get("cell",[])
		var anchor: Array = spec.get("anchor",[])
		if tex == null or cell.size()!=2 or anchor.size()!=2:
			continue
		var size := Vector2(float(cell[0]),float(cell[1]))
		if size.x<=0 or size.y<=0 or tex.get_width()!=int(size.x)*8 or tex.get_height()!=int(size.y):
			continue
		animations[key] = {"tex":tex,"size":size,"anchor":Vector2(float(anchor[0]),float(anchor[1])),"fps":clampf(float(spec.get("fps",6)),1,20),"scale":clampf(float(spec.get("scale_correction",1)),0.5,2)}
	if animations.has("idle"):
		actors[id] = {"body_px":body_px,"animations":animations}

func set_mode(index: int, clock: float) -> void:
	mode = clampi(index,0,MODES.size()-1)
	started_at = clock

func draw_on(canvas: CanvasItem, clock: float, hero_texture: Texture2D) -> void:
	var font := ThemeDB.fallback_font
	canvas.draw_rect(Rect2(0,0,640,360),Color("#1b1a29"))
	canvas.draw_rect(Rect2(0,0,640,48),Color("#322835"))
	canvas.draw_string(font,Vector2(18,24),"FASE 02  /  ELENCO CINEMATOGRÁFICO",HORIZONTAL_ALIGNMENT_LEFT,-1,20,Color("#f5d6a5"))
	canvas.draw_string(font,Vector2(18,41),"SALA DE TESTES CA-16  |  F01 GOLD PRESERVADA",HORIZONTAL_ALIGNMENT_LEFT,-1,10,Color("#c3ae9f"))
	canvas.draw_rect(Rect2(0,253,640,3),Color("#94704e"))
	canvas.draw_rect(Rect2(0,256,640,43),Color("#392f37"))
	if actors.is_empty():
		canvas.draw_string(font,Vector2(30,135),"Instale o pacote de sprites CA-F02-CAST-PREVIEW-001.",HORIZONTAL_ALIGNMENT_LEFT,580,17,Color("#f4d6aa"))
		canvas.draw_string(font,Vector2(30,165),"Depois reabra o projeto no Godot para importar os PNGs.",HORIZONTAL_ALIGNMENT_LEFT,580,13,Color.WHITE)
	else:
		var elapsed: float = maxf(0.0,clock-started_at)
		for i in range(IDS.size()):
			var id: String = IDS[i]
			var x: float = 64.0+float(i)*128.0
			canvas.draw_string(font,Vector2(x-60,275),NAMES[i],HORIZONTAL_ALIGNMENT_CENTER,120,12,Color("#f8e6d5"))
			canvas.draw_string(font,Vector2(x-60,289),"%.2f m" % Scale.meters(ACTORS[i]),HORIZONTAL_ALIGNMENT_CENTER,120,10,Color("#c6ac96"))
			if not actors.has(id):
				canvas.draw_string(font,Vector2(x-60,190),"SEM ASSET",HORIZONTAL_ALIGNMENT_CENTER,120,11,Color("#d2a58a"))
				continue
			var actor: Dictionary = actors[id]
			var anims: Dictionary = actor["animations"]
			var key: String = MODES[mode]
			if not anims.has(key):
				key = "idle"
				canvas.draw_string(font,Vector2(x-60,65),"POSE BASE",HORIZONTAL_ALIGNMENT_CENTER,120,9,Color("#c6ac96"))
			var spec: Dictionary = anims[key]
			var tex: Texture2D = spec["tex"]
			var size: Vector2 = spec["size"]
			var anchor: Vector2 = spec["anchor"]
			var factor: float = 145.0*Scale.scale_against_chapolin(ACTORS[i])/float(actor["body_px"])*float(spec["scale"])
			var frame: int = floori(elapsed*float(spec["fps"]))
			if key in ["gag","reaction"]:
				frame = mini(7,frame)
			else:
				frame = posmod(frame,8)
			canvas.draw_texture_rect_region(tex,Rect2(Vector2(x,253)-anchor*factor,size*factor),Rect2(Vector2(float(frame)*size.x,0),size),Color.WHITE,false,true)
	canvas.draw_rect(BACK,Color("#554655"))
	canvas.draw_string(font,Vector2(12,333),"VOLTAR",HORIZONTAL_ALIGNMENT_CENTER,100,13,Color.WHITE)
	for i in range(MODES.size()):
		var rect := Rect2(120+float(i)*128,307,122,40)
		canvas.draw_rect(rect,Color("#9a714b") if i==mode else Color("#453d4d"))
		canvas.draw_string(font,rect.position+Vector2(0,25),MODE_NAMES[i],HORIZONTAL_ALIGNMENT_CENTER,rect.size.x,12,Color.WHITE)

func handle(pos: Vector2, clock: float) -> bool:
	if BACK.has_point(pos):
		return false
	for i in range(MODES.size()):
		if Rect2(120+float(i)*128,307,122,40).has_point(pos):
			set_mode(i,clock)
			break
	return true
