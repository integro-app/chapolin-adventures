extends RefCounted
const First = preload("res://scripts/stage_test.gd")
const Second = preload("res://scripts/stage_f02.gd")
var number: int = 1
var WORLD_WIDTH: float = First.WORLD_WIDTH
var FLOOR_Y: float = First.FLOOR_Y
var RESPAWN: Vector2 = First.RESPAWN
var STORY_EVENT: Vector2 = First.STORY_EVENT
var CHECKPOINT_LAYOUT_VERSION: int = First.CHECKPOINT_LAYOUT_VERSION

func select_stage(value: int) -> void:
	number = 2 if value==2 else 1
	WORLD_WIDTH = Second.WORLD_WIDTH if number==2 else First.WORLD_WIDTH
	FLOOR_Y = Second.FLOOR_Y if number==2 else First.FLOOR_Y
	RESPAWN = Second.RESPAWN if number==2 else First.RESPAWN
	STORY_EVENT = Second.STORY_EVENT if number==2 else First.STORY_EVENT
	CHECKPOINT_LAYOUT_VERSION = Second.CHECKPOINT_LAYOUT_VERSION if number==2 else First.CHECKPOINT_LAYOUT_VERSION

func metadata() -> Dictionary:
	return Second.metadata() if number==2 else First.metadata()

func sections() -> Array[Dictionary]:
	if number==2:
		return Second.sections()
	return First.sections()

func ground() -> Array[Rect2]:
	if number==2:
		return Second.ground()
	return First.ground()

func platforms() -> Array[Rect2]:
	if number==2:
		return Second.platforms()
	return First.platforms()

func platform_kind(surface: Rect2) -> String:
	return Second.platform_kind(surface) if number==2 else First.platform_kind(surface)

func impulse_pads() -> Array[Dictionary]:
	if number==2:
		return Second.impulse_pads()
	return First.impulse_pads()

func bonus_routes() -> Array[Dictionary]:
	if number==2:
		return Second.bonus_routes()
	return First.bonus_routes()

func comic_cues() -> Array[Dictionary]:
	if number==2:
		return Second.comic_cues()
	return First.comic_cues()

func crates() -> Array[Rect2]:
	if number==2:
		return Second.crates()
	return First.crates()

func low_beams() -> Array[Rect2]:
	if number==2:
		return Second.low_beams()
	return First.low_beams()

func ladders() -> Array[Rect2]:
	if number==2:
		return Second.ladders()
	return First.ladders()

func ropes() -> Array[Vector3]:
	if number==2:
		return Second.ropes()
	return First.ropes()

func pressure_plates() -> Array[Rect2]:
	if number==2:
		return Second.pressure_plates()
	return First.pressure_plates()

func puzzle_gates() -> Array[Rect2]:
	if number==2:
		return Second.puzzle_gates()
	return First.puzzle_gates()

func medals() -> Array[Vector2]:
	if number==2:
		return Second.medals()
	return First.medals()

func golden_hearts() -> Array[Vector2]:
	if number==2:
		return Second.golden_hearts()
	return First.golden_hearts()

func checkpoint() -> Vector2:
	return Second.checkpoint() if number==2 else First.checkpoint()

func exit_door() -> Rect2:
	return Second.exit_door() if number==2 else First.exit_door()

func enemy_patrols() -> Array[Vector3]:
	if number==2:
		return Second.enemy_patrols()
	return First.enemy_patrols()

func enemy_types() -> Array[String]:
	if number==2:
		return Second.enemy_types()
	return First.enemy_types()

func moving_obstacles() -> Array[Vector3]:
	if number==2:
		return Second.moving_obstacles()
	return First.moving_obstacles()

func combat_pickups() -> Array[Vector3]:
	if number==2:
		return Second.combat_pickups()
	return First.combat_pickups()

func nano_pickups() -> Array[Vector2]:
	if number==2:
		return Second.nano_pickups()
	return First.nano_pickups()

func nano_tunnels() -> Array[Rect2]:
	if number==2:
		return Second.nano_tunnels()
	return First.nano_tunnels()

func ledge_grab_points() -> Array[Vector3]:
	if number==2:
		return Second.ledge_grab_points()
	return First.ledge_grab_points()

func moving_platforms() -> Array[Dictionary]:
	if number==2:
		return Second.moving_platforms()
	return First.moving_platforms()

func levers() -> Array[Vector3]:
	if number==2:
		return Second.levers()
	return First.levers()

func lever_gate() -> Rect2:
	return Second.lever_gate() if number==2 else First.lever_gate()

func fragile_walls() -> Array[Rect2]:
	if number==2:
		return Second.fragile_walls()
	return First.fragile_walls()

func secret_rewards() -> Array[Vector2]:
	if number==2:
		return Second.secret_rewards()
	return First.secret_rewards()

func story_dialogue(scene_id: String) -> Array[Dictionary]:
	if number==2:
		return Second.story_dialogue(scene_id)
	return First.story_dialogue(scene_id)

func rescue_npc() -> Vector2:
	return Second.rescue_npc() if number==2 else First.rescue_npc()

func checkpoints() -> Array[Vector2]:
	if number==2:
		return Second.checkpoints()
	return First.checkpoints()

func checkpoint_index_from_save(data: Dictionary) -> int:
	return Second.checkpoint_index_from_save(data) if number==2 else First.checkpoint_index_from_save(data)

func lessons() -> Array[Dictionary]:
	if number==2:
		return Second.lessons()
	return First.lessons()

func lesson_at(x: float) -> Dictionary:
	return Second.lesson_at(x) if number==2 else First.lesson_at(x)
