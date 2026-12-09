extends RefCounted
# CA-F02-COLLISION-FINAL-001. Directional sweeps, no iterative solver.
# One-way support surfaces deliberately do not enter the solid list.
static func side_stop(from_x: float,to_x: float,feet: float,height: float,half: float,solid: Rect2,top_slop: float=0.0) -> float:
	if solid.size.x<=0.0 or solid.size.y<=0.0 or feet<=solid.position.y+top_slop or feet-height>=solid.end.y:
		return to_x
	if to_x>from_x and from_x<solid.get_center().x and to_x+half>solid.position.x:
		return maxf(from_x,minf(to_x,solid.position.x-half))
	if to_x<from_x and from_x>solid.get_center().x and to_x-half<solid.end.x:
		return minf(from_x,maxf(to_x,solid.end.x+half))
	return to_x

static func ceiling_stop(from_y: float,to_y: float,x: float,height: float,half: float,solid: Rect2) -> float:
	if to_y>=from_y or solid.size.x<=0.0 or solid.size.y<=0.0 or x+half<=solid.position.x or x-half>=solid.end.x:
		return to_y
	if from_y-height>=solid.end.y-0.01 and to_y-height<solid.end.y:
		return minf(from_y,maxf(to_y,solid.end.y+height))
	return to_y

static func swept_box(block: Rect2,dx: float) -> Rect2:
	return block.merge(Rect2(block.position+Vector2(dx,0.0),block.size))

# A bounded sweep of a body rectangle for short carried/swing steps.
# Reject new contact, but permit retreat from a pre-existing overlap.
static func body_path_clear(from: Vector2,to: Vector2,height: float,half: float,solids: Array[Rect2]) -> bool:
	var a := Rect2(from-Vector2(half,height),Vector2(half*2.0,height-1.0))
	var b := Rect2(to-Vector2(half,height),a.size)
	var sweep := a.merge(b)
	for solid in solids:
		if solid.size.x<=0.0 or solid.size.y<=0.0 or not sweep.intersects(solid):
			continue
		if a.intersects(solid):
			if b.intersects(solid):
				var old_area := a.intersection(solid).get_area()
				var new_area := b.intersection(solid).get_area()
				if new_area>=old_area-0.001:
					return false
		else:
			return false
	return true
