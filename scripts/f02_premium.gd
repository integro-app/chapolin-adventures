extends RefCounted
# Local progression gates: first reel before the trolley, projector before galpao.
static func unlocked(gate: Dictionary,films: Array[bool],levers: Array[bool]) -> bool:
	if String(gate["id"])=="film":
		return films.size()>0 and films[0]
	return levers.size()>1 and levers[1]

static func clamp_x(gates: Array[Dictionary],films: Array[bool],levers: Array[bool],x: float,next_x: float,half: float) -> float:
	var result: float = next_x
	for gate in gates:
		if unlocked(gate,films,levers):
			continue
		var wall: float = float(gate["x"])
		if result>x and x+half<=wall+0.001 and result+half>wall:
			result=wall-half
		elif result<x and x-half>=wall+14.0-0.001 and result-half<wall+14.0:
			result=wall+14.0+half
	return result

static func draw_gate(canvas: CanvasItem,gate: Dictionary,opened: bool,clock: float) -> void:
	var x: float = float(gate["x"])
	var y: float = float(gate["top"])
	var bottom: float = float(gate["floor"])
	# Recessed metal side posts and a roller shutter; opening is physically clear.
	var dark := Color("#413440")
	var rim := Color("#a58a71")
	canvas.draw_rect(Rect2(x-8,y-10,30,13),dark)
	canvas.draw_rect(Rect2(x-7,y-9,28,3),rim)
	for px in [x-7.0,x+16.0]:
		canvas.draw_rect(Rect2(px,y,5,bottom-y),dark)
		canvas.draw_line(Vector2(px+1,y),Vector2(px+1,bottom),rim,1)
	if not opened:
		canvas.draw_rect(Rect2(x,y,14,bottom-y),Color("#635763"))
		for i in range(ceili((bottom-y)/14.0)):
			var yy: float = y+float(i)*14.0
			canvas.draw_line(Vector2(x,yy),Vector2(x+14,yy),Color("#b39a80"),2)
	else:
		canvas.draw_rect(Rect2(x,y,14,12),Color("#807267"))
	var signal_color: Color = Color("#9ad095") if opened else Color("#e9b66b")
	canvas.draw_circle(Vector2(x+7,y-18),8,Color(signal_color.r,signal_color.g,signal_color.b,0.16))
	canvas.draw_circle(Vector2(x+7,y-18),4,signal_color)
	canvas.draw_rect(Rect2(x-55,bottom-35,49,18),Color("#302b37"))
	canvas.draw_string(ThemeDB.fallback_font,Vector2(x-55,bottom-23),String(gate["label"]),HORIZONTAL_ALIGNMENT_CENTER,49,8,signal_color)

static func near_locked(gates: Array[Dictionary],films: Array[bool],levers: Array[bool],x: float) -> String:
	for gate in gates:
		if not unlocked(gate,films,levers) and absf(x-float(gate["x"]))<=100.0:
			return "Pegue a lata de filme acima." if String(gate["id"])=="film" else "Acenda as 3 luzes e ligue o projetor."
	return ""

# Rolling scenic obstacles travel continuously, with a brief pause on reversals.
static func rolling_center(spec: Vector3,index: int,clock: float,radius: float) -> Vector2:
	var span: float = spec.y-spec.x
	var travel: float = maxf(0.1,span/(78.0+float(index%3)*9.0))
	var wait := 0.45
	var t: float = fposmod(clock+float(index)*0.71,2.0*(travel+wait))
	var u: float = 0.0
	if t<wait:
		u=0.0
	elif t<wait+travel:
		u=(t-wait)/travel
	elif t<2.0*wait+travel:
		u=1.0
	else:
		u=1.0-(t-2.0*wait-travel)/travel
	return Vector2(lerpf(spec.x,spec.y,clampf(u,0.0,1.0)),spec.z-radius)

static func draw_dock(canvas: CanvasItem,rect: Rect2,spec: Dictionary,clock: float) -> void:
	var vertical: bool = String(spec.get("axis","x"))=="y"
	var docks: Array[Vector2] = []
	if vertical:
		docks.append(Vector2(rect.position.x,float(spec["min_y"])))
		docks.append(Vector2(rect.position.x,float(spec["max_y"])))
	else:
		docks.append(Vector2(float(spec["min_x"]),rect.position.y))
		docks.append(Vector2(float(spec["max_x"]),rect.position.y))
	for dock in docks:
		var arrived: bool = rect.position.distance_to(dock)<1.0
		var tint: Color = Color("#97ce94") if arrived else Color("#d3ac72")
		# Marks sit behind the carrier and never resemble a solid floor.
		for i in range(3):
			var xx: float = dock.x+7.0+float(i)*24.0
			canvas.draw_line(Vector2(xx,dock.y+8),Vector2(xx+9,dock.y+8),Color(tint.r,tint.g,tint.b,0.48),2)
		var pole: Vector2 = dock+Vector2(-7,-22)
		canvas.draw_line(pole,pole+Vector2(0,22),Color("#876d60"),2)
		canvas.draw_circle(pole,6,Color("#3a303b"))
		canvas.draw_circle(pole,3,tint)
