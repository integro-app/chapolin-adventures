extends RefCounted
# CA16-REFINED-001: external, reversible art trial. No changes to physics.
const ROOT := "res://assets/chapolin/ca16_refined_001/"
const Scale = preload("res://scripts/character_scale.gd")
const BODY_PX := 100.0
# Measured from REF001 alpha bounds; separate contact from support/collision height.
const CRAWL_SIDE_RADIUS := 44.0
const LEDGE_CONTACT := [Vector2(123,79),Vector2(123,79),Vector2(123,79),Vector2(130,85),Vector2(128,83),Vector2(126,83),Vector2(123,79)]
const LADDER_FEET := Vector2(96,170)
# Sole centroids measured from the last six opaque pixel rows. Keep the
# original first-frame registration and compensate only lateral drift.
const IDLE_FOOT_X := [96,94,95,95,96,96,97,97,98,98,99,99]
const CROUCH_FOOT_X := [96,96,99,105,109,105,98,98]
const CROUCH_ATTACK_FOOT_X := [96,99,96,96,96,98,96,100]
const LIVE := ["idle","crouch","crawl"]
const ONLY_FLAG := ROOT+"only.txt"
const SPECS := {
	"idle": {"frames":12,"height":192,"pivot":Vector2(96,176),"fps":5.88,"loop":true,"label":"Parado"},
	"crouch": {"frames":8,"height":192,"pivot":Vector2(96,176),"fps":10.00,"loop":false,"label":"Agachar"},
	"crawl": {"frames":8,"height":192,"pivot":Vector2(111,176),"fps":10.00,"loop":true,"label":"Engatinhar"},
	"crouch_attack": {"frames":8,"height":192,"pivot":Vector2(96,176),"fps":12.00,"loop":false,"label":"Ataque agachado"},
	"ledge": {"frames":7,"height":192,"pivot":Vector2(123,79),"fps":11.00,"loop":false,"label":"Agarrar borda"},
	"ladder": {"frames":8,"height":192,"pivot":Vector2(96,170),"fps":9.09,"loop":true,"label":"Escada vertical"},
	"ladder_exit": {"frames":14,"height":256,"pivot":Vector2(96,129),"fps":11.00,"loop":false,"label":"Sair da escada"},
	"ladder_enter": {"frames":12,"height":256,"pivot":Vector2(96,129),"fps":11.00,"loop":false,"label":"Entrar na escada"},
	"stairs_down": {"frames":15,"height":192,"pivot":Vector2(96,176),"fps":11.11,"loop":true,"label":"Descer degraus"}
}
var textures: Dictionary = {}
var exclusive := false

static func spec(action: String) -> Dictionary:
	if not SPECS.has(action):
		return {}
	var s: Dictionary = SPECS[action].duplicate()
	s["path"]=ROOT+action+".png"
	s["first"]=0
	s["atlas_frames"]=s["frames"]
	s["body_px"]=BODY_PX
	s["label"]="REF 001 • "+String(s["label"])
	return s

# The theatre includes only existing, supplied action sheets. Never activate
# the external only.txt switch or replace global campaign textures.
const THEATRE_ROOT := "res://assets/art/f03/ca16/"
const THEATRE_ACTIONS := ["crouch","crawl","crouch_attack","ladder","ladder_enter","ladder_exit","ledge"]
const Safe = preload("res://scripts/safe_texture.gd")

# In the theatre the real feet are the transform origin during transitions.
# Sole/centre positions measured on the supplied 192x256 cells. Animation
# offsets stay visual, body size and the ladder's collision profile stay fixed.
const ENTER_CONTACT := [Vector2(72,129),Vector2(76,129),Vector2(93,130),Vector2(106,129),Vector2(105,137),Vector2(103,168),Vector2(98,175),Vector2(101,177),Vector2(104,182),Vector2(105,192),Vector2(104,197),Vector2(101,210)]
const EXIT_CONTACT := [Vector2(95,225),Vector2(95,222),Vector2(94,217),Vector2(93,217),Vector2(96,217),Vector2(101,219),Vector2(102,209),Vector2(88,181),Vector2(93,180),Vector2(86,160),Vector2(91,160),Vector2(104,129),Vector2(111,130),Vector2(107,129)]
static func transition_frame(action: String,elapsed: float,duration: float) -> int:
	var count: int=int(SPECS[action].frames)
	return clampi(floori(maxf(elapsed,0.0)*count/maxf(0.001,duration)),0,count-1)

func draw_transition(canvas: CanvasItem,action: String,index: int,collision_px: float) -> void:
	var pivot: Vector2=ENTER_CONTACT[index] if action=="ladder_enter" else EXIT_CONTACT[index]
	var cell:=Vector2(192,256)
	canvas.draw_texture_rect_region(textures[action],Scale.hero_atlas_rect(cell,pivot,BODY_PX,collision_px),Rect2(Vector2(index*192,0),cell),Color.WHITE,false,true)

static func theatre_atlas(action: String) -> Texture2D:
	if not action in THEATRE_ACTIONS:
		return null
	var texture: Texture2D=Safe.load_texture(THEATRE_ROOT+action+".png")
	var specs: Dictionary=SPECS[action]
	if texture!=null and texture.get_size()==Vector2(192*int(specs.frames),int(specs.height)):
		return texture
	return null

func prepare_theatre() -> void:
	for action in THEATRE_ACTIONS:
		var tex := theatre_atlas(action)
		if tex!=null:
			textures[action]=tex
		else:
			push_warning("F03 CA16 | folha ausente ou inválida: "+action)
	print("F03 CA16 | ",textures.size(),"/",THEATRE_ACTIONS.size())

static func load_atlas(action: String) -> Texture2D:
	var s := spec(action)
	if s.is_empty():
		return null
	var path: String = s["path"]
	var tex: Texture2D = null
	# External ZIP PNGs may be present before the editor has imported them.
	# Read actual bytes first, without depending on the Godot import cache.
	if FileAccess.file_exists(path):
		var img := Image.new()
		var bytes := FileAccess.get_file_as_bytes(path)
		if not bytes.is_empty() and img.load_png_from_buffer(bytes)==OK:
			tex=ImageTexture.create_from_image(img)
	elif ResourceLoader.exists(path,"Texture2D"):
		tex=ResourceLoader.load(path,"Texture2D",ResourceLoader.CACHE_MODE_IGNORE) as Texture2D
	var expected := Vector2(192*int(s["frames"]),int(s["height"]))
	if tex==null or tex.get_size()!=expected:
		print("REF001 | ",action," | ", "PNG ausente/invalido" if tex==null else "dimensao incorreta "+str(tex.get_size())," | esperado ",expected," | ",ProjectSettings.globalize_path(path))
		return null
	return tex

func load_all() -> void:
	textures.clear()
	exclusive=false
	var requested := FileAccess.file_exists(ONLY_FLAG)
	var actions: Array = SPECS.keys() if requested else LIVE
	for action in actions:
		var tex := load_atlas(action)
		if tex!=null:
			textures[action]=tex
			print("REF001 | ",action," | OK ",tex.get_size())
	exclusive=requested and textures.size()==SPECS.size()
	if requested and not exclusive:
		print("REF001 EXCLUSIVO INCOMPLETO: ",textures.size(),"/",SPECS.size())

func has(action: String) -> bool:
	return textures.has(action)

static func idle_frame(elapsed: float) -> int:
	return int(floor(maxf(elapsed,0.0)/0.17))%12

static func crouch_frame(amount: float, held: bool, reached_bottom: bool) -> int:
	var p := clampf(amount,0.0,1.0)
	if held:
		return mini(4,int(floor(p*5.0)))
	if reached_bottom:
		return 5 if p>0.65 else (6 if p>0.25 else 7)
	return mini(4,int(floor(p*5.0)))

static func contact_pivot(action: String,index: int) -> Vector2:
	if action=="idle":
		return Vector2(IDLE_FOOT_X[clampi(index,0,IDLE_FOOT_X.size()-1)],176)
	if action=="crouch":
		return Vector2(CROUCH_FOOT_X[clampi(index,0,CROUCH_FOOT_X.size()-1)],176)
	if action=="crouch_attack":
		return Vector2(CROUCH_ATTACK_FOOT_X[clampi(index,0,CROUCH_ATTACK_FOOT_X.size()-1)],176)
	if action=="ledge":
		return LEDGE_CONTACT[clampi(index,0,LEDGE_CONTACT.size()-1)]
	if action=="ladder":
		return LADDER_FEET
	return Vector2(SPECS.get(action,{}).get("pivot",Vector2(96,176)))

# Swept lateral body contact for the wide crawl pose. Do not change foot
# support, enemy hitboxes or gate logic. If the stance expands beside a
# solid, stop forward travel without teleporting the body or blocking retreat.
static func crawl_side_stop(previous: float,proposed: float,feet_y: float,body_height: float,solid: Rect2,radius: float=CRAWL_SIDE_RADIUS) -> float:
	if feet_y<=solid.position.y+4.0 or feet_y-body_height>=solid.end.y:
		return proposed
	if proposed>previous and previous<=solid.get_center().x and proposed+radius>solid.position.x:
		return maxf(previous,minf(proposed,solid.position.x-radius))
	if proposed<previous and previous>=solid.get_center().x and proposed-radius<solid.end.x:
		return minf(previous,maxf(proposed,solid.end.x+radius))
	return proposed

func draw_local(canvas: CanvasItem,action: String,index: int,collision_px: float,feet_override: bool=false) -> bool:
	if not has(action):
		return false
	var s := spec(action)
	var cell := Vector2(192,int(s["height"]))
	var pivot: Vector2 = contact_pivot(action,index)
	if feet_override and action!="ladder":
		pivot=Vector2(96,176)
	var dest := Scale.hero_atlas_rect(cell,pivot,BODY_PX,collision_px)
	canvas.draw_texture_rect_region(textures[action] as Texture2D,dest,Rect2(Vector2(clampi(index,0,int(s["frames"])-1)*192,0),cell),Color.WHITE,false,true)
	return true
