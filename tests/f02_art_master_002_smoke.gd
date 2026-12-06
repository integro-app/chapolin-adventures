extends SceneTree
const Art=preload("res://scripts/f02_art_master_002.gd")
const Stage=preload("res://scripts/stage_f02.gd")
const Details=preload("res://scripts/f02_details.gd")
const Items=preload("res://scripts/f02_items.gd")
var failed:=false
func check(ok: bool,label: String) -> void:
	if not ok:
		failed=true
		push_error("ARTMASTER002: "+label)
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	check(Art.grade(200)!=Art.grade(1200) and Art.grade(2000)!=Art.grade(4500),"distinct act palettes")
	for x in Art.BOUNDARIES:
		var left: Color=Art.grade(float(x)-1.0)
		var right: Color=Art.grade(float(x)+1.0)
		check(absf(left.r-right.r)+absf(left.g-right.g)+absf(left.b-right.b)<0.03,"continuous palette transition")
	check(not Art.visible(Rect2(5000,0,100,100),Vector2.ZERO),"light culling")
	check(Art.LIGHTS.size()==11,"bounded fixture count")
	set_meta("ca_start_test_stage",2)
	var game=load("res://scenes/main.tscn").instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game._finish_story()
	var barrel: Rect2=Items.bounds(4)
	var feet:=Vector2(barrel.get_center().x,barrel.position.y)
	check(Details.shadow_surface(feet,[game.ground_segments,game.raised_platforms,game._f02_solid_barrels()])==barrel,"barrel is shadow support")
	game._break_f02_barrels(barrel)
	check(Details.shadow_surface(feet,[game.ground_segments,game.raised_platforms,game._f02_solid_barrels()])!=barrel,"broken barrel no shadow support")
	for pos in [Vector2(325,300),Vector2(1035,250),Vector2(1900,-56),Vector2(2310,232),Vector2(3075,600),Vector2(4380,235),Vector2(5050,40)]:
		game.hero_pos=pos
		game.queue_redraw()
		await process_frame
		await process_frame
	game.lever_states.fill(true)
	game.hero_pos=Vector2(1900,-56)
	game.queue_redraw()
	await process_frame
	game.queue_free()
	await process_frame
	print("CA-F02-ART-MASTER-002: ","FALHA" if failed else "OK")
	quit(1 if failed else 0)
