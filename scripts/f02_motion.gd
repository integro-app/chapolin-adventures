extends RefCounted
# Endpoint dwell; deterministic travel tied to gameplay clock.
const Living = preload("res://scripts/f02_living.gd")
const Polish = preload("res://scripts/f02_polish.gd")
static func rect_at(spec: Dictionary,clock: float) -> Rect2:
	var vertical: bool = String(spec.get("axis","x"))=="y"
	var start: float = float(spec.get("max_y",spec["y"])) if vertical else float(spec["min_x"])
	var finish: float = float(spec.get("min_y",spec["y"])) if vertical else float(spec["max_x"])
	var travel: float = maxf(0.1,absf(finish-start)/maxf(1.0,float(spec["speed"])))
	var dwell: float = maxf(0.2,float(spec.get("dwell",1.0)))
	var t: float = fposmod(clock+float(spec.get("offset",0.0)),2.0*(travel+dwell))
	var u: float = 0.0
	if t<dwell:
		u=0.0
	elif t<dwell+travel:
		u=(t-dwell)/travel
	elif t<2.0*dwell+travel:
		u=1.0
	else:
		u=1.0-(t-2.0*dwell-travel)/travel
	var pos: float = lerpf(start,finish,clampf(u,0.0,1.0))
	return Rect2(float(spec["min_x"]) if vertical else pos,pos if vertical else float(spec["y"]),float(spec["width"]),14.0)

static func draw_machine(canvas: CanvasItem,rect: Rect2,spec: Dictionary,art,clock: float=0.0,held: bool=false) -> void:
	var vertical: bool = String(spec.get("axis","x"))=="y"
	var x: float = rect.get_center().x
	if vertical:
		var top: float = float(spec["min_y"])
		var bottom: float = float(spec["max_y"])
		for rail_x in [rect.position.x+3.0,rect.end.x-3.0]:
			canvas.draw_line(Vector2(rail_x,top-35),Vector2(rail_x,bottom+12),Color("#3d3441"),7.0)
			canvas.draw_line(Vector2(rail_x,top-35),Vector2(rail_x,bottom+12),Color("#aa8b72"),2.0)
		canvas.draw_rect(Rect2(rect.position.x-3,top-43,rect.size.x+6,11),Color("#61515a"))
		Living.gear(canvas,Vector2(x,top-38),7.0,(rect.position.y-top)/8.0)
		var previous: Rect2 = rect_at(spec,maxf(0.0,clock-0.04))
		var moving: bool = not held and previous.position.distance_to(rect.position)>0.08
		canvas.draw_circle(Vector2(rect.end.x-4,rect.position.y-14),3.0,Color("#d97460") if held else (Color("#e2aa5c") if moving else Color("#9dd294")))
		canvas.draw_line(Vector2(x,top-30),Vector2(x,rect.position.y),Color("#b8a18c"),2.0)
	else:
		var left: float = float(spec["min_x"])+rect.size.x*0.5
		var right: float = float(spec["max_x"])+rect.size.x*0.5
		var rail_y: float = rect.position.y-48.0
		canvas.draw_line(Vector2(left,rail_y),Vector2(right,rail_y),Color("#403541"),8)
		canvas.draw_line(Vector2(left,rail_y-2),Vector2(right,rail_y-2),Color("#bc9d7f"),2)
		for dx in [-22.0,22.0]:
			Living.gear(canvas,Vector2(x+dx,rail_y),5.0,rect.position.x/7.0)
			canvas.draw_line(Vector2(x+dx,rail_y+3),Vector2(x+dx,rect.position.y),Color("#bda58c"),2)
	if art.cinematic_ready or art.scenic_ready:
		if vertical:
			# Cage is decorative; boardable floor remains exactly rect.position.y.
			# Cage fits a 101-unit hero with antenna clearance. Deck stays at the docking coordinate.
			var cage: Rect2 = Polish.lift_cabin(rect)
			# Open cabin: no opaque sprite covering the rider or the wall behind it.
			canvas.draw_rect(Rect2(cage.position,Vector2(cage.size.x,8)),Color("#59454a"))
			canvas.draw_line(cage.position+Vector2(2,1),Vector2(cage.end.x-2,cage.position.y+1),Color("#d1ad7c"),2)
			for side_x in [cage.position.x+3.0,cage.end.x-3.0]:
				canvas.draw_line(Vector2(side_x,cage.position.y+8),Vector2(side_x,rect.position.y),Color("#705b54"),5)
				canvas.draw_line(Vector2(side_x-1,cage.position.y+9),Vector2(side_x-1,rect.position.y),Color("#c5a47a"),1)
		else:
			art.piece(canvas,"cin_carrier",Rect2(rect.position-Vector2(0,29),Vector2(rect.size.x,43)),Color(0.88,0.85,0.85))
	canvas.draw_rect(rect,Color("#3d303b"))
	if not art.draw_moving(canvas,rect):
		canvas.draw_rect(rect.grow(-2),Color("#a67953"))
	canvas.draw_line(rect.position,Vector2(rect.end.x,rect.position.y),Color("#f1c889"),2)
	for i in range(4):
		canvas.draw_rect(Rect2(rect.position.x+7+float(i)*18,rect.end.y-5,7,3),Color("#d6a85d"))
	canvas.draw_string(ThemeDB.fallback_font,Vector2(rect.position.x-20,rect.position.y+27),String(spec.get("label","")),HORIZONTAL_ALIGNMENT_CENTER,rect.size.x+40,9,Color("#e2c399"))
