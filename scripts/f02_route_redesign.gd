extends RefCounted
# New F02-only set dressing. Immutable source PNGs are shared with the theatre.
# Hit surfaces are measured against native rows of the real prop art, not an
# approximation of its entire bounding box. Fixed cases are not loot barrels.
const Safe = preload("res://scripts/safe_texture.gd")
const ART := "res://assets/art/f03/"
const BENCH := Rect2(274,199,72,46)
const CASES_WING := Rect2(495,76,108,84)
const CASES_REELS := Rect2(4615,154,108,84)
const CATWALKS := [Rect2(609,68,106,18),Rect2(4743,198,82,18)]
const LOW_FLY_SYSTEM := Rect2(748,-127,46,24)
const CASE_CONTACTS := [Rect2(0,41,13,43),Rect2(17,17,27,67),Rect2(45,1,45,83),Rect2(91,35,16,49)]
const SEAT_CONTACT := Rect2(21,14,44,32)
static var pack: Dictionary = {}

static func _resolve(key: String) -> Texture2D:
	if not pack.has(key):
		pack[key]=Safe.load_texture(ART+key+".png")
	return pack[key] as Texture2D

static func fixed_props() -> Array[Rect2]:
	var result: Array[Rect2]=[Rect2(BENCH.position+SEAT_CONTACT.position,SEAT_CONTACT.size)]
	for fixture in [CASES_WING,CASES_REELS]:
		for cut in CASE_CONTACTS:
			result.append(Rect2(fixture.position+cut.position,cut.size))
	return result

static func surfaces() -> Array[Rect2]:
	var result := fixed_props()
	result.append_array(CATWALKS)
	return result

static func _section_for(surface: Rect2) -> String:
	if surface==Rect2(BENCH.position+SEAT_CONTACT.position,SEAT_CONTACT.size):
		return "bench"
	for fixture in [CASES_WING,CASES_REELS]:
		for offset in CASE_CONTACTS:
			if surface==Rect2(fixture.position+offset.position,offset.size):
				return "cases"
	return "deck" if surface in CATWALKS else ""

static func is_prop(surface: Rect2) -> bool:
	var key := _section_for(surface)
	return key=="bench" or key=="cases"

static func _tile(canvas: CanvasItem,r: Rect2,tint: Color) -> void:
	var tex := _resolve("deck")
	if tex==null:
		return
	for x in range(0,ceili(r.size.x),64):
		var width := minf(64.0,r.size.x-float(x))
		var height := minf(18.0,r.size.y)
		canvas.draw_texture_rect_region(tex,Rect2(r.position+Vector2(x,0),Vector2(width,height)),Rect2(0,0,width,height),tint,false,true)

static func draw_surface(canvas: CanvasItem,surface: Rect2) -> bool:
	var key := _section_for(surface)
	if key=="":
		return false
	if key=="bench":
		var texture := _resolve(key)
		if texture!=null:
			canvas.draw_texture(texture,BENCH.position,Color("#c9b8ae"))
			canvas.draw_line(surface.position,Vector2(surface.end.x-1.0,surface.position.y),Color("#c9966d"),1)
		return true
	if key=="cases":
		# Multiple distinct physical silhouette rows; paint artwork once per stack.
		for fixture in [CASES_WING,CASES_REELS]:
			if surface.position.y==fixture.position.y+CASE_CONTACTS[0].position.y and surface.position.x==fixture.position.x:
				var texture := _resolve(key)
				if texture!=null:
					canvas.draw_texture(texture,fixture.position,Color("#d0b9a5"))
				break
		return true
	_tile(canvas,surface,Color("#d5c0a9"))
	# Pair of clamps and short bolted brackets onto the rig immediately below.
	for x in [surface.position.x+9.0,surface.end.x-11.0]:
		canvas.draw_line(Vector2(x,surface.end.y),Vector2(x,surface.end.y+44.0),Color("#64505a"),3)
		canvas.draw_line(Vector2(x,surface.end.y+33.0),Vector2(x+15.0,surface.end.y),Color("#8d685d"),2)
		canvas.draw_rect(Rect2(x-2.0,surface.end.y+38.0,6,5),Color("#9e8166"))
	return true

static func draw_fly_system(canvas: CanvasItem,beam: Rect2) -> void:
	var fixed_to := beam.position.y-36.0
	_tile(canvas,Rect2(beam.position.x-18.0,fixed_to,beam.size.x+36.0,18),Color("#786577"))
	for x in [beam.position.x+5.0,beam.end.x-6.0]:
		canvas.draw_line(Vector2(x,fixed_to+8.0),Vector2(x,beam.position.y+3.0),Color("#a38476"),2)
	canvas.draw_rect(beam,Color("#473849"))
	_tile(canvas,Rect2(beam.position+Vector2(0,3),Vector2(beam.size.x,18)),Color("#bda58e"))
	canvas.draw_line(Vector2(beam.position.x,beam.end.y-1.0),Vector2(beam.end.x,beam.end.y-1.0),Color("#b88d6d"),1)
	var sign := Rect2(beam.get_center().x-28,beam.position.y-13,56,12)
	canvas.draw_rect(sign,Color("#493640"))
	canvas.draw_string(ThemeDB.fallback_font,sign.position+Vector2(0,9),"PASSE BAIXO",HORIZONTAL_ALIGNMENT_CENTER,sign.size.x,8,Color("#f5d39c"))
