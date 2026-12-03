extends SceneTree
const Stage = preload("res://scripts/stage_f02.gd")
const Hazard = preload("res://scripts/f02_hazards.gd")
func _initialize() -> void:
	var ok := true
	var floor := Stage.ground()
	var middle: Array[Rect2]=[]
	for surface in floor:
		if surface.position.y==300.0:
			middle.append(surface)
	for i in range(middle.size()-1):
		var gap: float = middle[i+1].position.x-middle[i].end.x
		ok=ok and gap>=300.0 and gap<=460.0
	for checkpoint in Stage.checkpoints():
		var supported := false
		for surface in floor:
			if checkpoint.y==surface.position.y and checkpoint.x>=surface.position.x+18.0 and checkpoint.x<=surface.end.x-18.0:
				supported=true
		ok=ok and supported
	var surfaces: Array[Rect2] = Stage.ground()
	surfaces.append_array(Stage.platforms())
	for patrol in Stage.enemy_patrols():
		var supported := false
		for surface in surfaces:
			if patrol.z==surface.position.y and patrol.x>=surface.position.x+10.0 and patrol.y<=surface.end.x-10.0:
				supported=true
		ok=ok and supported
	for spec in Stage.falling_props():
		var start: float = -spec.w
		ok=ok and not Hazard.active(spec,start+0.4)
		ok=ok and Hazard.active(spec,start+1.1)
		ok=ok and not Hazard.active(spec,start+2.0)
		ok=ok and is_equal_approx(Hazard.position(spec,start+1.6).y,spec.y-Hazard.HALF)
		var center: Vector2 = Hazard.position(spec,start+1.3)
		ok=ok and Hazard.hits(spec,start+1.3,Rect2(center-Vector2(5,5),Vector2(10,10)))
		ok=ok and not Hazard.hits(spec,start+1.3,Rect2(center+Vector2(100,0),Vector2(10,10)))
	print("CA-F02-ACTION-001: ","OK" if ok else "FALHA")
	quit(0 if ok else 1)
