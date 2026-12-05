extends SceneTree
const Stage=preload("res://scripts/stage_f02.gd")
const Items=preload("res://scripts/f02_items.gd")
var failed:=false
func check(ok: bool,label: String) -> void:
	if not ok:
		failed=true
		push_error("LEVEL003: "+label)
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	var surfaces: Array[Rect2]=Stage.ground()
	surfaces.append_array(Stage.platforms())
	for patrol in Stage.enemy_patrols()+Stage.moving_obstacles():
		var supported:=false
		for surface in surfaces:
			if absf(surface.position.y-patrol.z)<0.1 and patrol.x>=surface.position.x and patrol.y<=surface.end.x:
				supported=true
		check(supported,"patrol supported "+str(patrol))
	for spec in Stage.falling_props():
		check(spec.z>=6.0,"readable trap recovery interval")
	var safe_points: Array[Vector2]=[Stage.checkpoint(),Vector2(2460,300),Vector2(3075,600),Stage.rescue_npc(),Vector2(5300,300),Vector2(1290,110),Vector2(5000,40)]
	for point in safe_points:
		for roll in Stage.moving_obstacles():
			if absf(point.y-roll.z)<4.0:
				check(point.x<roll.x-34.0 or point.x>roll.y+34.0,"rolling hazard clear of objective "+str(point))
		for prop in Stage.falling_props():
			if absf(point.y-prop.y)<4.0:
				check(absf(point.x-prop.x)>=45.0,"fall clear of objective "+str(point))
		for patrol in Stage.enemy_patrols():
			if absf(point.y-patrol.z)<4.0:
				check(point.x<patrol.x-34.0 or point.x>patrol.y+34.0,"patrol clear of objective "+str(point))
	check(Stage.golden_hearts().size()==143 and Stage.medals().size()==11 and Items.BARRELS.size()==7,"reward counts")
	print("CA-F02-LEVEL-FINAL-003: ","FALHA" if failed else "OK")
	quit(1 if failed else 0)
