extends RefCounted
const Stage = preload("res://scripts/stage_f08.gd")
const WARN_AT := 1.14
const LIVE_AT := 1.82
const LIVE_END := 2.49
const SIGN_H := 19.0

static func state(spec: Dictionary,clock: float) -> Dictionary:
	var age := fposmod(clock+float(spec.offset),float(spec.period))
	var phase := "quiet"
	if age>=LIVE_END:
		phase="settle"
	elif age>=LIVE_AT:
		phase="live"
	elif age>=WARN_AT:
		phase="warning"
	return {"age":age,"phase":phase}

static func jet_hitbox(spec: Dictionary) -> Rect2:
	return Rect2(float(spec.x)-float(spec.width)*0.5,float(spec.floor)-float(spec.height),float(spec.width),float(spec.height))

static func sign_box(spec: Dictionary,age: float) -> Rect2:
	var t := clampf((age-LIVE_AT)/(LIVE_END-LIVE_AT),0.0,1.0)
	# A sprung sign swings out and snaps back; no falling object teleports.
	var slide := sin(t*PI)*float(spec.height)
	return Rect2(roundf(float(spec.x)-float(spec.width)*0.5),roundf(float(spec.floor)-float(spec.height)-SIGN_H+slide),float(spec.width),SIGN_H)

static func jet_enabled(index: int, flags: Array) -> bool:
	return not (index==0 and not flags.is_empty() and flags[0]) and not (index==1 and flags.size()>=3 and flags[2])

static func hit(hero_box: Rect2,feet: Vector2,clock: float,flags: Array) -> Vector2:
	for i in range(Stage.WATER_JETS.size()):
		var spec: Dictionary=Stage.WATER_JETS[i]
		if jet_enabled(i,flags) and absf(feet.y-float(spec.floor))<=115.0 and state(spec,clock).phase=="live" and hero_box.intersects(jet_hitbox(spec)):
			return Vector2(spec.x,spec.floor)
	for spec in Stage.LOOSE_SIGNS:
		var current := state(spec,clock)
		if current.phase=="live" and absf(feet.y-float(spec.floor))<=125.0 and hero_box.intersects(sign_box(spec,current.age)):
			return Vector2(spec.x,spec.floor)
	return Vector2.INF

static func draw(c: CanvasItem,cam: Vector2,clock: float,flags: Array) -> void:
	var view := Rect2(cam-Vector2(30,45),Vector2(700,450))
	for i in range(Stage.WATER_JETS.size()):
		var spec: Dictionary=Stage.WATER_JETS[i]
		var plume := jet_hitbox(spec)
		if not view.intersects(plume.grow(12)):
			continue
		var x := float(spec.x)
		var floor_y := float(spec.floor)
		var current := state(spec,clock)
		var phase: String=current.phase if jet_enabled(i,flags) else "sealed"
		c.draw_rect(Rect2(x-22,floor_y-5,44,6),Color("#232b37"))
		c.draw_rect(Rect2(x-21,floor_y-5,42,1),Color("#9a8d78"))
		for dx in [-17,-10,-3,4,11,18]:
			c.draw_rect(Rect2(x+dx,floor_y-3,3,3),Color("#57616a"))
		var lamp := Color("#b37144") if phase=="quiet" or phase=="settle" else (Color("#f5be69") if phase=="warning" else Color("#ed7358"))
		if phase=="sealed":
			lamp=Color("#9cbe92")
		c.draw_rect(Rect2(x-25,floor_y-9,6,4),lamp)
		if phase=="warning":
			c.draw_line(Vector2(x-22,floor_y+1),Vector2(x+22,floor_y+1),Color("#d79b61"),1.0)
			for j in range(5):
				var h := fposmod(clock*50.0+float(j)*7,22.0)
				c.draw_rect(Rect2(x-11+j*5,floor_y-7-h,2,3),Color("#bde4d1"))
		elif phase=="live":
			var btm:=Vector2(x,floor_y)
			var tip:=Vector2(x+roundf(sin(clock*19.0)*3),plume.position.y+2)
			var w:=plume.size.x*0.5
			c.draw_colored_polygon(PackedVector2Array([
				btm+Vector2(-w+1,0),btm+Vector2(-w+2,-17),tip+Vector2(-w+4,21),
				tip+Vector2(-w+8,4),tip+Vector2(-5,0),tip+Vector2(7,4),
				tip+Vector2(w-3,18),btm+Vector2(w-1,-9),btm+Vector2(w-1,0)
			]),Color(0.32,0.63,0.70,0.79))
			c.draw_colored_polygon(PackedVector2Array([
				btm+Vector2(-6,0),tip+Vector2(-7,12),tip+Vector2(4,6),btm+Vector2(8,0)
			]),Color(0.56,0.84,0.83,0.64))
			for j in range(8):
				var dy := fposmod(clock*172+float(j*11),plume.size.y-6)
				var px := x+roundf(sin(clock*9+float(j))*12.0)
				var py := floor_y-4.0-dy
				c.draw_rect(Rect2(px,py,2+float(j%2),6+float(j%4)),Color("#a9dbc9") if j%2==0 else Color("#6eb6bf"))
			for j in range(7):
				var px := x+float(j-3)*8.0
				var py := floor_y-2-roundf(fposmod(clock*65+j*4.0,13.0))
				c.draw_rect(Rect2(px,py,2,2),Color("#d3e9de"))
	for spec in Stage.LOOSE_SIGNS:
		var base:=Vector2(spec.x,float(spec.floor)-float(spec.height)-SIGN_H-12.0)
		if not view.intersects(Rect2(base-Vector2(28,0),Vector2(56,177))):
			continue
		var current := state(spec,clock)
		var age: float=current.age
		var sign := sign_box(spec,age if current.phase=="live" else LIVE_AT)
		if current.phase=="warning":
			sign.position.x+=roundf(sin(clock*28.0)*2.0)
		# Two bolts and a hinged bracket are anchored in the building's pilaster.
		c.draw_rect(Rect2(base.x-5,base.y-6,10,9),Color("#4b3538"))
		c.draw_rect(Rect2(base.x-3,base.y-4,2,2),Color("#ca9d72"))
		c.draw_rect(Rect2(base.x+2,base.y-4,2,2),Color("#ca9d72"))
		c.draw_line(base,sign.get_center(),Color("#6b5654"),3.0)
		c.draw_line(base+Vector2(0,1),sign.get_center()+Vector2(1,1),Color("#a6876d"),1.0)
		c.draw_rect(sign,Color("#332937"))
		c.draw_rect(sign.grow(-2),Color("#8c4945") if current.phase!="warning" else Color("#b57343"))
		c.draw_rect(Rect2(sign.position+Vector2(2,2),Vector2(sign.size.x-4,1)),Color("#e1af77"))
		c.draw_string(ThemeDB.fallback_font,sign.position+Vector2(1,14),"FECHADO",HORIZONTAL_ALIGNMENT_CENTER,sign.size.x-2,8,Color("#fff1cf"))
