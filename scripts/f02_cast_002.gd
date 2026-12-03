extends RefCounted
# CA-F02-CAST-002. F02-only visual layer; no replacement of approved hero.
const ROOT := "res://assets/characters/f02_cast_002/"
const CELL := 192
const PIVOT := Vector2(96,176)
const BODY := 100.0
# Frame-local hip/root registration. Feet line remains y=176; no rescaling
# by pose, no changes to physical coordinates. Values are source texels.
const ROOT_X := {
	"assistant_walk":[-4,-8,-9,17,12,14,12,-4],
	"assistant_run":[-5,13,25,-17,-20,-14,22,13],
	"technician_walk":[-5,-11,-12,-4,10,7,6,9],
	"technician_run":[20,15,18,17,12,13,18,-19],
	"hatch_walk":[-7,-8,17,0,12,10,9,6],
	"hatch_run":[24,20,24,23,20,-32,-15,-16]}
# Distance travelled per complete gait in source texels. Walking and running
# use the same normalized phase, rather than restarting on every chase.
const STRIDES := {"assistant":[44.0,60.0],"technician":[42.0,56.0],"hatch":[46.0,62.0]}
const LAND_TIME := 0.24

static func root_offset(key: String,index: int) -> float:
	var values: Array = ROOT_X.get(key,[])
	return float(values[clampi(index,0,values.size()-1)]) if not values.is_empty() else 0.0

static func advance_stride(phase: float,distance: float,actor: String,running: bool,height: float) -> float:
	var sizes: Array = STRIDES[actor]
	var stride: float = float(sizes[1 if running else 0])*height/BODY
	return fposmod(phase+absf(distance)/maxf(1.0,stride),1.0)

static func gait_frame(phase: float,count: int) -> int:
	return fraction_frame(count,fposmod(phase,1.0))

static func landing_frame(remaining: float) -> int:
	return 1+fraction_frame(3,1.0-remaining/LAND_TIME)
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
			return mini(count-1,3+fraction_frame(3,(1.0-recovery/maxf(0.01,total_recovery))/0.45))
		"recover":
			return fraction_frame(count,1.0-recovery/maxf(0.01,total_recovery*0.55))
		"death":
			return fraction_frame(count,1.0-death/maxf(0.01,total_death))
		"hurt":
			return mini(count-1,int(maxf(0.0,age)*12.0))
		"stun":
			return count-1
		_:
			return posmod(int(maxf(0.0,age)*(8.0 if state=="idle" else 10.0)),count)

static func checkpoint_pose(time: float) -> Vector2i:
	# Keep the existing KISS_AT=0.30 and total 1.10 s, not a separate gameplay timer.
	if time<0.30:
		return Vector2i(0,fraction_frame(4,time/0.30))
	if time<0.85:
		return Vector2i(1,fraction_frame(8,(time-0.30)/0.55))
	return Vector2i(2,0)

# UVs are normalized within the atlas. Only UV order changes when facing left.
static func frame_uv(index: int,count: int,left: bool) -> PackedVector2Array:
	var u0: float = float(clampi(index,0,count-1))/float(count)
	var u1: float = float(clampi(index,0,count-1)+1)/float(count)
	if left:
		return PackedVector2Array([Vector2(u1,0),Vector2(u0,0),Vector2(u0,1),Vector2(u1,1)])
	return PackedVector2Array([Vector2(u0,0),Vector2(u1,0),Vector2(u1,1),Vector2(u0,1)])

func frame(canvas: CanvasItem,key: String,index: int,feet: Vector2,height: float,direction: float,tint: Color=Color.WHITE) -> void:
	var tex: Texture2D = textures[key]
	var scale_factor: float = height/BODY
	var size: Vector2 = Vector2.ONE*CELL*scale_factor
	# Source registration is reflected along with the sprite.
	var shift: float = -root_offset(key,index)*scale_factor*(1.0 if direction>=0.0 else -1.0)
	var dest := Rect2(feet-PIVOT*scale_factor+Vector2(shift,0),size)
	if direction<0.0:
		# Positive world-space rectangle; preserve the caller's camera/zoom transform.
		var corners := PackedVector2Array([dest.position,Vector2(dest.end.x,dest.position.y),dest.end,Vector2(dest.position.x,dest.end.y)])
		canvas.draw_polygon(corners,PackedColorArray([tint]),frame_uv(index,frame_count(key),true),tex)
	else:
		canvas.draw_texture_rect_region(tex,dest,Rect2(clampi(index,0,frame_count(key)-1)*CELL,0,CELL,CELL),tint,false,true)

func enemy(canvas: CanvasItem,index: int,kind: String,state: String,feet: Vector2,height: float,direction: float,age: float,windup: float,total_windup: float,recovery: float,total_recovery: float,death: float,total_death: float,drop: float,drop_warning: float,drop_duration: float,flash: float,stride_phase: float=0.0,landing: float=0.0) -> void:
	var actor: String = actor_for(index,kind)
	var pose: String = state
	if actor=="hatch" and drop>=drop_warning:
		# The actual hatch is overhead. Do not use the ground-hatch concept poses.
		frame(canvas,actor+"_drop",0,feet,height,direction)
		return
	if actor=="hatch" and landing>0.0 and state not in ["hurt","stun","death"]:
		frame(canvas,actor+"_drop",landing_frame(landing),feet,height,direction)
		return
	if pose=="idle" and recovery>0.0:
		pose="follow" if recovery>total_recovery*0.55 else "recover"
	var key: String = actor+"_"+("attack" if pose=="follow" else ("hurt" if pose=="stun" else pose))
	if not textures.has(key):
		key=actor+"_idle"
	var n: int = frame_count(key)
	var i: int = gait_frame(stride_phase,n) if pose in ["walk","run"] else frame_for(pose,n,age,windup,total_windup,recovery,total_recovery,death,total_death)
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
		i=fraction_frame(frame_count(actor+"_react"),age/0.55)
	else:
		i=posmod(int(maxf(0.0,age)*6.0),frame_count(actor+"_idle"))
	frame(canvas,actor+"_"+state,i,feet,height,direction)
