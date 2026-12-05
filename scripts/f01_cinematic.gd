extends RefCounted
const BootTexture = preload("res://scripts/safe_texture.gd")
# CA-F01-CINEMATIC-001: pure drawing. No physics, nodes or shaders.
const LIGHTS := [180.0, 1120.0, 1710.0, 2280.0, 2940.0, 3346.0, 4385.0]
static var CONTACT: Texture2D = BootTexture.load_or_placeholder("res://assets/stage/ca_final_env_001a/contact_shadow.svg",Vector2i(128,32))

static func shadow_strength(distance: float) -> float:
	return 0.80 * (1.0 - clampf(distance / 150.0, 0.0, 1.0))

static func contact(canvas: CanvasItem, feet: Vector2, surface: Rect2, body_width: float) -> void:
	var distance: float = surface.position.y - feet.y
	if distance < -1.0 or distance >= 150.0:
		return
	var width: float = body_width * lerpf(1.0, 0.56, clampf(distance/150.0,0.0,1.0))
	var left: float = maxf(surface.position.x, feet.x - width * 0.5)
	var right: float = minf(surface.end.x, feet.x + width * 0.5)
	if right <= left or width <= 0.0:
		return
	var tex_size: Vector2 = CONTACT.get_size()
	var src := Rect2((left - (feet.x-width*0.5))/width*tex_size.x,0.0,(right-left)/width*tex_size.x,tex_size.y)
	canvas.draw_texture_rect_region(CONTACT,Rect2(left,surface.position.y,right-left,7.0),src,Color(1,1,1,shadow_strength(distance)),false,true)

static func beam(canvas: CanvasItem, x: float, elapsed: float, cool: bool) -> void:
	var sway: float = sin(elapsed * 0.48 + x * 0.012) * 20.0
	var tint := Color(0.66,0.83,1.0,0.025) if cool else Color(1.0,0.79,0.48,0.032)
	for i in range(3):
		var w: float = 74.0 - float(i)*17.0
		canvas.draw_colored_polygon(PackedVector2Array([Vector2(x-4,32),Vector2(x+4,32),Vector2(x+sway+w,290),Vector2(x+sway-w,290)]),tint)
	for i in range(6):
		var y: float = 62.0 + fposmod(elapsed * (7.0+float(i%3)) + float(i)*39.0,211.0)
		var spread: float = (y-32.0)/258.0
		var px: float = x+sway*spread+sin(elapsed*0.8+float(i)*2.4)*47.0*spread
		canvas.draw_rect(Rect2(Vector2(px,y).round(),Vector2(1,1)),Color(1.0,0.88,0.66,0.24))

static func spark(canvas: CanvasItem, pos: Vector2, radius: float, tint: Color) -> void:
	var p: Vector2 = pos.round()
	canvas.draw_line(p-Vector2(radius,0),p+Vector2(radius,0),tint,1.0)
	canvas.draw_line(p-Vector2(0,radius),p+Vector2(0,radius),tint,1.0)
	canvas.draw_rect(Rect2(p-Vector2.ONE,Vector2(2,2)),Color(1,0.97,0.83,tint.a))

static func resize_aura(canvas: CanvasItem, feet: Vector2, height: float, progress: float) -> void:
	var center: Vector2 = feet-Vector2(0,height*0.5)
	var p: float = clampf(progress,0.0,1.0)
	var fade: float = sin(p*PI)
	for i in range(8):
		var angle: float = float(i)*TAU/8.0+p*TAU
		var point: Vector2 = center+Vector2(cos(angle)*maxf(13.0,height*0.36),sin(angle)*maxf(19.0,height*0.55))
		spark(canvas,point,2.0,Color(0.65,1.0,0.72,fade*0.75))
