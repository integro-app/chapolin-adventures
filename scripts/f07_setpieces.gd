extends RefCounted
# A mesma fase/caixa guia arte e contato. Tudo usa tempo de gameplay.
const Stage = preload("res://scripts/stage_f07.gd")
const VASES := [
	{"x":837.0,"floor":300.0,"source":226.0,"period":5.2,"offset":0.1},
	{"x":2216.0,"floor":300.0,"source":226.0,"period":5.95,"offset":1.68},
	{"x":3850.0,"floor":100.0,"source":-24.0,"period":5.4,"offset":2.0}
]
const TILES := Stage.ROOF_TILES
const VASE_WARN := 1.38
const VASE_FALL := 2.24
const TILE_BREAK := 0.55
const TILE_RESET := 2.8

static func vase_state(spec: Dictionary,clock: float) -> Dictionary:
	var age := fposmod(clock+float(spec.offset),float(spec.period))
	var start := Vector2(float(spec.x),float(spec.source))
	var y_floor: float=spec.floor
	var fall_time := sqrt(2.0*maxf(1.0,y_floor-start.y-14.0)/610.0)
	var mode := "idle"
	var sprite := Rect2(start-Vector2(12,13),Vector2(24,27))
	var contact := Rect2()
	if age>=VASE_WARN and age<VASE_FALL:
		mode="warning"
		sprite.position.x+=roundf(sin(age*37.0)*2.0)
	elif age>=VASE_FALL and age<VASE_FALL+fall_time:
		mode="falling"
		var elapsed := age-VASE_FALL
		sprite.position.y+=roundf(305.0*elapsed*elapsed)
		contact=sprite.grow(-3)
	elif age>=VASE_FALL+fall_time:
		mode="broken"
	return {"phase":mode,"rect":contact,"sprite":sprite,"age":age}

static func hit(body: Rect2,feet: Vector2,clock: float) -> Vector2:
	if not body.has_area():
		return Vector2.INF
	for spec in VASES:
		if absf(feet.x-float(spec.x))>30.0 or feet.y>float(spec.floor)+5.0:
			continue
		var info := vase_state(spec,clock)
		var rect: Rect2=info.rect
		if info.phase=="falling" and rect.has_area() and body.intersects(rect):
			return rect.get_center()
	return Vector2.INF

static func live(age: float) -> bool:
	return age<TILE_BREAK

static func draw(c: CanvasItem,art,camera: Vector2,clock: float,tiles: Array[float]) -> void:
	var view := Rect2(camera-Vector2(32,25),Vector2(704,410))
	for spec in VASES:
		var origin := Vector2(float(spec.x),float(spec.source))
		var floor_point := Vector2(origin.x,float(spec.floor))
		if not view.intersects(Rect2(origin-Vector2(23,24),Vector2(46,floor_point.y-origin.y+30))):
			continue
		var state := vase_state(spec,clock)
		# An actual shelf remains behind the vase when it falls.
		c.draw_rect(Rect2(origin+Vector2(-23,14),Vector2(46,5)),Color("#5e3b45"))
		c.draw_rect(Rect2(origin+Vector2(-23,14),Vector2(46,1)),Color("#c28b61"))
		if state.phase!="broken":
			if not art.piece(c,"vaso",state.sprite):
				c.draw_rect(state.sprite,Color("#ba774d"))
		elif float(state.age)<3.12:
			for dx in [-12.0,-5.0,3.0,9.0]:
				c.draw_rect(Rect2(floor_point+Vector2(float(dx),-3),Vector2(4,3)),Color("#a7664e"))
		if state.phase=="warning":
			var glint := Color("#ffd08b") if fposmod(float(state.age)*7.0,1.0)<0.60 else Color("#c78154")
			c.draw_rect(Rect2(origin-Vector2(2,30),Vector2(4,8)),glint)
			c.draw_rect(Rect2(origin-Vector2(2,20),Vector2(4,3)),glint)
			for dx in [-12.0,7.0]:
				c.draw_line(floor_point+Vector2(float(dx),-7),floor_point+Vector2(float(dx)+5,-2),glint)
	for i in range(mini(tiles.size(),TILES.size())):
		var top: Rect2=TILES[i]
		if not view.intersects(top.grow(56)):
			continue
		var age := tiles[i]
		var settled := live(age)
		if not settled and age>TILE_BREAK+0.38:
			continue
		var shifted := top
		if age>=0.0 and settled:
			shifted.position.x+=roundf(sin(age*42.0)*2.0)
		if not settled:
			shifted.position.y+=roundf(pow(age-TILE_BREAK,2.0)*299.0)
		# Fragile sections use the same fitted roof tiles as the solid roof.
		art.surface(c,shifted,false,camera)
		for seam in [13.0,35.0]:
			var tip := shifted.position+Vector2(seam,3)
			c.draw_line(tip,tip+Vector2(6,3),Color("#684051"))
			c.draw_line(tip+Vector2(6,3),tip+Vector2(4,8),Color("#684051"))
		if settled:
			c.draw_rect(Rect2(top.position,Vector2(top.size.x,1)),Color("#fad58d") if age>=0.0 else Color("#c69270"))
