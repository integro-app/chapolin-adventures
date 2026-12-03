extends RefCounted
# The director-approved GIF is the source of the exact 12 native poses.
const PATH := "res://assets/chapolin/hero_rebuild_001/idle.png"
const CELL := 192
const PIVOT := Vector2(96,176)
const COUNT := 12
const HOLDS := [0.18,0.16,0.18,0.16,0.18,0.23,0.23,0.40,0.23,0.18,0.16,0.30]
const BREATH_SECONDS := 0.86
const BREATH_WAIT := 5.16
const GIF_SECONDS := 2.59
const CYCLE_SECONDS := BREATH_WAIT+GIF_SECONDS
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

static func frame_at(time: float,limit: int=COUNT) -> int:
	var t: float = maxf(0.0,time)
	for i in range(limit):
		t-=float(HOLDS[i])
		if t<0.0:
			return i
	return limit-1

static func gif_frame(time: float) -> int:
	return frame_at(fposmod(maxf(0.0,time),GIF_SECONDS))

static func gameplay_frame(time: float) -> int:
	var t: float = fposmod(maxf(0.0,time),CYCLE_SECONDS)
	if t<BREATH_WAIT:
		return frame_at(fposmod(t,BREATH_SECONDS),5)
	return frame_at(t-BREATH_WAIT)

func draw_local(canvas: CanvasItem,index: int) -> void:
	canvas.draw_texture_rect_region(texture,Rect2(-PIVOT,Vector2(CELL,CELL)),Rect2(clampi(index,0,COUNT-1)*CELL,0,CELL,CELL),Color.WHITE,false,true)
