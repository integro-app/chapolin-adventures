extends RefCounted
# CA-F02-CAST-002. F02-only visual layer; no replacement of approved hero.
const ROOT := "res://assets/characters/f02_cast_002/"
const CELL := 192
const PIVOT := Vector2(96,176)
const BODY := 100.0
const COUNTS := {
	"assistant":{"idle":6,"walk":8,"run":8,"alert":4,"attack":6,"recover":4,"hurt":4,"death":6},
	"technician":{"idle":6,"walk":8,"run":8,"alert":4,"attack":6,"recover":4,"hurt":4,"death":6},
	"hatch":{"idle":6,"walk":8,"run":8,"alert":4,"attack":6,"recover":3,"hurt":3,"death":6,"drop":4},
	"rubi":{"idle":6,"react":6,"prepare":4,"kiss":8,"recover":4},
	"violeta":{"idle":6,"react":6,"prepare":4,"kiss":8,"recover":3}}
var textures: Dictionary = {}
var missing: Array[String] = []
var attempted := 0
var ready := false

static func keys() -> Array[String]:
	var result: Array[String] = []
	for actor in COUNTS:
		for state in COUNTS[actor]:
			result.append(String(actor)+"_"+String(state))
	return result

static func frame_count(key: String) -> int:
	var split := key.split("_")
	return int(COUNTS[split[0]][split[1]])

static func pack_present() -> bool:
	return FileAccess.file_exists(ROOT+"assistant_idle.png") or ResourceLoader.exists(ROOT+"assistant_idle.png","Texture2D")

func begin_load() -> void:
	textures.clear()
	missing.clear()
	attempted=0
	ready=false

func load_next() -> bool:
	var catalog: Array[String] = keys()
	if attempted>=catalog.size():
		return false
	var key: String = catalog[attempted]
	attempted+=1
	var path: String = ROOT+key+".png"
	var tex: Texture2D = null
	if ResourceLoader.exists(path,"Texture2D"):
		tex=load(path) as Texture2D
	elif FileAccess.file_exists(path):
		var img := Image.load_from_file(path)
		if img!=null and not img.is_empty():
			tex=ImageTexture.create_from_image(img)
	if tex!=null and tex.get_width()==CELL*frame_count(key) and tex.get_height()==CELL:
		textures[key]=tex
	else:
		missing.append(key)
	ready=attempted==catalog.size() and missing.is_empty()
	return true

func load_all() -> void:
	begin_load()
	for _i in range(keys().size()):
		load_next()

static func actor_for(index: int,kind: String) -> String:
	if index in [2,7]:
		return "hatch"
	return "technician" if kind=="capanga" else "assistant"

static func fraction_frame(count: int,fraction: float) -> int:
	return clampi(int(floor(clampf(fraction,0.0,1.0)*count)),0,count-1)

static func frame_for(state: String,count: int,age: float,windup: float,total_windup: float,recovery: float,total_recovery: float,death: float,total_death: float) -> int:
	match state:
		"alert":
			return fraction_frame(count,(1.0-windup/maxf(0.01,total_windup))/0.52)
		"attack":
			# Impact poses 2/3 at the end of the real damage timer.
			return fraction_frame(4,1.0-windup/maxf(0.01,total_windup*0.48))
		"follow":
			return mini(count-1,3+fraction_frame(3,1.0-recovery/maxf(0.01,total_recovery)))
		"recover":
			return fraction_frame(count,1.0-recovery/maxf(0.01,total_recovery))
		"death":
			return fraction_frame(count,1.0-death/maxf(0.01,total_death))
		"hurt","stun":
			return mini(count-1,int(maxf(0.0,age)*12.0))
		_:
			return posmod(int(maxf(0.0,age)*(8.0 if state=="idle" else 10.0)),count)

static func checkpoint_pose(time: float) -> Vector2i:
	# Keep the existing KISS_AT=0.30 and total 1.10 s, not a separate gameplay timer.
	if time<0.30:
		return Vector2i(0,fraction_frame(4,time/0.30))
	if time<0.85:
		return Vector2i(1,fraction_frame(8,(time-0.30)/0.55))
	return Vector2i(2,0)

func frame(canvas: CanvasItem,key: String,index: int,feet: Vector2,height: float,direction: float,tint: Color=Color.WHITE) -> void:
	var tex: Texture2D = textures[key]
	var scale_factor: float = height/BODY
	var size: Vector2 = Vector2.ONE*CELL*scale_factor
	var dest := Rect2(feet-PIVOT*scale_factor,size)
	if direction<0.0:
		dest.position.x+=dest.size.x
		dest.size.x=-dest.size.x
	canvas.draw_texture_rect_region(tex,dest,Rect2(clampi(index,0,frame_count(key)-1)*CELL,0,CELL,CELL),tint,false,true)

func enemy(canvas: CanvasItem,index: int,kind: String,state: String,feet: Vector2,height: float,direction: float,age: float,windup: float,total_windup: float,recovery: float,total_recovery: float,death: float,total_death: float,drop: float,drop_warning: float,drop_duration: float,flash: float) -> void:
	var actor: String = actor_for(index,kind)
	var pose: String = state
	if actor=="hatch" and drop>=drop_warning:
		# The actual hatch is overhead. Do not use the ground-hatch concept poses.
		frame(canvas,actor+"_drop",0,feet,height,direction)
		return
	if actor=="hatch" and state=="idle" and drop==-2.0 and recovery>0.0 and age<0.3:
		# The general recovery animation remains the attack recovery below.
		pass
	if pose=="idle" and recovery>0.0:
		pose="follow" if recovery>total_recovery*0.55 else "recover"
	var key: String = actor+"_"+("attack" if pose=="follow" else ("hurt" if pose=="stun" else pose))
	if not textures.has(key):
		key=actor+"_idle"
	var n: int = frame_count(key)
	var i: int = frame_for(pose,n,age,windup,total_windup,recovery,total_recovery,death,total_death)
	var tint := Color(1,0.68,0.68) if flash>0.0 else Color.WHITE
	frame(canvas,key,i,feet,height,direction,tint)

func girl(canvas: CanvasItem,index: int,feet: Vector2,height: float,direction: float,age: float,reacting: bool,love_time: float=-1.0) -> void:
	var actor: String = "rubi" if index%2==0 else "violeta"
	var state: String = "idle"
	var i: int = 0
	if love_time>=0.0:
		var pose: Vector2i = checkpoint_pose(love_time)
		state=["prepare","kiss","recover"][pose.x]
		i=pose.y if pose.x!=2 else fraction_frame(frame_count(actor+"_recover"),(love_time-0.85)/0.25)
	elif reacting:
		state="react"
		i=mini(frame_count(actor+"_react")-1,int(maxf(0.0,age)*8.0))
	else:
		i=posmod(int(maxf(0.0,age)*8.0),frame_count(actor+"_idle"))
	frame(canvas,actor+"_"+state,i,feet,height,direction)
