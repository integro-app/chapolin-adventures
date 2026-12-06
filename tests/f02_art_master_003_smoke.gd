extends SceneTree
const Structure=preload("res://scripts/f02_structure_art.gd")
const Stage=preload("res://scripts/stage_f02.gd")
var failed:=false
func check(ok: bool,label: String) -> void:
	if not ok:
		failed=true
		push_error("ARTMASTER003: "+label)
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	var d:=Rect2(100,200,100,18)
	var below:=Rect2(0,300,400,60)
	var above:=Rect2(0,100,400,18)
	var members: Array[Rect2]=[d,below,above]
	var post: Dictionary=Structure.anchor(d,112,members)
	check(post["kind"]=="post" and post["rect"].position.y==218 and post["rect"].end.y==300,"post joins deck to actual floor")
	members=[d,above]
	var hanger: Dictionary=Structure.anchor(d,112,members)
	check(hanger["kind"]=="hanger" and hanger["rect"].position.y==118 and hanger["rect"].end.y==200,"hanger joins upper deck")
	members=[d]
	var rig: Dictionary=Structure.anchor(d,112,members)
	check(rig["kind"]=="rig" and rig["rect"].end.y==200,"overhead rig reaches deck")
	var planned: Array[Dictionary]=Structure.build(Stage.platforms(),Stage.ground())
	check(planned.size()>=60 and planned.size()<=90,"bounded structural plan")
	for member in planned:
		var r: Rect2=member["rect"]
		check(r.size.x<=8 and r.size.y>0,"vertical decorative member")
	set_meta("ca_start_test_stage",2)
	var game=load("res://scenes/main.tscn").instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game._finish_story()
	for pos in [Vector2(325,300),Vector2(970,300),Vector2(1930,62),Vector2(3075,600),Vector2(3380,300),Vector2(5050,40)]:
		game.hero_pos=pos
		game.queue_redraw()
		await process_frame
		await process_frame
	check(Stage.platforms().size()==30 and Stage.ladders().size()==17 and Stage.moving_platforms().size()==6,"geometry untouched")
	game.queue_free()
	await process_frame
	print("CA-F02-ART-MASTER-003: ","FALHA" if failed else "OK")
	quit(1 if failed else 0)
