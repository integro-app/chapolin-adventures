extends SceneTree
const Living = preload("res://scripts/f01_living.gd")
func _initialize() -> void:
	var ok := true
	for i in range(120):
		var t: float = float(i) * 0.25
		ok = ok and absf(Living.sway(t,1.3,3.0,1.8)) <= 3.0
		var open: float = Living.shutter_open(t,0.2,false)
		ok = ok and open >= 0.0 and open <= 1.0
		ok = ok and Living.shutter_open(t,0.2,true) >= 0.75
		ok = ok and Living.lamp_pulse(t,2.0) >= 0.63 and Living.lamp_pulse(t,2.0) <= 0.75
	ok = ok and Living.worker_look(100.0,120.0,0.0,0) == -1.0
	ok = ok and Living.worker_look(140.0,120.0,0.0,0) == 1.0
	print("CA-F01-LIVING-001: ", "OK" if ok else "FALHA")
	quit(0 if ok else 1)
