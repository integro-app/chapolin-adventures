extends RefCounted
const DROP_WARNING := 1.0
const DROP_DURATION := 0.65
const DROP_HEIGHT := 112.0

static func drop_y(floor_y: float,elapsed: float) -> float:
	var u: float = clampf((elapsed-DROP_WARNING)/DROP_DURATION,0.0,1.0)
	return floor_y-DROP_HEIGHT*(1.0-u*u)

static func draw_hatch(canvas: CanvasItem,patrol: Vector3,elapsed: float) -> void:
	var x: float = patrol.x
	var floor_y: float = patrol.z
	var y: float = floor_y-DROP_HEIGHT-100.0
	# The hatch belongs to the backdrop and is never a collision surface.
	canvas.draw_rect(Rect2(x-24,y-5,48,10),Color("#37313c"))
	canvas.draw_line(Vector2(x-24,y-5),Vector2(x+24,y-5),Color("#a8947c"),2)
	var lit: bool = elapsed>=0.0 and elapsed<DROP_WARNING
	var tint: Color = Color("#f4be6b") if lit else Color("#70665f")
	canvas.draw_circle(Vector2(x+22,y-10),4,tint)
	if lit:
		var alpha: float = 0.45+0.4*absf(sin(elapsed*15.0))
		canvas.draw_rect(Rect2(x-19,floor_y-4,38,4),Color(1,0.52,0.22,alpha))
		canvas.draw_line(Vector2(x,y+5),Vector2(x,floor_y-8),Color(1,0.65,0.3,0.20),1)
		canvas.draw_string(ThemeDB.fallback_font,Vector2(x-5,floor_y-13),"!",HORIZONTAL_ALIGNMENT_LEFT,-1,16,Color("#ffd18c"))

static func draw_architecture(canvas: CanvasItem,art,camera: float,clock: float) -> void:
	# Distinct elevations use real HD pieces, foreground contact remains in main.
	for room in [[460.0,860.0,-279.0,-15.0,"bg_reception"],[1170.0,1370.0,-150.0,110.0,"bg_silent_film"],[4840.0,5240.0,-225.0,40.0,"bg_theater"]]:
		var l: float = float(room[0])
		var rr: float = float(room[1])
		var top: float = float(room[2])
		var floor_y: float = float(room[3])
		if rr<camera-240.0 or l>camera+880.0:
			continue
		canvas.draw_rect(Rect2(l,top,rr-l,floor_y-top),Color("#292a38"))
		art.piece(canvas,String(room[4]),Rect2(l,top,rr-l,floor_y-top),Color(0.59,0.59,0.65))
		canvas.draw_rect(Rect2(l,top,rr-l,9),Color("#4b414b"))
		for j in range(ceili((rr-l)/145.0)+1):
			var xx: float = minf(rr-5,l+float(j)*145.0)
			canvas.draw_rect(Rect2(xx,top,5,floor_y-top),Color("#514651"))
			canvas.draw_line(Vector2(xx+3,top+8),Vector2(xx+3,floor_y),Color("#997b6b"),1)
		for j in range(2):
			var xx: float = l+(rr-l)*(0.25+float(j)*0.5)
			art.at_feet(canvas,"light_rig",xx,top+70.0,62.0,Color(0.9,0.81,0.72))
			canvas.draw_colored_polygon(PackedVector2Array([Vector2(xx-6,top+65),Vector2(xx+6,top+65),Vector2(xx+70,floor_y),Vector2(xx-70,floor_y)]),Color(1,0.79,0.52,0.045))
	# Low-depot signage and a cable linking the crate plate to the gate.
	if camera+880.0>=1260.0 and camera-240.0<=1630.0:
		canvas.draw_rect(Rect2(1260,300,370,240),Color("#242632"))
		art.piece(canvas,"bg_prop_storage",Rect2(1260,304,370,236),Color(0.55,0.64,0.71))
		for xx in [1260.0,1380.0,1500.0,1625.0]:
			canvas.draw_rect(Rect2(xx,300,5,240),Color("#5b5057"))
		canvas.draw_line(Vector2(1458,534),Vector2(1458,510),Color("#a18362"),2)
		canvas.draw_line(Vector2(1458,510),Vector2(1480,510),Color("#a18362"),2)
		canvas.draw_rect(Rect2(1360,335,180,20),Color("#342f3a"))
		canvas.draw_string(ThemeDB.fallback_font,Vector2(1360,349),"DEPÓSITO DE FILMES",HORIZONTAL_ALIGNMENT_CENTER,180,10,Color("#e0c5a0"))
		art.at_feet(canvas,"light_rig",1330,376,54,Color(0.84,0.88,0.91))
		art.at_feet(canvas,"light_rig",1580,376,54,Color(0.84,0.88,0.91))
		# Ambient dust, deterministic and bounded; no particles nodes or allocations per object.
		for j in range(12):
			var xx: float = 1275.0+fposmod(float(j)*43.0+clock*5.0,340.0)
			var yy: float = 360.0+fposmod(float(j)*27.0-clock*6.0,165.0)
			canvas.draw_circle(Vector2(xx,yy),1.0,Color(0.84,0.79,0.65,0.18))

# On a shared landing, choose a ladder that actually travels in the requested direction.
# Preserve the default F01 ladder selection and the approved animation/physics.
static func ladder_for_direction(ladders: Array[Rect2],x: float,y: float,direction: float) -> Rect2:
	var best := Rect2()
	var distance := INF
	for ladder in ladders:
		var dx: float = absf(x-ladder.get_center().x)
		if dx>28.0 or y<ladder.position.y-4.0 or y>ladder.end.y+4.0:
			continue
		var can_ascend: bool = direction<0.0 and y>ladder.position.y+1.0
		var can_descend: bool = direction>0.0 and y<ladder.end.y-1.0
		if (can_ascend or can_descend) and dx<distance:
			distance=dx
			best=ladder
	return best
