extends SceneTree
const FX = preload("res://scripts/f01_cinematic.gd")
const Feedback = preload("res://scripts/game_feedback.gd")
func _initialize() -> void:
	var f = Feedback.new()
	for i in range(100):
		f.burst(Vector2.ZERO,"spring")
	var ok: bool = f.rings.size() <= f.RING_LIMIT and f.sparks.size() <= f.PARTICLE_LIMIT
	f.tick(1.0)
	ok = ok and f.rings.is_empty() and f.sparks.is_empty()
	ok = ok and is_equal_approx(FX.shadow_strength(0.0),0.8) and is_equal_approx(FX.shadow_strength(150.0),0.0)
	f.burst(Vector2.ZERO,"nano")
	f.reset()
	ok = ok and f.rings.is_empty()
	print("CA-F01-CINEMATIC-001: ", "OK" if ok else "FALHA")
	quit(0 if ok else 1)
