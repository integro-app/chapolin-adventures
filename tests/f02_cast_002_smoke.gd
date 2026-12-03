extends SceneTree
const Cast = preload("res://scripts/f02_cast_002.gd")
var failed := false
func check(value: bool,label: String) -> void:
	if not value:
		failed=true
		push_error("CAST002: "+label)
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	check(Cast.keys().size()==35,"active atlas count")
	var count: int=0
	for key in Cast.keys():
		count+=Cast.frame_count(key)
	check(count==195,"active frame count")
	check(Cast.actor_for(2,"capanga_leve")=="hatch" and Cast.actor_for(3,"capanga")=="technician" and Cast.actor_for(0,"capanga_leve")=="assistant","enemy mapping")
	check(Cast.frame_for("attack",6,0,0,0.5,0,0.45,0,0.55)==3,"impact pose")
	check(Cast.checkpoint_pose(0.29).x==0 and Cast.checkpoint_pose(0.30).x==1 and Cast.checkpoint_pose(1.0).x==2,"kiss sync")
	var art=Cast.new()
	art.load_all()
	if Cast.pack_present():
		check(art.ready,"real external atlas decode")
	else:
		check(not art.ready,"fallback without ZIP")
		print("CAST002: external PNGs absent; synthetic draw test")
	set_meta("ca_start_test_stage",2)
	var game=load("res://scenes/main.tscn").instantiate()
	root.add_child(game)
	game.set_physics_process(false)
	game.set_process(false)
	game._finish_story()
	for key in Cast.keys():
		if not game.f02_cast.textures.has(key):
			var img:=Image.create(Cast.CELL*Cast.frame_count(key),Cast.CELL,false,Image.FORMAT_RGBA8)
			img.fill(Color(0.5,0.4,0.3,0.5))
			game.f02_cast.textures[key]=ImageTexture.create_from_image(img)
	game.f02_cast.ready=true
	check(game.enemy_positions.size()==12,"original enemy count")
	for pos in [Vector2(870,300),Vector2(2510,300),Vector2(2920,600),Vector2(4420,300)]:
		game.hero_pos=pos
		game.queue_redraw()
		await process_frame
		await process_frame
	game.queue_free()
	await process_frame
	print("CA-F02-CAST-002: ","FALHA" if failed else "OK")
	quit(1 if failed else 0)
