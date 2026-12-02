extends SceneTree
const Stage = preload("res://scripts/stage_test.gd")
const Impulse = preload("res://scripts/platform_impulse.gd")
func _initialize() -> void:
	var pads := Stage.impulse_pads()
	var ok := pads.size() == 3 and Stage.platforms().size() == 8
	for i in range(pads.size()):
		var rect: Rect2 = pads[i]["rect"]
		var x: float = rect.get_center().x
		ok = ok and Impulse.landing_index(pads,x,rect.position.y-10,rect.position.y+10,rect.position.y) == i
		ok = ok and Impulse.landing_index(pads,x,rect.position.y+10,rect.position.y-10,rect.position.y) == -1
		ok = ok and Impulse.launch_speed(pads[i]) < -350.0
		var safe := false
		for floor in Stage.ground():
			if rect.position.x >= floor.position.x and rect.end.x <= floor.end.x:
				safe = true
		ok = ok and safe
	for ladder in Stage.ladders():
		var attached := false
		for platform in Stage.platforms():
			if absf(ladder.position.y-platform.position.y)<0.01 and ladder.position.x>=platform.position.x and ladder.end.x<=platform.end.x:
				attached = true
		ok = ok and attached
	print("CA-F01-LAYOUT-004: ", "OK" if ok else "FALHA")
	quit(0 if ok else 1)
