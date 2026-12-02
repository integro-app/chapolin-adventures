extends SceneTree

const Hazards = preload("res://scripts/premium_hazards.gd")
const Stage = preload("res://scripts/stage_test.gd")

func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	var canvas := Node2D.new()
	root.add_child(canvas)
	canvas.draw.connect(func() -> void:
		Hazards.draw_gate(canvas, Stage.puzzle_gates()[0], false)
		Hazards.draw_gate(canvas, Stage.puzzle_gates()[0], true)
		Hazards.draw_ladder(canvas, Rect2(10, 20, 40, 150), 12.0)
		Hazards.draw_panel(canvas, Rect2(80, 20, 40, 100))
		Hazards.draw_pit(canvas, 120.0, 320.0)
		canvas.set_meta("draw_completed", true)
	)
	canvas.queue_redraw()
	for i in range(60):
		await process_frame
		if canvas.has_meta("draw_completed"):
			print("PASS: closed/open gate and all repeated hazards returned from draw")
			quit(0)
			return
	push_error("FREEZE: hazard draw did not complete")
	quit(1)
