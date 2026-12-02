extends SceneTree
const Catalog = preload("res://scripts/animation_catalog.gd")
func _initialize() -> void:
	var ok := true
	for d in [0.0, 0.08, 0.22, 0.4, 0.57, 1.0]:
		ok = ok and is_equal_approx(Catalog.nano_parallax_zoom(1.0, d), 1.0)
		ok = ok and is_equal_approx(Catalog.nano_parallax_zoom(2.5, d), 1.0 + 1.5 * d)
	ok = ok and is_equal_approx(Catalog.nano_parallax_zoom(2.5, 0.08), 1.12)
	ok = ok and is_equal_approx(Catalog.nano_zoom(0.34, 0.34), 2.5)
	print("CA-NANO-HD-001: ", "OK" if ok else "FALHA")
	quit(0 if ok else 1)
