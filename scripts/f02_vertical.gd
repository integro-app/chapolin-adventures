extends RefCounted
const MIN_Y := -360.0
const MAX_Y := 720.0
const LOWER_LEFT := 2830.0
const LOWER_RIGHT := 3290.0
const LOWER_FLOOR := 600.0

static func bay_at(x: float) -> Vector3:
	if x>=1248.0 and x<=1642.0:
		return Vector3(1260,1630,540)
	if x>=LOWER_LEFT-12.0 and x<=LOWER_RIGHT+12.0:
		return Vector3(LOWER_LEFT,LOWER_RIGHT,LOWER_FLOOR)
	return Vector3.ZERO

static func in_lower_bay(x: float) -> bool:
	return bay_at(x).z>0.0

static func fall_limit(x: float) -> float:
	var bay: Vector3 = bay_at(x)
	return bay.z+135.0 if bay.z>0.0 else 435.0

static func clamp_lower_x(x: float,feet: float,next_x: float,half: float) -> float:
	var bay: Vector3 = bay_at(x)
	if bay.z>0.0 and feet>330.0:
		return clampf(next_x,bay.x+half,bay.y-half)
	return next_x

static func camera_offset(x: float,feet: float,legacy_y: float) -> float:
	if feet>300.0 and in_lower_bay(x):
		return clampf(feet-300.0,0.0,MAX_Y-360.0)
	return clampf(legacy_y,MIN_Y,0.0)

static func band(feet: float) -> String:
	if feet<=60.0:
		return "CABINE SUPERIOR"
	if feet>385.0:
		return "SUBSOLO"
	return "PALCO"

# Decorative walls stay behind physical platforms; no repeated full-size floor image
# in the open shaft. Art is reused from F02, tinted locally, never scaled with the hero.
static func draw_depth(canvas: CanvasItem,art,camera: float) -> void:
	if camera+880.0>=1590.0 and camera-240.0<=2300.0:
		canvas.draw_rect(Rect2(1590,-360,710,390),Color("#242638"))
		for i in range(4):
			var x: float = 1590.0+float(i)*178.0
			var w: float = minf(178.0,2300.0-x)
			art.piece(canvas,"bg_sound_room",Rect2(x,-285,w,315),Color(0.55,0.60,0.72))
			canvas.draw_rect(Rect2(x,-310,8,340),Color("#403b49"))
			canvas.draw_line(Vector2(x+7,-310),Vector2(x+7,30),Color("#84726c"),2)
			canvas.draw_line(Vector2(x,-290),Vector2(x+w,-225),Color("#58505c"),3)
			art.at_feet(canvas,"light_rig",x+w*0.5,-177.0,70.0,Color(0.91,0.85,0.81))
		canvas.draw_rect(Rect2(1590,24,710,6),Color("#67545a"))
		canvas.draw_rect(Rect2(1850,-210,190,21),Color("#302936"))
		canvas.draw_string(ThemeDB.fallback_font,Vector2(1850,-195),"CABINE DE ILUMINAÇÃO",HORIZONTAL_ALIGNMENT_CENTER,190,11,Color("#e4c49b"))
	if camera+880.0>=LOWER_LEFT and camera-240.0<=LOWER_RIGHT:
		canvas.draw_rect(Rect2(LOWER_LEFT,300,LOWER_RIGHT-LOWER_LEFT,420),Color("#20232d"))
		for i in range(3):
			var x: float = LOWER_LEFT+float(i)*154.0
			var w: float = minf(154.0,LOWER_RIGHT-x)
			art.piece(canvas,"bg_prop_storage",Rect2(x,330,w,270),Color(0.58,0.68,0.72))
			canvas.draw_rect(Rect2(x,300,8,300),Color("#41414b"))
			canvas.draw_line(Vector2(x+7,315),Vector2(x+7,598),Color("#80726a"),2)
			canvas.draw_line(Vector2(x+8,324),Vector2(x+w,375),Color("#56525b"),3)
			art.at_feet(canvas,"light_rig",x+w*0.5,396.0,54.0,Color(0.75,0.83,0.88))
		canvas.draw_rect(Rect2(LOWER_LEFT,600,LOWER_RIGHT-LOWER_LEFT,60),Color("#342c38"))
		canvas.draw_rect(Rect2(2960,345,190,22),Color("#302936"))
		canvas.draw_string(ThemeDB.fallback_font,Vector2(2960,360),"SUBSOLO • MECANISMOS",HORIZONTAL_ALIGNMENT_CENTER,190,11,Color("#e4c49b"))

static func draw_pits(canvas: CanvasItem,grounds: Array[Rect2],camera: float) -> void:
	var middle: Array[Rect2]=[]
	for floor in grounds:
		if is_equal_approx(floor.position.y,300.0):
			middle.append(floor)
	for i in range(middle.size()-1):
		var l: float = middle[i].end.x
		var rr: float = middle[i+1].position.x
		if rr<camera-240.0 or l>camera+880.0:
			continue
		var bay: Vector3 = bay_at((l+rr)*0.5)
		if bay.z>0.0:
			# The shaft is real space, not a kill pit at the middle floor.
			canvas.draw_line(Vector2(l,300),Vector2(l,bay.z),Color("#786452"),4)
			canvas.draw_line(Vector2(rr,300),Vector2(rr,bay.z),Color("#786452"),4)
			continue
		canvas.draw_rect(Rect2(l,300,rr-l,145),Color("#171722"))
		canvas.draw_line(Vector2(l,300),Vector2(l,435),Color("#59474a"),6)
		canvas.draw_line(Vector2(rr,300),Vector2(rr,435),Color("#59474a"),6)
		canvas.draw_line(Vector2(l+8,307),Vector2(rr-8,360),Color("#322a38"),3)
		canvas.draw_line(Vector2(l+8,360),Vector2(rr-8,307),Color("#322a38"),3)
