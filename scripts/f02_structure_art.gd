extends RefCounted
# CA-F02-ART-MASTER-003. All members decorative, behind the walkable plane.
# Anchor at the actual deck underside/top, then connect to another solid
# surface or to an overhead scenic rig. No new collision or textures.
const MAX_POST := 115.0
const MAX_UPPER := 180.0
const Detail = preload("res://scripts/f02_details.gd")

static func anchor(deck: Rect2,x: float,surfaces: Array[Rect2]) -> Dictionary:
	var lower: float=INF
	var upper: float=-INF
	for s in surfaces:
		if s==deck or x<s.position.x+3.0 or x>s.end.x-3.0:
			continue
		if s.position.y>=deck.end.y+4.0:
			lower=minf(lower,s.position.y)
		if s.end.y<=deck.position.y-4.0:
			upper=maxf(upper,s.end.y)
	if lower-deck.end.y<=MAX_POST:
		return {"kind":"post","rect":Rect2(x-4.0,deck.end.y,8.0,lower-deck.end.y)}
	if deck.position.y-upper<=MAX_UPPER:
		return {"kind":"hanger","rect":Rect2(x-2.0,upper,4.0,deck.position.y-upper)}
	# Overhead rig at a consistent architectural level, not a walkable ledge.
	var roof: float=deck.position.y-96.0
	for rig in [380.0,200.0,20.0,-130.0,-290.0]:
		if float(rig)<=deck.position.y-30.0:
			roof=float(rig)
			break
	return {"kind":"rig","rect":Rect2(x-2.0,roof,4.0,deck.position.y-roof)}

static func build(decks: Array[Rect2],grounds: Array[Rect2]) -> Array[Dictionary]:
	var solids: Array[Rect2]=[]
	solids.append_array(decks)
	solids.append_array(grounds)
	var members: Array[Dictionary]=[]
	for deck in decks:
		var count: int=3 if deck.size.x>=250.0 else 2
		for i in range(count):
			var x: float=lerpf(deck.position.x+12.0,deck.end.x-12.0,float(i)/float(count-1))
			members.append(anchor(deck,x,solids))
	return members

static func draw_members(canvas: CanvasItem,members: Array[Dictionary],camera: Vector2,master,art) -> void:
	for member in members:
		var r: Rect2=member["rect"]
		if not Detail.visible(r,camera.x,camera.y):
			continue
		var tint:=Color(0.59,0.53,0.56)
		var drawn: bool=false
		if String(member["kind"])=="post":
			if master.ready:
				master.piece(canvas,"lift_post",r,tint)
				drawn=true
			elif art!=null:
				drawn=art.piece(canvas,"cin_support",r,tint)
		elif master.ready:
			master.tile(canvas,"chain",r,Vector2(4,40),camera.x,camera.y,tint)
			drawn=true
		if not drawn:
			# Low-contrast vertical hardware is never a platform or a ladder.
			canvas.draw_rect(r,Color("#514653"))
			canvas.draw_rect(Rect2(r.position+Vector2(1,0),Vector2(1,r.size.y)),Color("#887365"))
		# Metal plates remain at the real attachment points.
		for y in [r.position.y,r.end.y-3.0]:
			canvas.draw_rect(Rect2(r.get_center().x-5.0,y,10,3),Color("#51434b"))
			canvas.draw_rect(Rect2(r.get_center().x-4.0,y,2,1),Color("#997e65"))
