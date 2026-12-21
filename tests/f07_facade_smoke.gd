extends SceneTree

const Art = preload("res://scripts/f07_blockout_art.gd")
const Stage = preload("res://scripts/stage_f07.gd")
var failures: Array[String] = []

func _initialize() -> void:
	call_deferred("_run")

func check(ok: bool,message: String) -> void:
	if not ok:
		failures.append(message)
		print("F07 FACADE: ",message)

func backed(p: Vector2) -> bool:
	for bay in Art.FACADE_BAYS:
		for face in Art.facade_faces(bay.wall):
			if face.has_point(p):
				return true
	return false

func _run() -> void:
	var openings := Art.facade_openings()
	check(openings.size()==3 and Stage.RESCUE_ARCH==Stage.rescue_gate(),"one aperture per passage")
	for aperture in openings:
		check(aperture.end.y==Stage.FLOOR_Y,"opening ends on actual floor")
		check(not backed(aperture.get_center()),"wall does not paint across doorway")
		check(backed(Vector2(aperture.get_center().x,aperture.position.y-4)),"lintel is attached to wall")
		check(backed(Vector2(aperture.position.x-3,aperture.get_center().y)),"left jamb is backed by masonry")
		check(backed(Vector2(aperture.end.x+3,aperture.get_center().y)),"right jamb is backed by masonry")
	var window := Stage.LOOKOUT_WINDOW
	check(not backed(window.get_center()),"lookout is a real cut in the fixed facade")
	check(backed(Vector2(window.position.x-3,window.get_center().y)) and backed(Vector2(window.end.x+3,window.get_center().y)),"lookout attached on both sides")
	for item in Art.DECOR:
		check(item[0]!="janela" and item[0]!="porta","no loose scene doors/windows")
	set_meta("ca_start_test_stage",7)
	var scene = (load("res://scenes/main.tscn") as PackedScene).instantiate()
	root.add_child(scene)
	scene.set_process(false)
	scene.set_physics_process(false)
	scene.sound_enabled=false
	check(scene.f07_art.ready,"full art loaded in real stage")
	for x in [325,2008,2473,2525,3050]:
		scene.hero_pos=Vector2(x,300 if x<2800 else 100)
		scene._update_camera(0.0)
		scene.queue_redraw()
		await process_frame
	print("CA-F07-FACHADAS: ","OK" if failures.is_empty() else "FALHA")
	scene.queue_free()
	await process_frame
	quit(0 if failures.is_empty() else 1)
