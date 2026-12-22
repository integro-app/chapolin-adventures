extends RefCounted
# Original, user-selected CA16 sheets. Only registration and runtime timing
# are refined. No redesigned pixels, no pose-dependent scaling.
const Scale=preload("res://scripts/character_scale.gd")
const CELL:=Vector2(192,192)
const GROUND_PIVOT:=Vector2(96,176)
const SWIM_PIVOT:=Vector2(87,108)
const FALL_BODY_PX:=108.0
const LAND_BODY_PX:=83.0
const LOVE_BODY_PX:=90.0
const SWIM_BODY_PX:=100.0
const SWIM_CYCLE_DISTANCE:=108.0
const SWIM_HEIGHT:=32.0
const SWIM_WIDTH:=50.0
const SWIM_BODY_OFFSET:=14.0
const SWIM_SURFACE:=300.0
const SWIM_LEFT:=3070.0
const SWIM_RIGHT:=3320.0
const SWIM_BOTTOM:=420.0
const SWIM_SPEED:=116.0
const SWIM_VERTICAL_SPEED:=78.0
const SWIM_EXIT_SPEED:=-320.0
const POOL:=Rect2(SWIM_LEFT,SWIM_SURFACE,SWIM_RIGHT-SWIM_LEFT,SWIM_BOTTOM-SWIM_SURFACE)

static func fall_frame(elapsed:float,distance:float)->int:
	# Do not loop a falling pose or visually land before contact.
	if distance<=28.0:return 4 if distance>12.0 else 5
	return clampi(int(floor(maxf(0.0,elapsed)/0.08)),0,3)

static func land_frame(remaining:float,duration:float)->int:
	return 2+clampi(int(floor(clampf(1.0-remaining/maxf(duration,0.001),0.0,0.999999)*6.0)),0,5)

static func swim_phase(phase:float,travel:float)->float:
	return fposmod(phase+maxf(0.0,travel)/SWIM_CYCLE_DISTANCE,1.0)

static func swim_frame(phase:float)->int:
	return clampi(int(floor(fposmod(phase,1.0)*12.0)),0,11)

static func swim_entry(pos:Vector2,stage:int,grounded:bool,swinging:bool,climbing:bool,reentry:float)->bool:
	return stage==1 and not grounded and not swinging and not climbing and reentry<=0.0 and pos.x>SWIM_LEFT+8.0 and pos.x<SWIM_RIGHT-8.0 and pos.y>=SWIM_SURFACE+18.0 and pos.y<SWIM_BOTTOM

static func clamp_swim(pos:Vector2)->Vector2:
	return Vector2(clampf(pos.x,SWIM_LEFT+SWIM_WIDTH,SWIM_RIGHT-SWIM_WIDTH),clampf(pos.y,SWIM_SURFACE+21.0,SWIM_BOTTOM-8.0))

static func can_surface_jump(pos:Vector2)->bool:
	return pos.y<=SWIM_SURFACE+38.0

static func draw_pose(canvas:CanvasItem,texture:Texture2D,frame:int,body:float,pivot:Vector2=GROUND_PIVOT,offset:Vector2=Vector2.ZERO)->void:
	var destination:=Scale.hero_atlas_rect(CELL,pivot,body,101.0)
	destination.position+=offset
	canvas.draw_texture_rect_region(texture,destination,Rect2(Vector2(frame*192,0),CELL),Color.WHITE,false,true)
