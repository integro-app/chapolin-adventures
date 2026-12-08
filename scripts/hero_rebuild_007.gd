extends RefCounted
# CA-HERO-REBUILD-007 — approved non-looping run start.
const PATH := "res://assets/chapolin/hero_rebuild_007/run_start.png"
const CELL := 192
const PIVOT := Vector2(96,176)
const COUNT := 8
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

static func frame_at(remaining: float,duration: float) -> int:
	var progress: float=1.0-clampf(remaining/maxf(duration,0.001),0.0,1.0)
	return clampi(floori(progress*COUNT),0,COUNT-1)

func draw_local(canvas: CanvasItem,index: int) -> void:
	canvas.draw_texture_rect_region(texture,Rect2(-PIVOT,Vector2(CELL,CELL)),Rect2(clampi(index,0,COUNT-1)*CELL,0,CELL,CELL),Color.WHITE,false,true)
