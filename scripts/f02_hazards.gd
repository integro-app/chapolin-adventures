extends RefCounted
const WARNING := 0.95
const FALL := 0.65
const IMPACT := 0.22
const HALF := 11.0
const ARM_RADIUS := 230.0
const RESET_RADIUS := 305.0
const LOWER_TOLERANCE := 12.0

# A fresh approach always starts at the warning, never midway through impact.
static func advance_local(spec: Vector4,age: float,hero: Vector2,delta: float) -> float:
	var dx: float=absf(hero.x-spec.x)
	var near_height: bool=hero.y>=spec.y-215.0 and hero.y<=spec.y+80.0
	if age<0.0:
		return 0.0 if dx<=ARM_RADIUS and near_height else -1.0
	if dx>RESET_RADIUS or hero.y>spec.y+150.0 or hero.y<spec.y-285.0:
		return -1.0
	return age+maxf(0.0,delta)

static func local_clock(spec: Vector4,age: float) -> float:
	return age-spec.w

static func hits_lane(spec: Vector4,age: float,hero: Rect2,feet_y: float) -> bool:
	# A trap landing on an elevated deck must not hit a player on the floor below.
	return age>=0.0 and feet_y<=spec.y+LOWER_TOLERANCE and hits(spec,local_clock(spec,age),hero)
static func phase(spec: Vector4,clock: float) -> float:
	return fposmod(clock+spec.w,spec.z)
static func position(spec: Vector4,clock: float) -> Vector2:
	var t: float = phase(spec,clock)
	var progress: float = clampf((t-WARNING)/FALL,0.0,1.0)
	return Vector2(spec.x,lerpf(spec.y-170.0,spec.y-HALF,progress*progress))
static func active(spec: Vector4,clock: float) -> bool:
	var t: float = phase(spec,clock)
	return t>=WARNING and t<WARNING+FALL+IMPACT
static func hits(spec: Vector4,clock: float,hero: Rect2) -> bool:
	if not active(spec,clock):
		return false
	var c: Vector2 = position(spec,clock)
	return hero.intersects(Rect2(c-Vector2.ONE*HALF,Vector2.ONE*HALF*2.0))
static func draw_prop(canvas: CanvasItem,spec: Vector4,clock: float,art=null) -> void:
	var t: float = phase(spec,clock)
	if t>=WARNING+FALL+IMPACT:
		return
	var c: Vector2 = position(spec,clock)
	if t<WARNING:
		var alpha: float = 0.45+0.35*absf(sin(t*17.0))
		canvas.draw_rect(Rect2(spec.x-17,spec.y-4,34,4),Color(1,0.44,0.19,alpha))
		canvas.draw_line(Vector2(spec.x,spec.y-157.0),Vector2(spec.x,spec.y-7),Color(1,0.62,0.25,0.25),1)
		canvas.draw_string(ThemeDB.fallback_font,Vector2(spec.x-5,spec.y-12),"!",HORIZONTAL_ALIGNMENT_LEFT,-1,15,Color("#ffcf79"))
		canvas.draw_line(Vector2(spec.x,spec.y-218.0),c-Vector2(0,HALF),Color("#93806a"),2)
	if art!=null and art.cinematic_ready and art.piece(canvas,"cin_crate",Rect2(c-Vector2(11,11),Vector2(22,22))):
		pass
	else:
		canvas.draw_rect(Rect2(c-Vector2(12,12),Vector2(24,24)),Color("#352d38"))
		canvas.draw_rect(Rect2(c-Vector2(10,10),Vector2(20,20)),Color("#88818a"))
		canvas.draw_rect(Rect2(c-Vector2(9,8),Vector2(18,5)),Color("#dcba76"))
		for i in range(3):
			canvas.draw_line(c+Vector2(-9+float(i)*6,8),c+Vector2(-5+float(i)*6,2),Color("#d79b55"),3)
	if t>=WARNING+FALL:
		var spread: float = (t-WARNING-FALL)/IMPACT*16.0
		canvas.draw_line(Vector2(spec.x-spread,spec.y-2),Vector2(spec.x+spread,spec.y-2),Color("#edc79b"),2)
		var u: float = clampf((t-WARNING-FALL)/IMPACT,0.0,1.0)
		for i in range(6):
			var direction: float = -1.0 if i%2==0 else 1.0
			var c2 := Vector2(spec.x+direction*(5.0+float(i)*2.0)*u,spec.y-3.0-sin(u*PI)*(4.0+float(i)))
			canvas.draw_rect(Rect2(c2,Vector2(2,2)),Color(1.0,0.77,0.46,1.0-u))
