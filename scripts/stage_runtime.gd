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
	return Second.sections() if number==2 else First.sections()

func ground() -> Array[Rect2]:
	return Second.ground() if number==2 else First.ground()

func platforms() -> Array[Rect2]:
	return Second.platforms() if number==2 else First.platforms()

func platform_kind(surface: Rect2) -> String:
	return Second.platform_kind(surface) if number==2 else First.platform_kind(surface)

func impulse_pads() -> Array[Dictionary]:
	return Second.impulse_pads() if number==2 else First.impulse_pads()

func bonus_routes() -> Array[Dictionary]:
	return Second.bonus_routes() if number==2 else First.bonus_routes()

func comic_cues() -> Array[Dictionary]:
	return Second.comic_cues() if number==2 else First.comic_cues()

func crates() -> Array[Rect2]:
	return Second.crates() if number==2 else First.crates()

func low_beams() -> Array[Rect2]:
	return Second.low_beams() if number==2 else First.low_beams()

func ladders() -> Array[Rect2]:
	return Second.ladders() if number==2 else First.ladders()

func ropes() -> Array[Vector3]:
	return Second.ropes() if number==2 else First.ropes()

func pressure_plates() -> Array[Rect2]:
	return Second.pressure_plates() if number==2 else First.pressure_plates()

func puzzle_gates() -> Array[Rect2]:
	return Second.puzzle_gates() if number==2 else First.puzzle_gates()

func medals() -> Array[Vector2]:
	return Second.medals() if number==2 else First.medals()

func golden_hearts() -> Array[Vector2]:
	return Second.golden_hearts() if number==2 else First.golden_hearts()

func checkpoint() -> Vector2:
	return Second.checkpoint() if number==2 else First.checkpoint()

func exit_door() -> Rect2:
	return Second.exit_door() if number==2 else First.exit_door()

func enemy_patrols() -> Array[Vector3]:
	return Second.enemy_patrols() if number==2 else First.enemy_patrols()

func enemy_types() -> Array[String]:
	return Second.enemy_types() if number==2 else First.enemy_types()

func moving_obstacles() -> Array[Vector3]:
	return Second.moving_obstacles() if number==2 else First.moving_obstacles()

func combat_pickups() -> Array[Vector3]:
	return Second.combat_pickups() if number==2 else First.combat_pickups()

func nano_pickups() -> Array[Vector2]:
	return Second.nano_pickups() if number==2 else First.nano_pickups()

func nano_tunnels() -> Array[Rect2]:
	return Second.nano_tunnels() if number==2 else First.nano_tunnels()

func ledge_grab_points() -> Array[Vector3]:
	return Second.ledge_grab_points() if number==2 else First.ledge_grab_points()

func moving_platforms() -> Array[Dictionary]:
	return Second.moving_platforms() if number==2 else First.moving_platforms()

func levers() -> Array[Vector3]:
	return Second.levers() if number==2 else First.levers()

func lever_gate() -> Rect2:
	return Second.lever_gate() if number==2 else First.lever_gate()

func fragile_walls() -> Array[Rect2]:
	return Second.fragile_walls() if number==2 else First.fragile_walls()

func secret_rewards() -> Array[Vector2]:
	return Second.secret_rewards() if number==2 else First.secret_rewards()

func story_dialogue(scene_id: String) -> Array[Dictionary]:
	return Second.story_dialogue(scene_id) if number==2 else First.story_dialogue(scene_id)

func rescue_npc() -> Vector2:
	return Second.rescue_npc() if number==2 else First.rescue_npc()

func checkpoints() -> Array[Vector2]:
	return Second.checkpoints() if number==2 else First.checkpoints()

func checkpoint_index_from_save(data: Dictionary) -> int:
	return Second.checkpoint_index_from_save(data) if number==2 else First.checkpoint_index_from_save(data)

func lessons() -> Array[Dictionary]:
	return Second.lessons() if number==2 else First.lessons()

func lesson_at(x: float) -> Dictionary:
	return Second.lesson_at(x) if number==2 else First.lesson_at(x)
