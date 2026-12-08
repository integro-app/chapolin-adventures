extends RefCounted
# CA-HERO-REBUILD-004 — one-action candidate from the latest CA-16 sheet.
const PATH := "res://assets/chapolin/hero_rebuild_004/walk.png"
const CELL := 192
const PIVOT := Vector2(96,176)
const COUNT := 8
const Scale = preload("res://scripts/character_scale.gd")
# One reference height for all eight poses; do not normalize alpha bounds per frame.
const SOURCE_BODY_PX := 100.0
const DISTANCE := 152.0
const FPS := 10.0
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

static func destination(collision_px: float=101.0) -> Rect2:
	return Scale.hero_atlas_rect(Vector2(CELL,CELL),PIVOT,SOURCE_BODY_PX,collision_px)

func draw_local(canvas: CanvasItem,index: int,collision_px: float=101.0) -> void:
	canvas.draw_texture_rect_region(texture,destination(collision_px),Rect2(clampi(index,0,COUNT-1)*CELL,0,CELL,CELL),Color.WHITE,false,true)
