extends RefCounted
# CA-HERO-REBUILD-003 — one-action candidate from the latest CA-16 sheet.
const PATH := "res://assets/chapolin/hero_rebuild_003/run.png"
const CELL := 192
const PIVOT := Vector2(96,176)
const COUNT := 12
const DISTANCE := 232.0
const FPS := 15.0
var texture: Texture2D
var ready := false

static func load_atlas() -> Texture2D:
	var tex: Texture2D = null
	if ResourceLoader.exists(PATH,"Texture2D"):
		tex=load(PATH) as Texture2D
	elif FileAccess.file_exists(PATH):
		var img := Image.load_from_file(PATH)
		if img!=null and not img.is_empty():
			tex=ImageTexture.create_from_image(img)
	if tex==null or tex.get_size()!=Vector2(CELL*COUNT,CELL):
		return null
	return tex

func load_all() -> void:
	texture=load_atlas()
	ready=texture!=null

static func advance(phase: float,distance: float,body_scale: float=1.0) -> float:
	if absf(distance)<=0.01:
		return phase
	return fposmod(phase+absf(distance)/maxf(1.0,DISTANCE*body_scale),1.0)

static func frame_at(phase: float) -> int:
	return clampi(floori(fposmod(phase,1.0)*COUNT),0,COUNT-1)

func draw_local(canvas: CanvasItem,index: int) -> void:
	canvas.draw_texture_rect_region(texture,Rect2(-PIVOT,Vector2(CELL,CELL)),Rect2(clampi(index,0,COUNT-1)*CELL,0,CELL,CELL),Color.WHITE,false,true)
