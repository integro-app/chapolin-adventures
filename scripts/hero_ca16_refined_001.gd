extends RefCounted
# CA16-REFINED-001: external, reversible art trial. No changes to physics.
const ROOT := "res://assets/chapolin/ca16_refined_001/"
const Scale = preload("res://scripts/character_scale.gd")
const BODY_PX := 100.0
const LIVE := ["idle","crouch","crawl"]
const ONLY_FLAG := ROOT+"only.txt"
const SPECS := {
	"idle": {"frames":12,"height":192,"pivot":Vector2(96,176),"fps":5.88,"loop":true,"label":"Parado"},
	"crouch": {"frames":8,"height":192,"pivot":Vector2(96,176),"fps":10.00,"loop":false,"label":"Agachar"},
	"crawl": {"frames":8,"height":192,"pivot":Vector2(96,176),"fps":10.00,"loop":true,"label":"Engatinhar"},
	"crouch_attack": {"frames":8,"height":192,"pivot":Vector2(96,176),"fps":12.00,"loop":false,"label":"Ataque agachado"},
	"ledge": {"frames":7,"height":192,"pivot":Vector2(138,82),"fps":11.00,"loop":false,"label":"Agarrar borda"},
	"ladder": {"frames":8,"height":192,"pivot":Vector2(96,112),"fps":9.09,"loop":true,"label":"Escada vertical"},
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

func draw_local(canvas: CanvasItem,action: String,index: int,collision_px: float,feet_override: bool=false) -> bool:
	if not has(action):
		return false
	var s := spec(action)
	var cell := Vector2(192,int(s["height"]))
	var pivot: Vector2 = Vector2(96,176) if feet_override else s["pivot"]
	var dest := Scale.hero_atlas_rect(cell,pivot,BODY_PX,collision_px)
	canvas.draw_texture_rect_region(textures[action] as Texture2D,dest,Rect2(Vector2(clampi(index,0,int(s["frames"])-1)*192,0),cell),Color.WHITE,false,true)
	return true
