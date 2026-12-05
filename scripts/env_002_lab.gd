extends "res://scripts/main.gd"
const BootTexture = preload("res://scripts/safe_texture.gd")
# Opt-in scene only. Never changes the official tutorial's route or saves.
const Structures = preload("res://scripts/env_002_structures.gd")
var STRUCTURES_ATLAS: Texture2D = BootTexture.load_or_placeholder("res://assets/stage/ca_env_002/structures_atlas.png",Vector2i(256,128))
var lab_structures = Structures.new()

func _campaign_enabled() -> bool:
	return false

func _ready() -> void:
	super._ready()
	title_has_save = false

func _save_game() -> void:
	save_dirty = false

func _load_game() -> void:
	# Sandbox does not consume or write official progress.
	return

func _restart_stage() -> void:
	lab_structures.reset()
	super._restart_stage()

func _has_support(x: float, y: float) -> bool:
	if super._has_support(x, y):
		return true
	for surface in lab_structures.surfaces():
		if _on_surface(x, y, surface):
			return true
	return false

func _find_landing_surface(from_y: float, to_y: float, x: float) -> float:
	var landing: float = super._find_landing_surface(from_y, to_y, x)
	for surface in lab_structures.surfaces():
		if _crosses_top(from_y, to_y, x, surface):
			landing = minf(landing, surface.position.y)
	return landing

func _advance_moving_platforms(delta: float) -> void:
	super._advance_moving_platforms(delta)
	var riding: bool = grounded and _on_surface(hero_pos.x, hero_pos.y, lab_structures.elevator())
	var cracking: bool = grounded and _on_surface(hero_pos.x, hero_pos.y, Structures.BREAKABLE)
	var shift: float = lab_structures.tick(delta, cracking)
	if riding:
		hero_pos.y += shift

func _draw_structure(dest: Rect2, region: Rect2) -> void:
	draw_texture_rect_region(STRUCTURES_ATLAS, dest, region)

func _draw_studio_floor_trim() -> void:
	super._draw_studio_floor_trim()
	# The art uses a single atlas, nearest filtering and explicit source rectangles.
	_draw_structure(Rect2(205, 246, 46, 54), Rect2(128, 0, 46, 54))
	_draw_structure(Rect2(520, 280, 110, 38), Rect2(0, 0, 128, 38))
	draw_line(Vector2(520, 300), Vector2(630, 300), Color("#d6b48b"), 1.0)
	var deck := Structures.BREAKABLE
	if not lab_structures.broken:
		var source_y: float = 30.0 if lab_structures.break_clock >= 0.0 else 0.0
		_draw_structure(Rect2(deck.position, Vector2(48, 30)), Rect2(176, source_y, 48, 30))
	elif lab_structures.debris_clock > 0.0:
		var fall: float = (1.0 - lab_structures.debris_clock / Structures.DEBRIS_DURATION) * 28.0
		_draw_structure(Rect2(deck.position + Vector2(0, fall), Vector2(48, 42)), Rect2(0, 40, 48, 42))
	# Independent hoist frame, ropes and moving cage. Floor of the cage is the support.
	var lift: Rect2 = lab_structures.elevator()
	_draw_structure(Rect2(668, 186, 64, 114), Rect2(48, 40, 64, 62))
	for x in [lift.position.x + 8.0, lift.end.x - 8.0]:
		draw_line(Vector2(x, 204.0), Vector2(x, lift.position.y - 23.0), Color("#c59a69"), 2.0)
	_draw_structure(Rect2(lift.position.x, lift.position.y - 23.0, 44, 28), Rect2(112, 56, 44, 28))
	draw_line(lift.position, Vector2(lift.end.x, lift.position.y), Color("#edc18b"), 1.0)
