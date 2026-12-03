extends SceneTree
const Idle = preload("res://scripts/hero_rebuild_001.gd")
var failed := false
func check(ok: bool,msg: String) -> void:
	if not ok:
		failed=true
		push_error("IDLE001: "+msg)
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	var sum: float=0.0
	for i in range(Idle.COUNT):
		check(Idle.gif_frame(sum+0.001)==i,"GIF pose "+str(i))
		sum+=float(Idle.HOLDS[i])
	check(is_equal_approx(sum,Idle.GIF_SECONDS),"original 2590 ms")
	for i in range(516):
		check(Idle.gameplay_frame(float(i)/100.0)<5,"breathing only")
	check(Idle.gameplay_frame(Idle.BREATH_WAIT+0.87)==5,"start look")
	check(Idle.gameplay_frame(Idle.CYCLE_SECONDS+0.001)==0,"return to breathing")
	var pack=Idle.new()
	pack.load_all()
	if FileAccess.file_exists(Idle.PATH):
		check(pack.ready,"external pack present")
	else:
		check(not pack.ready,"safe original fallback")
	set_meta("ca_start_test_stage",2)
	var game=load("res://scenes/main.tscn").instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game._finish_story()
	if not game.hero_idle.ready:
		var img:=Image.create(Idle.CELL*Idle.COUNT,Idle.CELL,false,Image.FORMAT_RGBA8)
		img.fill(Color(0.8,0.2,0.2,0.5))
		game.hero_idle.texture=ImageTexture.create_from_image(img)
		game.hero_idle.ready=true
	game.grounded=true
	game.hurt_grace=0.0
	game.current_animation="idle"
	for side in [-1,1]:
		game.facing=side
		for age in [0.0,6.5,7.5]:
			game.animation_time=age
			game.queue_redraw()
			await process_frame
	game.current_animation="walk"
	game.queue_redraw()
	await process_frame
	game.queue_free()
	await process_frame
	print("CA-HERO-REBUILD-001: ","FALHA" if failed else "OK")
	quit(1 if failed else 0)
