extends RefCounted
# Independent inspection tool. Never changes gameplay, save, or source art.
const Catalog = preload("res://scripts/animation_catalog.gd")
const Motion = preload("res://scripts/hero_motion_002.gd")
const Acting = preload("res://scripts/hero_motion_002b.gd")
var new_art := false
const Idle = preload("res://scripts/hero_rebuild_001.gd")
const Run = preload("res://scripts/hero_rebuild_003.gd")
var candidate_run := true
const Walk = preload("res://scripts/hero_rebuild_004.gd")
var candidate_walk := true
const Scale = preload("res://scripts/character_scale.gd")
const Refined001 = preload("res://scripts/hero_ca16_refined_001.gd")
const Alert011 = preload("res://scripts/hero_rebuild_011.gd")
const Run006 = preload("res://scripts/hero_rebuild_006.gd")
const Jump005 = preload("res://scripts/hero_rebuild_005.gd")
const Start007 = preload("res://scripts/hero_rebuild_007.gd")
const Stop009 = preload("res://scripts/hero_rebuild_009.gd")
var gameplay_pack := true
var approved_idle := true
const COMPARE := Rect2(500,78,120,32)
var refined := true
const Cast = preload("res://scripts/f02_cast_002.gd")
const Tripa = preload("res://scripts/tripa_seca_frames.gd")
const ACTORS := ["chapolin","assistant","technician","hatch","rubi","violeta","tripa_seca"]
const NAMES := ["Chapolin","Assistente de cenário","Técnico de bastidores","Capanga de escotilha","Rubi","Violeta","Tripa Seca"]
const SPEEDS := [0.25,0.5,0.75,1.0,1.25,1.5,2.0]
const ACTION_NAMES := {"button_press":"Pressionar botão","lever_push":"Empurrar alavanca","valve_turn":"Girar válvula","lever_pull":"Acionar alavanca","idle":"Espera","walk":"Caminhada","run":"Corrida","alert":"Preparação","attack":"Ataque","recover":"Recuperação","hurt":"Dano","death":"Derrota","drop":"Queda / aterrissagem","react":"Reação","prepare":"Preparar beijo","kiss":"Beijo","jump":"Salto","fall":"Queda","land":"Aterrissagem","run_start":"Início corrida","run_stop":"Frenagem","crouch":"Agachar","crawl":"Engatinhar","ladder":"Escada","rope":"Corda","ledge":"Agarrar borda","ledge_climb":"Subir borda","love":"Apaixonado","victory":"Vitória"}
const BACK := Rect2(8,8,85,30)
const ACTOR_PREV := Rect2(12,72,32,34)
const ACTOR_NEXT := Rect2(218,72,32,34)
const STATE_PREV := Rect2(12,128,32,34)
const STATE_NEXT := Rect2(218,128,32,34)
const PREV := Rect2(12,310,66,40)
const PLAY := Rect2(84,310,80,40)
const NEXT := Rect2(170,310,66,40)
const SLOW := Rect2(242,310,48,40)
const FAST := Rect2(374,310,48,40)
const MIRROR := Rect2(428,310,98,40)
const LOOP := Rect2(532,310,96,40)
const GRID := Rect2(12,174,114,34)
const RESET := Rect2(136,174,114,34)
var actor_index := 0
var state_index := 0
var states: Array[String] = []
var spec: Dictionary = {}
var tex: Texture2D
var cast = Cast.new()
var hero_textures: Dictionary = {}
var tripa_textures: Dictionary = {}
var tripa_scale := 1.0
var frame_index := 0
var elapsed := 0.0
var playing := false
var looping := true
var speed_index := 3
var direction := 1.0
var show_grid := true
var last_press := Vector2(-999,-999)
var last_press_ms := -1000

static func states_for(actor: String) -> Array[String]:
	var list: Array[String] = []
	if actor=="chapolin":
		list.assign(Catalog.chapolin_states())
		for action in Refined001.SPECS.keys():
			list.append("refined_"+String(action))
	elif actor=="tripa_seca":
		list.assign(Catalog.enemy_states(actor))
	else:
		list.assign(Cast.COUNTS.get(actor,{}).keys())
	if list.has("idle"):
		list.erase("idle")
		list.push_front("idle")
	return list

static func spec_for(actor: String,state: String) -> Dictionary:
	if actor=="chapolin":
		if state.begins_with("refined_"):
			return Refined001.spec(state.trim_prefix("refined_"))
		return Catalog.chapolin_spec(state).duplicate()
	if actor=="tripa_seca":
		return Catalog.enemy_spec(actor,state).duplicate()
	var count: int = int(Cast.COUNTS.get(actor,{}).get(state,0))
	if count<=0:
		return {}
	var fps: float = 6.0 if state=="idle" else (10.0 if state=="walk" else (12.0 if state=="run" else 10.0))
	var loop: bool = state in ["idle","walk","run"]
	# Preview timing; event-controlled gameplay states retain their real timers.
	return {"path":Cast.ROOT+actor+"_"+state+".png","first":0,"frames":count,"atlas_frames":count,"fps":fps,"loop":loop}

# Inspect exactly the atlas and spatial calibration selected in gameplay.
# Air poses here are an inspection sequence, not a simulated jump trajectory.
static func gameplay_spec(action: String) -> Dictionary:
	var atlas: GDScript
	var first := 0
	var count_frames := 8
	var rate := 10.0
	var loop := false
	var label_id := ""
	match action:
		"button_press":
			return {"path":"res://assets/chapolin/ca16_interactions/button_press.png","first":0,"frames":6,"atlas_frames":6,"fps":10.0,"loop":false,"body_px":100.0,"label":"CA16 BOTÃO 001"}
		"lever_push":
			return {"path":"res://assets/chapolin/ca16_interactions/lever_push.png","first":0,"frames":6,"atlas_frames":6,"fps":10.0,"loop":false,"body_px":100.0,"label":"CA16 ALAVANCA ESQ"}
		"valve_turn":
			return {"path":"res://assets/chapolin/ca16_interactions/valve_turn.png","first":0,"frames":8,"atlas_frames":8,"fps":10.0,"loop":false,"body_px":100.0,"label":"CA16 VÁLVULA 001"}
		"lever_pull":
			return {"path":"res://assets/chapolin/ca16_interactions/lever_pull.png","first":0,"frames":6,"atlas_frames":6,"fps":10.0,"loop":false,"body_px":100.0,"label":"CA16 ALAVANCA 001"}
		"idle":
			atlas=Alert011
			rate=1.0/Alert011.FRAME_SECONDS
			loop=true
			label_id="IDLE 011"
		"walk":
			atlas=Walk
			rate=Walk.FPS
			loop=true
			label_id="WALK 004"
		"run":
			atlas=Run006
			rate=Run006.FPS
			loop=true
			label_id="RUN 006"
		"run_start":
			atlas=Start007
			rate=8.0/0.20
			label_id="START 007"
		"run_stop":
			atlas=Stop009
			rate=8.0/0.24
			label_id="STOP 009"
		"jump":
			atlas=Jump005
			count_frames=6
			label_id="JUMP 005"
		"fall":
			atlas=Jump005
			first=5
			count_frames=1
			label_id="FALL 005"
		"land_approach":
			atlas=Jump005
			first=6
			count_frames=1
			label_id="LAND 005"
		"land":
			atlas=Jump005
			first=6
			count_frames=2
			rate=2.0/0.24
			label_id="LAND 005"
		_:
			return {}
	return {"path":atlas.PATH,"first":first,"frames":count_frames,"atlas_frames":atlas.COUNT,"fps":rate,"loop":loop,"body_px":atlas.SOURCE_BODY_PX,"label":label_id}

func is_gameplay_pack() -> bool:
	return gameplay_pack and actor()=="chapolin" and not gameplay_spec(state()).is_empty()

func actor() -> String:
	return ACTORS[actor_index]

func state() -> String:
	return states[state_index] if not states.is_empty() else ""

func count() -> int:
	return maxi(1,int(spec.get("frames",1)))

func fps() -> float:
	var original: float = float(spec.get("fps",1.0))
	if is_gameplay_pack():
		return original
	return Motion.preview_fps(state(),original) if actor()=="chapolin" and refined and not is_candidate_run() and not is_candidate_walk() and not (new_art and Acting.COUNTS.has(state())) else original

func enter(hero: Dictionary,tripa: Dictionary,scale: float) -> void:
	hero_textures=hero
	tripa_textures=tripa
	tripa_scale=scale
	actor_index=0
	speed_index=3
	direction=1.0
	show_grid=true
	refined=true
	new_art=false
	gameplay_pack=true
	approved_idle=true
	candidate_run=true
	candidate_walk=true
	last_press_ms=-1000
	change_actor(0)

func close() -> void:
	playing=false
	tex=null
	cast.textures.clear()
	hero_textures={}
	tripa_textures={}

func change_actor(delta: int) -> void:
	actor_index=posmod(actor_index+delta,ACTORS.size())
	states=states_for(actor())
	state_index=0
	if actor()=="chapolin" and FileAccess.file_exists(Refined001.ONLY_FLAG):
		state_index=maxi(0,states.find("refined_idle"))
	load_state()

func change_state(delta: int) -> void:
	state_index=posmod(state_index+delta,states.size())
	load_state()

func is_approved_idle() -> bool:
	return actor()=="chapolin" and state()=="idle" and approved_idle

func is_candidate_run() -> bool:
	return actor()=="chapolin" and state()=="run" and candidate_run

func is_candidate_walk() -> bool:
	return actor()=="chapolin" and state()=="walk" and candidate_walk

func compare_mode() -> void:
	if actor()=="chapolin" and not gameplay_spec(state()).is_empty():
		gameplay_pack=not gameplay_pack
		new_art=false
		refined=gameplay_pack
		approved_idle=false
		candidate_run=false
		candidate_walk=false
		load_state()
		return
	if actor()=="chapolin" and state()=="walk":
		new_art=false
		if candidate_walk:
			candidate_walk=false
			refined=false
		elif not refined:
			refined=true
		else:
			candidate_walk=true
		load_state()
		return
	if actor()=="chapolin" and state()=="run":
		new_art=false
		if candidate_run:
			candidate_run=false
			refined=false
		elif not refined:
			refined=true
		else:
			candidate_run=true
		load_state()
		return
	if actor()!="chapolin" or not Acting.COUNTS.has(state()):
		return
	if is_approved_idle():
		approved_idle=false
		new_art=false
		refined=false
	elif new_art:
		new_art=false
		refined=false
		approved_idle=state()=="idle"
	elif not refined:
		refined=true
	else:
		new_art=true
	load_state()

func load_state() -> void:
	playing=false
	frame_index=0
	elapsed=0.0
	tex=null
	cast.textures.clear()
	spec=spec_for(actor(),state())
	looping=bool(spec.get("loop",false))
	if spec.is_empty():
		return
	if actor()=="chapolin" and state().begins_with("refined_"):
		tex=Refined001.load_atlas(state().trim_prefix("refined_"))
		if tex==null:
			tex=Refined001.theatre_atlas(state().trim_prefix("refined_"))
		playing=tex!=null
		return
	if is_gameplay_pack():
		spec=gameplay_spec(state())
		looping=bool(spec["loop"])
		var current_path: String = String(spec["path"])
		tex=Refined001.Safe.load_texture(current_path)
		if tex!=null and tex.get_size()!=Vector2(192*int(spec["atlas_frames"]),192):
			tex=null
		return
	if is_candidate_walk():
		spec={"path":Walk.PATH,"first":0,"frames":Walk.COUNT,"atlas_frames":Walk.COUNT,"fps":Walk.FPS,"loop":true}
		looping=true
		tex=Walk.load_atlas()
		return
	if is_candidate_run():
		spec={"path":Run.PATH,"first":0,"frames":Run.COUNT,"atlas_frames":Run.COUNT,"fps":Run.FPS,"loop":true}
		looping=true
		tex=Run.load_atlas()
		return
	if is_approved_idle():
		spec={"path":Idle.PATH,"first":0,"frames":Idle.COUNT,"atlas_frames":Idle.COUNT,"fps":float(Idle.COUNT)/Idle.GIF_SECONDS,"loop":true}
		looping=true
		tex=Idle.load_atlas()
		return
	if actor()=="chapolin" and new_art and Acting.COUNTS.has(state()):
		var n: int = int(Acting.COUNTS[state()])
		var rate: float = 6.0 if state()=="idle" else (12.0 if state()=="walk" else 15.0)
		spec={"path":Acting.path_for(state()),"first":0,"frames":n,"atlas_frames":n,"fps":rate,"loop":state() in ["idle","walk","run"]}
		looping=bool(spec["loop"])
		tex=Acting.load_atlas(state())
		return
	if actor()=="chapolin":
		tex=hero_textures.get(state()) as Texture2D
	elif actor()=="tripa_seca" and tripa_textures.has(state()):
		return
	var path: String = String(spec["path"])
	if tex==null:
		if ResourceLoader.exists(path,"Texture2D"):
			tex=load(path) as Texture2D
		elif FileAccess.file_exists(path):
			var img := Image.load_from_file(path)
			if img!=null and not img.is_empty():
				tex=ImageTexture.create_from_image(img)
	if not Catalog.valid_texture(tex,spec):
		tex=null
	if actor() not in ["chapolin","tripa_seca"] and tex!=null:
		if tex.get_size()!=Vector2(Cast.CELL*count(),Cast.CELL):
			tex=null
		else:
			cast.textures[actor()+"_"+state()]=tex

func available() -> bool:
	if actor()=="tripa_seca" and tripa_textures.has(state()):
		var entry: Dictionary = tripa_textures[state()]
		var poses: Array = entry.get("left" if direction<0 else "right",[])
		return poses.size()>=count()
	return tex!=null

func seek(index: int) -> void:
	frame_index=clampi(index,0,count()-1)
	elapsed=0.0
	playing=false

func step(delta: int) -> void:
	seek(posmod(frame_index+delta,count()))

func toggle_play() -> void:
	if not available():
		return
	if not playing and not looping and frame_index==count()-1:
		frame_index=0
		elapsed=0.0
	playing=not playing

func tick(delta: float) -> void:
	if not playing or not available():
		return
	if not is_gameplay_pack() and is_approved_idle():
		# The laboratory reproduces the exact approved GIF, without the gameplay wait.
		elapsed+=maxf(0.0,delta)*float(SPEEDS[speed_index])
		if looping:
			elapsed=fposmod(elapsed,Idle.GIF_SECONDS)
		while elapsed>=float(Idle.HOLDS[frame_index]):
			elapsed-=float(Idle.HOLDS[frame_index])
			if frame_index==Idle.COUNT-1 and not looping:
				playing=false
				elapsed=0.0
				return
			frame_index=posmod(frame_index+1,Idle.COUNT)
		return
	elapsed+=maxf(0.0,delta)*fps()*float(SPEEDS[speed_index])
	var whole: int = floori(elapsed)
	if whole<=0:
		return
	elapsed-=float(whole)
	var target: int = frame_index+whole
	if looping:
		frame_index=posmod(target,count())
	else:
		frame_index=mini(target,count()-1)
		if target>=count():
			playing=false
			elapsed=0.0

func key(code: int) -> bool:
	match code:
		KEY_ESCAPE,KEY_F2: return false
		KEY_LEFT: step(-1)
		KEY_RIGHT: step(1)
		KEY_UP: change_state(-1)
		KEY_DOWN: change_state(1)
		KEY_SPACE,KEY_ENTER: toggle_play()
		KEY_A: change_actor(-1)
		KEY_D: change_actor(1)
		KEY_F: direction=-direction
		KEY_G: show_grid=not show_grid
		KEY_B: compare_mode()
		KEY_L: looping=not looping
		KEY_MINUS: speed_index=maxi(0,speed_index-1)
		KEY_EQUAL: speed_index=mini(SPEEDS.size()-1,speed_index+1)
		KEY_HOME: seek(0)
	return true

func pointer(pos: Vector2) -> bool:
	# Android may emit touch and emulated mouse presses for the same tap.
	var now: int = Time.get_ticks_msec()
	if now-last_press_ms<75 and pos.distance_to(last_press)<3.0:
		return true
	last_press_ms=now
	last_press=pos
	if BACK.has_point(pos):
		return false
	if ACTOR_PREV.has_point(pos): change_actor(-1)
	elif ACTOR_NEXT.has_point(pos): change_actor(1)
	elif STATE_PREV.has_point(pos): change_state(-1)
	elif STATE_NEXT.has_point(pos): change_state(1)
	elif PREV.has_point(pos): step(-1)
	elif NEXT.has_point(pos): step(1)
	elif PLAY.has_point(pos): toggle_play()
	elif SLOW.has_point(pos): speed_index=maxi(0,speed_index-1)
	elif FAST.has_point(pos): speed_index=mini(SPEEDS.size()-1,speed_index+1)
	elif MIRROR.has_point(pos): direction=-direction
	elif LOOP.has_point(pos): looping=not looping
	elif COMPARE.has_point(pos) and actor()=="chapolin": compare_mode()
	elif GRID.has_point(pos): show_grid=not show_grid
	elif RESET.has_point(pos): seek(0)
	elif Rect2(268,274,358,27).has_point(pos):
		seek(floori((pos.x-268.0)/358.0*float(count())))
	return true

func label(canvas: CanvasItem,pos: Vector2,value: String,width: float=-1.0,size: int=12,color: Color=Color("#e8d6bd"),center: bool=false) -> void:
	canvas.draw_string(ThemeDB.fallback_font,pos,value,HORIZONTAL_ALIGNMENT_CENTER if center else HORIZONTAL_ALIGNMENT_LEFT,width,size,color)

func button(canvas: CanvasItem,rect: Rect2,value: String,active: bool=false) -> void:
	canvas.draw_rect(rect,Color("#c49a65") if active else Color("#625466"))
	canvas.draw_rect(rect.grow(-1),Color("#50404b") if active else Color("#302f40"))
	label(canvas,rect.position+Vector2(0,rect.size.y*0.5+4),value,rect.size.x,12,Color("#f4ddbb"),true)

func preview(canvas: CanvasItem,feet: Vector2) -> void:
	if not available():
		label(canvas,Vector2(272,151),"ARQUIVO AUSENTE OU INVÁLIDO",346,15,Color("#e7a18d"),true)
		label(canvas,Vector2(272,174),"Sem substituição por outra pose.",346,11,Color("#b4a9ac"),true)
		return
	if actor() not in ["chapolin","tripa_seca"]:
		var height: float = 27.0*3.85
		if actor()=="rubi": height=101.0*0.94
		elif actor()=="violeta": height=101.0*0.98
		cast.frame(canvas,actor()+"_"+state(),frame_index,feet,height,direction)
		return
	if actor()=="tripa_seca" and tripa_textures.has(state()):
		var poses: Array = tripa_textures[state()]["left" if direction<0 else "right"]
		var pose: Texture2D = poses[frame_index] as Texture2D
		var size := Vector2(Tripa.CELL,Tripa.CELL)*tripa_scale
		canvas.draw_texture_rect(pose,Rect2(feet-Vector2(size.x*0.5,Tripa.FOOT_Y*tripa_scale),size),false)
		return
	var atlas: int = int(spec["atlas_frames"])
	var index: int = int(spec["first"])+frame_index
	var cell := Vector2(float(tex.get_width())/float(atlas),float(tex.get_height()))
	var scale_factor: float = 101.0/cell.y
	var anchor := Vector2(cell.x*0.5,cell.y)
	if actor()=="chapolin" and state().begins_with("refined_"):
		anchor=Refined001.contact_pivot(state().trim_prefix("refined_"),frame_index)
		scale_factor=Scale.hero_atlas_scale(float(spec["body_px"]),101.0)
	elif is_gameplay_pack():
		anchor=Vector2(96,176)
		scale_factor=Scale.hero_atlas_scale(float(spec["body_px"]),101.0)
	elif is_candidate_walk():
		anchor=Walk.PIVOT
		scale_factor=Scale.hero_atlas_scale(Walk.SOURCE_BODY_PX,101.0)
	elif is_candidate_run():
		anchor=Run.PIVOT
		scale_factor=1.0
	elif is_approved_idle():
		anchor=Idle.PIVOT
		scale_factor=1.0
	elif actor()=="chapolin" and new_art and Acting.COUNTS.has(state()):
		anchor=Acting.PIVOT
		scale_factor=1.0
	elif actor()=="chapolin":
		# Exact dedicated origins where known. Rope/ledge are atlas inspection,
		# not a simulation of their world-space attachment.
		var anchors := {"crawl":Catalog.CRAWL_ANCHOR,"get_up":Catalog.GET_UP_ANCHOR,"death":Catalog.DEFEAT_ANCHOR,"eat_sandwich":Catalog.SANDWICH_ANCHOR,"knockback":Catalog.THROW_ANCHOR,"hurt":Catalog.HURT_ANCHOR,"nano_grow":Catalog.NANO_GROW_ANCHOR,"nano_shrink":Catalog.NANO_SHRINK_ANCHOR,"nano":Catalog.NANO_DRINK_ANCHOR,"horn":Catalog.HORN_ANCHOR,"hammer_call":Catalog.HAMMER_SPECIAL_ANCHOR,"hammer_attack":Catalog.HAMMER_SPECIAL_ANCHOR,"hammer_release":Catalog.HAMMER_SPECIAL_ANCHOR,"hammer":Catalog.HAMMER_SPECIAL_ANCHOR,"ladder_enter":Catalog.LADDER_ENTER_ANCHOR,"ladder_exit":Catalog.LADDER_EXIT_ANCHOR}
		if anchors.has(state()):
			anchor=anchors[state()]
			scale_factor=1.0
		elif Catalog.is_ground_combo(state()):
			anchor.x=Catalog.COMBO_FOOT_ANCHOR_X
		elif state()=="love":
			anchor=Vector2(56,108)
		elif state()=="run" and not (refined and Motion.matches(state(),cell,atlas)):
			anchor.y-=4.0/scale_factor
	var size: Vector2 = cell*scale_factor
	var offset: Vector2 = anchor*scale_factor
	var dest := Rect2(feet-Vector2(offset.x if direction>0 else size.x-offset.x,offset.y),size)
	if actor()=="chapolin" and refined and not is_gameplay_pack() and not new_art and not is_candidate_run() and not is_candidate_walk() and Motion.matches(state(),cell,atlas):
		var correction: Vector2 = Motion.offset(state(),frame_index,cell,101.0)
		dest.position+=Vector2(correction.x*direction,correction.y)
	var corners := PackedVector2Array([dest.position,Vector2(dest.end.x,dest.position.y),dest.end,Vector2(dest.position.x,dest.end.y)])
	canvas.draw_polygon(corners,PackedColorArray([Color.WHITE]),Cast.frame_uv(index,atlas,direction<0),tex)

func draw_on(canvas: CanvasItem) -> void:
	canvas.draw_set_transform(Vector2.ZERO,0.0,Vector2.ONE)
	canvas.draw_rect(Rect2(0,0,640,360),Color("#191a29"))
	canvas.draw_rect(Rect2(0,0,640,43),Color("#352b39"))
	button(canvas,BACK,"VOLTAR")
	label(canvas,Vector2(104,25),"ANIMATION LAB 001",320,20,Color("#f4d2a2"))
	label(canvas,Vector2(434,24),"SEM ALTERAR O SAVE",198,10,Color("#a6ceb4"),true)
	label(canvas,Vector2(12,63),"PERSONAGEM   %d/%d" % [actor_index+1,ACTORS.size()],238,11)
	button(canvas,ACTOR_PREV,"<")
	button(canvas,ACTOR_NEXT,">")
	label(canvas,Vector2(46,93),NAMES[actor_index],170,12,Color.WHITE,true)
	label(canvas,Vector2(12,119),"ANIMAÇÃO   %d/%d" % [state_index+1,states.size()],238,11)
	button(canvas,STATE_PREV,"<")
	button(canvas,STATE_NEXT,">")
	label(canvas,Vector2(46,149),String(spec.get("label",state())) if state().begins_with("refined_") else String(ACTION_NAMES.get(state(),state())),170,12,Color.WHITE,true)
	button(canvas,GRID,"GRADE",show_grid)
	button(canvas,RESET,"REINICIAR")
	label(canvas,Vector2(12,224),"QUADRO %02d / %02d" % [frame_index+1,count()],238,16,Color("#f1c98b"))
	label(canvas,Vector2(12,244),"FPS da prévia: %.2f" % (fps()*float(SPEEDS[speed_index])),238,12)
	label(canvas,Vector2(12,261),"Fonte: "+(String(spec.get("label","atlas real")) if available() else "ausente"),238,11,Color("#a6ceb4") if available() else Color("#e7a18d"))
	label(canvas,Vector2(12,278),"A/D: ator  ↑/↓: ação",238,10)
	label(canvas,Vector2(12,292),"F: espelhar  Espaço: reproduzir",238,10)
	var region := Rect2(264,49,364,221)
	canvas.draw_rect(region,Color("#252a38"))
	var feet := Vector2(446,250)
	if show_grid:
		for x in range(278,625,16): canvas.draw_line(Vector2(x,50),Vector2(x,269),Color("#383d4a"))
		for y in range(58,270,16): canvas.draw_line(Vector2(265,y),Vector2(627,y),Color("#383d4a"))
	canvas.draw_line(Vector2(265,feet.y),Vector2(627,feet.y),Color("#bd9b70"))
	preview(canvas,feet)
	# Preview uses real atlas and selected frame, not simulated action physics.
	if show_grid:
		canvas.draw_line(Vector2(feet.x,51),Vector2(feet.x,269),Color(0.86,0.70,0.45,0.42))
		canvas.draw_circle(feet,2.5,Color("#f0cd91"))
	label(canvas,Vector2(268,64),"PRÉVIA DE ATLAS • "+("DIREITA" if direction>0 else "ESQUERDA"),354,10,Color("#e0c09c"))
	if actor()=="chapolin" and not gameplay_spec(state()).is_empty():
		button(canvas,COMPARE,String(spec.get("label","ORIGINAL")),is_gameplay_pack())
	elif actor()=="chapolin" and Acting.COUNTS.has(state()):
		button(canvas,COMPARE,"WALK 004" if is_candidate_walk() else ("RUN 003" if is_candidate_run() else ("IDLE 001" if is_approved_idle() else ("002B ATLAS" if new_art else ("HERO 002" if refined else "ORIGINAL")))),refined or is_approved_idle() or is_candidate_run() or is_candidate_walk())
	var slot: float = 358.0/float(count())
	for i in range(count()):
		var rect := Rect2(268+float(i)*slot,274,slot-2,27)
		canvas.draw_rect(rect,Color("#ad8555") if i==frame_index else Color("#403b4a"))
		label(canvas,rect.position+Vector2(0,18),str(i+1),rect.size.x,10,Color.WHITE,true)
	button(canvas,PREV,"< QUADRO")
	button(canvas,PLAY,"PAUSAR" if playing else "PLAY",playing)
	button(canvas,NEXT,"QUADRO >")
	button(canvas,SLOW,"−")
	label(canvas,Vector2(290,335),"%.2fx" % SPEEDS[speed_index],84,15,Color("#f1c98b"),true)
	button(canvas,FAST,"+")
	button(canvas,MIRROR,"DIREITA" if direction>0 else "ESQUERDA",true)
	button(canvas,LOOP,"LOOP ON" if looping else "LOOP OFF",looping)
