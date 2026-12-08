extends RefCounted
# CA-HERO-REBUILD-005 — jump, descent and landing driven by physics.
const PATH := "res://assets/chapolin/hero_rebuild_005/jump.png"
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

static func frame_at(state: String,air_age: float,vertical_speed: float,landing_left: float,landing_duration: float) -> int:
	if state=="land":
		return 6 if landing_left>landing_duration*0.5 else 7
	if state=="land_approach":
		return 6
	if state=="fall":
		return 5
	if air_age<0.035:
		return 0
	if air_age<0.07:
		return 1
	if vertical_speed<-180.0:
		return 2
	if vertical_speed<-50.0:
		return 3
	if vertical_speed<70.0:
		return 4
	return 5

func draw_local(canvas: CanvasItem,index: int) -> void:
	canvas.draw_texture_rect_region(texture,Rect2(-PIVOT,Vector2(CELL,CELL)),Rect2(clampi(index,0,COUNT-1)*CELL,0,CELL,CELL),Color.WHITE,false,true)
