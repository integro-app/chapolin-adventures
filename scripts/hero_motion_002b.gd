extends RefCounted
# CA-HERO-MOTION-002B: external candidate atlas set, F02 only.
const ROOT := "res://assets/chapolin/hero_motion_002b/"
const CELL := 192
const PIVOT := Vector2(96,176)
const COUNTS := {"idle":12,"walk":12,"run":12,"run_start":6,"run_stop":6}
# Opening/closing poses kept for art review, not repeated in locomotion loops.
const CYCLE := {"walk":[1,2,3,4,5,6,7,8,9,10],"run":[1,2,3,4,5,6,7,8,9,10]}
const DISTANCE := {"walk":160.0,"run":195.0}
# Expressive idle: holds, thinking, caution, surprise and return.
const IDLE_HOLDS := [0.55,0.35,0.30,0.65,0.22,0.30,0.24,0.32,0.20,0.28,0.38,0.65]
var textures: Dictionary = {}
var ready := false

static func path_for(state: String) -> String:
	return ROOT+state+".png"

static func load_atlas(state: String) -> Texture2D:
	if not COUNTS.has(state):
		return null
	var path: String = path_for(state)
	var tex: Texture2D = null
	if ResourceLoader.exists(path,"Texture2D"):
		tex=load(path) as Texture2D
	elif FileAccess.file_exists(path):
		var img := Image.load_from_file(path)
		if img!=null and not img.is_empty():
			tex=ImageTexture.create_from_image(img)
	if tex==null or tex.get_size()!=Vector2(CELL*int(COUNTS[state]),CELL):
		return null
	return tex

func load_all() -> void:
	textures.clear()
	for state in COUNTS:
		var tex: Texture2D = load_atlas(state)
		if tex!=null:
			textures[state]=tex
	ready=textures.size()==COUNTS.size()
	if not ready:
		textures.clear()

static func advance(phase: float,distance: float,state: String,body_scale: float=1.0) -> float:
	if not DISTANCE.has(state) or absf(distance)<=0.01:
		return phase
	return fposmod(phase+absf(distance)/maxf(1.0,float(DISTANCE[state])*body_scale),1.0)

static func idle_frame(time: float) -> int:
	var total: float = 0.0
	for hold in IDLE_HOLDS:
		total+=float(hold)
	var t: float = fposmod(maxf(0.0,time),total)
	for i in range(IDLE_HOLDS.size()):
		t-=float(IDLE_HOLDS[i])
		if t<0.0:
			return i
	return 0

static func frame_for(state: String,phase: float,age: float,progress: float) -> int:
	if state=="idle":
		return idle_frame(age)
	if CYCLE.has(state):
		var order: Array = CYCLE[state]
		return int(order[clampi(floori(fposmod(phase,1.0)*order.size()),0,order.size()-1)])
	return clampi(floori(clampf(progress,0.0,1.0)*int(COUNTS.get(state,1))),0,int(COUNTS.get(state,1))-1)

func draw_local(canvas: CanvasItem,state: String,index: int) -> void:
	var tex: Texture2D = textures[state]
	canvas.draw_texture_rect_region(tex,Rect2(-PIVOT,Vector2(CELL,CELL)),Rect2(index*CELL,0,CELL,CELL),Color.WHITE,false,true)
