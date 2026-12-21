extends RefCounted
# Draw, obstacle and damage use the same timed geometry. All times are in-game.
const OIL := [
	{"x":2390.0,"floor":300.0,"source":160.0,"period":3.80,"offset":0.13},
	{"x":4125.0,"floor":300.0,"source":160.0,"period":4.20,"offset":1.28},
]
const DOORS := [
	{"x":3180.0,"floor":300.0,"width":80.0,"height":120.0,"period":5.45,"offset":0.0},
	{"x":5000.0,"floor":300.0,"width":80.0,"height":120.0,"period":5.45,"offset":1.19},
]
const SPARKS := [
	{"x":5675.0,"floor":300.0,"period":3.55,"offset":0.46},
]

const OIL_WARN := 0.90
const OIL_BEGIN := 1.62
const OIL_TOUCH := 2.24
const OIL_END := 2.42
const DOOR_WARN := 2.48
const DOOR_DOWN := 3.28
const DOOR_CLOSED := 3.78
const DOOR_UP := 4.68
const DOOR_CLEAR := 5.23
const SPARK_WARN := 0.90
const SPARK_ON := 1.68
const SPARK_OFF := 2.31

static func _phase(spec: Dictionary, seconds: float) -> float:
	return fposmod(seconds+float(spec.offset),float(spec.period))

static func oil_state(spec: Dictionary, seconds: float) -> Dictionary:
	var age := _phase(spec,seconds)
	var source := Vector2(float(spec.x),float(spec.source))
	var floor_point := Vector2(source.x,float(spec.floor))
	var mode := "idle"
	var contact := Rect2()
	if age>=OIL_WARN and age<OIL_BEGIN:
		mode = "warning"
	elif age>=OIL_BEGIN and age<OIL_TOUCH:
		mode = "falling"
		var p := clampf((age-OIL_BEGIN)/(OIL_TOUCH-OIL_BEGIN),0.0,1.0)
		var center := source.lerp(floor_point-Vector2(0,5),p*p)
		contact = Rect2(center-Vector2(4,6),Vector2(8,12))
	elif age>=OIL_TOUCH and age<OIL_END:
		mode = "splash"
		contact = Rect2(floor_point-Vector2(10,9),Vector2(20,9))
	return {"mode":mode,"source":source,"floor":floor_point,"contact":contact,"age":age}

static func door_state(spec: Dictionary, seconds: float) -> Dictionary:
	var age := _phase(spec,seconds)
	var full := Rect2(float(spec.x)-float(spec.width)*0.5,float(spec.floor)-float(spec.height),float(spec.width),float(spec.height))
	var mode := "open"
	var down := 0.0
	if age>=DOOR_WARN and age<DOOR_DOWN:
		mode = "warning"
	elif age>=DOOR_DOWN and age<DOOR_CLOSED:
		mode = "descending"
		down = smoothstep(0.0,1.0,(age-DOOR_DOWN)/(DOOR_CLOSED-DOOR_DOWN))
	elif age>=DOOR_CLOSED and age<DOOR_UP:
		mode = "closed"
		down = 1.0
	elif age>=DOOR_UP and age<DOOR_CLEAR:
		mode = "ascending"
		down = 1.0-smoothstep(0.0,1.0,(age-DOOR_UP)/(DOOR_CLEAR-DOOR_UP))
	var panel := Rect2(full.position,Vector2(full.size.x,roundf(full.size.y*down)))
	return {"mode":mode,"frame":full,"panel":panel,"age":age}

static func spark_state(spec: Dictionary, seconds: float) -> Dictionary:
	var age := _phase(spec,seconds)
	var floor_point := Vector2(float(spec.x),float(spec.floor))
	var mode := "active" if age>=SPARK_ON and age<SPARK_OFF else ("warning" if age>=SPARK_WARN and age<SPARK_ON else "idle")
	var field := Rect2(floor_point-Vector2(20,36),Vector2(40,36))
	return {"mode":mode,"floor":floor_point,"field":field,"age":age}

static func barriers(seconds: float) -> Array[Rect2]:
	var result: Array[Rect2] = []
	for spec in DOORS:
		var state := door_state(spec,seconds)
		if state.mode=="closed":
			result.append(state.frame)
	return result

static func hit(body: Rect2, feet: Vector2, seconds: float) -> Vector2:
	if not body.has_area():
		return Vector2.INF
	for spec in OIL:
		if absf(feet.x-float(spec.x))>body.size.x*0.5+14.0 or feet.y>float(spec.floor)+5:
			continue
		var state := oil_state(spec,seconds)
		var contact: Rect2 = state.contact
		if contact.has_area() and contact.intersects(body):
			return contact.get_center()
	for spec in DOORS:
		if absf(feet.x-float(spec.x))>body.size.x*0.5+float(spec.width)*0.5 or feet.y>float(spec.floor)+5:
			continue
		var state := door_state(spec,seconds)
		var panel: Rect2 = state.panel
		if state.mode=="descending" and panel.has_area() and panel.intersects(body):
			# The lip is the force origin, but only at an actual body overlap.
			return Vector2(panel.get_center().x,minf(panel.end.y,body.end.y))
	for spec in SPARKS:
		if absf(feet.x-float(spec.x))>body.size.x*0.5+20.0 or feet.y>float(spec.floor)+5:
			continue
		var state := spark_state(spec,seconds)
		var field: Rect2 = state.field
		if state.mode=="active" and field.intersects(body):
			return field.get_center()
	return Vector2.INF

static func _signal(age: float) -> Color:
	return Color("#ffd577") if fposmod(age*6.0,1.0)<0.58 else Color("#bd653d")

static func draw(c: CanvasItem, camera: Vector2, seconds: float) -> void:
	var view := Rect2(camera-Vector2(48,36),Vector2(736,432))
	for spec in OIL:
		var source := Vector2(float(spec.x),float(spec.source))
		if not view.intersects(Rect2(source-Vector2(24,12),Vector2(48,float(spec.floor)-source.y+16))):
			continue
		var state := oil_state(spec,seconds)
		var floor_point: Vector2 = state.floor
		var contact: Rect2 = state.contact
		# Amber lamp and chevrons give the exact lane before a drop.
		c.draw_rect(Rect2(source-Vector2(17,9),Vector2(34,9)),Color("#61515e"))
		c.draw_rect(Rect2(source-Vector2(12,7),Vector2(24,2)),Color("#a78079"))
		c.draw_rect(Rect2(source-Vector2(6,1),Vector2(12,5)),Color("#44414b"))
		c.draw_rect(Rect2(floor_point-Vector2(12,3),Vector2(24,2)),Color("#514453"))
		if state.mode=="warning":
			var warning_color := _signal(float(state.age))
			c.draw_rect(Rect2(source-Vector2(3,5),Vector2(6,3)),warning_color)
			for dx in [-11.0,7.0]:
				var p := floor_point+Vector2(float(dx),-7)
				c.draw_line(p-Vector2(2,5),p+Vector2(2,0),warning_color,1)
			c.draw_rect(Rect2(source-Vector2(2,-5),Vector2(4,5)),Color("#b48756"))
		elif state.mode=="falling":
			c.draw_rect(contact.grow_individual(-2,-3,-2,0),Color("#74565f"))
			c.draw_rect(contact.grow_individual(0,-6,0,-2),Color("#9b7470"))
			c.draw_rect(Rect2(contact.position+Vector2(2,7),Vector2(3,2)),Color("#dfb481"))
		elif state.mode=="splash":
			var color := Color("#c99872")
			c.draw_rect(contact.grow_individual(-1,-6,-1,-1),Color("#805862"))
			c.draw_rect(Rect2(contact.position+Vector2(2,3),Vector2(3,3)),color)
			c.draw_rect(Rect2(contact.end-Vector2(5,5),Vector2(3,2)),color)
	for spec in DOORS:
		var x: float = spec.x
		var floor_y: float = spec.floor
		var w: float = spec.width
		if not view.intersects(Rect2(x-w*0.5-12,floor_y-float(spec.height)-22,w+24,float(spec.height)+22)):
			continue
		var state := door_state(spec,seconds)
		var frame: Rect2 = state.frame
		var panel: Rect2 = state.panel
		for edge in [frame.position.x-5,frame.end.x]:
			c.draw_rect(Rect2(float(edge),frame.position.y,5,frame.size.y),Color("#4f4552"))
			c.draw_rect(Rect2(float(edge)+1,frame.position.y,1,frame.size.y),Color("#a57c70"))
		c.draw_rect(Rect2(frame.position-Vector2(7,13),Vector2(frame.size.x+14,14)),Color("#635160"))
		c.draw_rect(Rect2(frame.position-Vector2(7,12),Vector2(frame.size.x+14,2)),Color("#b1907e"))
		var lamp := Color("#75a493") if state.mode=="open" else _signal(float(state.age))
		c.draw_rect(Rect2(frame.get_center().x-5,frame.position.y-9,10,6),Color("#443d4e"))
		c.draw_rect(Rect2(frame.get_center().x-3,frame.position.y-8,6,3),lamp)
		if state.mode=="warning" or state.mode=="descending":
			for stripe in range(7):
				var px := frame.position.x+3+float(stripe)*11
				c.draw_line(Vector2(px,floor_y-3),Vector2(px+5,floor_y-8),lamp,1)
		if not panel.has_area():
			continue
		c.draw_rect(panel,Color("#695565"))
		for row in range(0,int(panel.size.y),8):
			var y := panel.position.y+float(row)
			c.draw_rect(Rect2(panel.position.x,y,panel.size.x,1),Color("#b38a7a"))
			if y+1<panel.end.y:
				c.draw_rect(Rect2(panel.position.x,y+1,panel.size.x,1),Color("#796070"))
		var lip := minf(panel.size.y,5.0)
		c.draw_rect(Rect2(panel.position.x,panel.end.y-lip,panel.size.x,lip),Color("#f0ab62") if state.mode=="descending" else Color("#9c726b"))
		if state.mode=="descending" and lip>=3:
			for stripe in range(8):
				c.draw_rect(Rect2(panel.position.x+3+float(stripe)*10,panel.end.y-3,4,3),Color("#6b4150"))
	for spec in SPARKS:
		var floor_point := Vector2(float(spec.x),float(spec.floor))
		if not view.intersects(Rect2(floor_point-Vector2(28,48),Vector2(56,56))):
			continue
		var state := spark_state(spec,seconds)
		var field: Rect2 = state.field
		var base := Rect2(floor_point-Vector2(19,10),Vector2(38,10))
		c.draw_rect(base,Color("#574a59"))
		c.draw_rect(Rect2(base.position,Vector2(base.size.x,2)),Color("#a98076"))
		if state.mode=="warning":
			c.draw_rect(Rect2(base.get_center()-Vector2(3,1),Vector2(6,3)),_signal(float(state.age)))
		elif state.mode=="active":
			c.draw_rect(field,Color(0.95,0.56,0.21,0.13))
			for ray in range(5):
				var p := fposmod(float(state.age)*8.0+float(ray)*0.21,1.0)
				var dx := float(ray-2)*8.0
				var at := floor_point+Vector2(dx*p,-10.0-25.0*p)
				c.draw_line(at+Vector2(-3,4),at,Color("#e5a068"),2)
				c.draw_rect(Rect2(at-Vector2(1,1),Vector2(2,2)),Color("#ffe4a1"))
