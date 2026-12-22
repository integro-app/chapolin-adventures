extends SceneTree
const Selector = preload("res://scripts/stage_selector.gd")
func _initialize() -> void:
	var selector = Selector.new()
	var expected := 1
	var ok := Selector.WORLDS.size()==15
	for i in range(Selector.WORLDS.size()):
		var w: Dictionary = Selector.WORLDS[i]
		ok = ok and int(w["first"])==expected
		expected = int(w["last"])+1
		selector.choose_world(i)
		ok = ok and selector.stage_count()>0 and selector.stage_count()<=8
	ok = ok and expected==101 and Selector.kind(1)=="play" and Selector.kind(2)=="play" and Selector.kind(3)=="play" and Selector.kind(4)=="play" and Selector.kind(5)=="play" and Selector.kind(6)=="play" and Selector.kind(7)=="play" and Selector.kind(8)=="play" and Selector.kind(9)=="play" and Selector.kind(10)=="planned"
	selector.choose_world(0)
	ok = ok and selector.activate()==1
	selector.navigate(1,0)
	ok = ok and selector.activate()==2
	selector.navigate(-1,1)
	ok = ok and selector.activate()==3
	selector.navigate(1,0)
	ok = ok and selector.activate()==4
	selector.navigate(-1,1)
	ok = ok and selector.activate()==5
	selector.navigate(1,0)
	ok = ok and selector.activate()==6
	selector.navigate(-1,1)
	ok = ok and selector.activate()==7
	selector.navigate(1,0)
	ok = ok and selector.activate()==8
	print("CA-STAGE-SELECTOR-001: ", "OK" if ok else "FALHA")
	quit(0 if ok else 1)

