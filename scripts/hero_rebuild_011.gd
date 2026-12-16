extends RefCounted
# CA-HERO-REBUILD-011 — alert breathing candidate selected for in-game review.
const PATH := "res://assets/chapolin/hero_rebuild_011/idle.png"
const CELL := 192
const PIVOT := Vector2(96,176)
const COUNT := 8
const Scale = preload("res://scripts/character_scale.gd")
# One reference height for all eight poses; do not normalize alpha bounds per frame.
const SOURCE_BODY_PX := 100.0
var texture: Texture2D
var ready := false

const Safe = preload("res://scripts/safe_texture.gd")
static func load_atlas() -> Texture2D:
	var tex: Texture2D = Safe.load_texture(PATH)
	if tex==null or tex.get_size()!=Vector2(CELL*COUNT,CELL):
		return null
	return tex

func load_all() -> void:
	texture=load_atlas()
	ready=texture!=null

const FRAME_SECONDS := 0.18
const CYCLE_SECONDS := FRAME_SECONDS * COUNT

static func frame_at(elapsed: float) -> int:
	return clampi(floori(fposmod(maxf(elapsed,0.0),CYCLE_SECONDS)/FRAME_SECONDS),0,COUNT-1)

static func destination(collision_px: float=101.0) -> Rect2:
	return Scale.hero_atlas_rect(Vector2(CELL,CELL),PIVOT,SOURCE_BODY_PX,collision_px)

func draw_local(canvas: CanvasItem,index: int,collision_px: float=101.0) -> void:
	canvas.draw_texture_rect_region(texture,destination(collision_px),Rect2(clampi(index,0,COUNT-1)*CELL,0,CELL,CELL),Color.WHITE,false,true)
