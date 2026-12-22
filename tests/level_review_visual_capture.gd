extends SceneTree
# Prepared visual inspection only. The input-driven route tests establish playability.
const SCENE=preload("res://scenes/main.tscn")
const VIEWS := [
 [2,Vector2(313,213),"02"],[3,Vector2(331,268),"03"],
 [4,Vector2(432,256),"04"],[5,Vector2(3740,-60),"05"],
 [6,Vector2(1250,500),"06"],[7,Vector2(4702,144),"07"],
 [8,Vector2(1856,270),"08"],[9,Vector2(2665,422),"09"]
]
func _initialize() -> void:
 call_deferred("_run")
func _run() -> void:
 var out:=OS.get_environment("CA_REVIEW_CAPTURE_DIR")
 if out.is_empty() or DisplayServer.get_name()=="headless":
  quit(2)
  return
 DirAccess.make_dir_recursive_absolute(out)
 for v in VIEWS:
  set_meta("ca_start_test_stage",int(v[0]))
  var g=SCENE.instantiate()
  root.add_child(g)
  g.set_physics_process(false)
  g.set_process(false)
  g.sound_enabled=false
  if g.story_active: g._finish_story()
  g.hero_pos=v[1]
  g.grounded=true
  g.hurt_grace=0.0
  g._update_camera(0.0)
  g.queue_redraw()
  await process_frame
  await RenderingServer.frame_post_draw
  var img:=root.get_texture().get_image()
  if img.get_size()!=Vector2i(640,360) or img.save_png(out.path_join("f%s.png"%v[2]))!=OK:
   quit(1)
   return
  print("CA REVIEW CAPTURE ",v[2]," ",g.stage_data.number)
  g.queue_free()
  await process_frame
 quit()
