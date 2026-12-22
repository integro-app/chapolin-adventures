extends RefCounted
const First = preload("res://scripts/stage_test.gd")
const Second = preload("res://scripts/stage_f02.gd")
const Third = preload("res://scripts/stage_f03.gd")
const Fourth = preload("res://scripts/stage_f04.gd")
const Fifth = preload("res://scripts/stage_f05.gd")
const Sixth = preload("res://scripts/stage_f06.gd")
const Seventh = preload("res://scripts/stage_f07.gd")
const Eighth = preload("res://scripts/stage_f08.gd")
const Ninth = preload("res://scripts/stage_f09.gd")
var number: int = 1
var WORLD_WIDTH: float = First.WORLD_WIDTH
var FLOOR_Y: float = First.FLOOR_Y
var RESPAWN: Vector2 = First.RESPAWN
var STORY_EVENT: Vector2 = First.STORY_EVENT
var CHECKPOINT_LAYOUT_VERSION: int = First.CHECKPOINT_LAYOUT_VERSION

func select_stage(value: int) -> void:
	number = value if value in [1,2,3,4,5,6,7,8,9] else 1
	if number==9:
		WORLD_WIDTH=Ninth.WORLD_WIDTH
		FLOOR_Y=Ninth.FLOOR_Y
		RESPAWN=Ninth.RESPAWN
		STORY_EVENT=Ninth.STORY_EVENT
		CHECKPOINT_LAYOUT_VERSION=Ninth.CHECKPOINT_LAYOUT_VERSION
		return
	if number==8:
		WORLD_WIDTH=Eighth.WORLD_WIDTH
		FLOOR_Y=Eighth.FLOOR_Y
		RESPAWN=Eighth.RESPAWN
		STORY_EVENT=Eighth.STORY_EVENT
		CHECKPOINT_LAYOUT_VERSION=Eighth.CHECKPOINT_LAYOUT_VERSION
		return
	if number==7:
		WORLD_WIDTH=Seventh.WORLD_WIDTH
		FLOOR_Y=Seventh.FLOOR_Y
		RESPAWN=Seventh.RESPAWN
		STORY_EVENT=Seventh.STORY_EVENT
		CHECKPOINT_LAYOUT_VERSION=Seventh.CHECKPOINT_LAYOUT_VERSION
		return
	if number==6:
		WORLD_WIDTH=Sixth.WORLD_WIDTH
		FLOOR_Y=Sixth.FLOOR_Y
		RESPAWN=Sixth.RESPAWN
		STORY_EVENT=Sixth.STORY_EVENT
		CHECKPOINT_LAYOUT_VERSION=Sixth.CHECKPOINT_LAYOUT_VERSION
		return
	if number==5:
		WORLD_WIDTH=Fifth.WORLD_WIDTH
		FLOOR_Y=Fifth.FLOOR_Y
		RESPAWN=Fifth.RESPAWN
		STORY_EVENT=Fifth.STORY_EVENT
		CHECKPOINT_LAYOUT_VERSION=Fifth.CHECKPOINT_LAYOUT_VERSION
		return
	if number==4:
		WORLD_WIDTH=Fourth.WORLD_WIDTH
		FLOOR_Y=Fourth.FLOOR_Y
		RESPAWN=Fourth.RESPAWN
		STORY_EVENT=Fourth.STORY_EVENT
		CHECKPOINT_LAYOUT_VERSION=Fourth.CHECKPOINT_LAYOUT_VERSION
		return
	if number==3:
		WORLD_WIDTH=Third.WORLD_WIDTH
		FLOOR_Y=Third.FLOOR_Y
		RESPAWN=Third.RESPAWN
		STORY_EVENT=Third.STORY_EVENT
		CHECKPOINT_LAYOUT_VERSION=Third.CHECKPOINT_LAYOUT_VERSION
		return
	WORLD_WIDTH = Second.WORLD_WIDTH if number==2 else First.WORLD_WIDTH
	FLOOR_Y = Second.FLOOR_Y if number==2 else First.FLOOR_Y
	RESPAWN = Second.RESPAWN if number==2 else First.RESPAWN
	STORY_EVENT = Second.STORY_EVENT if number==2 else First.STORY_EVENT
	CHECKPOINT_LAYOUT_VERSION = Second.CHECKPOINT_LAYOUT_VERSION if number==2 else First.CHECKPOINT_LAYOUT_VERSION

func metadata() -> Dictionary:
	if number==9:
		return Ninth.metadata()
	if number==8:
		return Eighth.metadata()
	if number==7:
		return Seventh.metadata()
	if number==6:
		return Sixth.metadata()
	if number==5:
		return Fifth.metadata()
	if number==4:
		return Fourth.metadata()
	if number==3:
		return Third.metadata()
	return Second.metadata() if number==2 else First.metadata()

func sections() -> Array[Dictionary]:
	if number==9:
		return Ninth.sections()
	if number==8:
		return Eighth.sections()
	if number==7:
		return Seventh.sections()
	if number==6:
		return Sixth.sections()
	if number==5:
		return Fifth.sections()
	if number==4:
		return Fourth.sections()
	if number==3:
		return Third.sections()
	if number==2:
		return Second.sections()
	return First.sections()

func ground() -> Array[Rect2]:
	if number==9:
		return Ninth.ground()
	if number==8:
		return Eighth.ground()
	if number==7:
		return Seventh.ground()
	if number==6:
		return Sixth.ground()
	if number==5:
		return Fifth.ground()
	if number==4:
		return Fourth.ground()
	if number==3:
		return Third.ground()
	if number==2:
		return Second.ground()
	return First.ground()

func platforms() -> Array[Rect2]:
	if number==9:
		return Ninth.platforms()
	if number==8:
		return Eighth.platforms()
	if number==7:
		return Seventh.platforms()
	if number==6:
		return Sixth.platforms()
	if number==5:
		return Fifth.platforms()
	if number==4:
		return Fourth.platforms()
	if number==3:
		return Third.platforms()
	if number==2:
		return Second.platforms()
	return First.platforms()

func platform_kind(surface: Rect2) -> String:
	if number==9:
		return Ninth.platform_kind(surface)
	if number==8:
		return Eighth.platform_kind(surface)
	if number==7:
		return Seventh.platform_kind(surface)
	if number==6:
		return Sixth.platform_kind(surface)
	if number==5:
		return Fifth.platform_kind(surface)
	if number==4:
		return Fourth.platform_kind(surface)
	if number==3:
		return Third.platform_kind(surface)
	return Second.platform_kind(surface) if number==2 else First.platform_kind(surface)

func impulse_pads() -> Array[Dictionary]:
	if number==9:
		return Ninth.impulse_pads()
	if number==8:
		return Eighth.impulse_pads()
	if number==7:
		return Seventh.impulse_pads()
	if number==6:
		return Sixth.impulse_pads()
	if number==5:
		return Fifth.impulse_pads()
	if number==4:
		return Fourth.impulse_pads()
	if number==3:
		return Third.impulse_pads()
	if number==2:
		return Second.impulse_pads()
	return First.impulse_pads()

func bonus_routes() -> Array[Dictionary]:
	if number==9:
		return Ninth.bonus_routes()
	if number==8:
		return Eighth.bonus_routes()
	if number==7:
		return Seventh.bonus_routes()
	if number==6:
		return Sixth.bonus_routes()
	if number==5:
		return Fifth.bonus_routes()
	if number==4:
		return Fourth.bonus_routes()
	if number==3:
		return Third.bonus_routes()
	if number==2:
		return Second.bonus_routes()
	return First.bonus_routes()

func comic_cues() -> Array[Dictionary]:
	if number==9:
		return Ninth.comic_cues()
	if number==8:
		return Eighth.comic_cues()
	if number==7:
		return Seventh.comic_cues()
	if number==6:
		return Sixth.comic_cues()
	if number==5:
		return Fifth.comic_cues()
	if number==4:
		return Fourth.comic_cues()
	if number==3:
		return Third.comic_cues()
	if number==2:
		return Second.comic_cues()
	return First.comic_cues()

func crates() -> Array[Rect2]:
	if number==9:
		return Ninth.crates()
	if number==8:
		return Eighth.crates()
	if number==7:
		return Seventh.crates()
	if number==6:
		return Sixth.crates()
	if number==5:
		return Fifth.crates()
	if number==4:
		return Fourth.crates()
	if number==3:
		return Third.crates()
	if number==2:
		return Second.crates()
	return First.crates()

func low_beams() -> Array[Rect2]:
	if number==9:
		return Ninth.low_beams()
	if number==8:
		return Eighth.low_beams()
	if number==7:
		return Seventh.low_beams()
	if number==6:
		return Sixth.low_beams()
	if number==5:
		return Fifth.low_beams()
	if number==4:
		return Fourth.low_beams()
	if number==3:
		return Third.low_beams()
	if number==2:
		return Second.low_beams()
	return First.low_beams()

func ladders() -> Array[Rect2]:
	if number==9:
		return Ninth.ladders()
	if number==8:
		return Eighth.ladders()
	if number==7:
		return Seventh.ladders()
	if number==6:
		return Sixth.ladders()
	if number==5:
		return Fifth.ladders()
	if number==4:
		return Fourth.ladders()
	if number==3:
		return Third.ladders()
	if number==2:
		return Second.ladders()
	return First.ladders()

func ropes() -> Array[Vector3]:
	if number==9:
		return Ninth.ropes()
	if number==8:
		return Eighth.ropes()
	if number==7:
		return Seventh.ropes()
	if number==6:
		return Sixth.ropes()
	if number==5:
		return Fifth.ropes()
	if number==4:
		return Fourth.ropes()
	if number==3:
		return Third.ropes()
	if number==2:
		return Second.ropes()
	return First.ropes()

func pressure_plates() -> Array[Rect2]:
	if number==9:
		return Ninth.pressure_plates()
	if number==8:
		return Eighth.pressure_plates()
	if number==7:
		return Seventh.pressure_plates()
	if number==6:
		return Sixth.pressure_plates()
	if number==5:
		return Fifth.pressure_plates()
	if number==4:
		return Fourth.pressure_plates()
	if number==3:
		return Third.pressure_plates()
	if number==2:
		return Second.pressure_plates()
	return First.pressure_plates()

func puzzle_gates() -> Array[Rect2]:
	if number==9:
		return Ninth.puzzle_gates()
	if number==8:
		return Eighth.puzzle_gates()
	if number==7:
		return Seventh.puzzle_gates()
	if number==6:
		return Sixth.puzzle_gates()
	if number==5:
		return Fifth.puzzle_gates()
	if number==4:
		return Fourth.puzzle_gates()
	if number==3:
		return Third.puzzle_gates()
	if number==2:
		return Second.puzzle_gates()
	return First.puzzle_gates()

func medals() -> Array[Vector2]:
	if number==9:
		return Ninth.medals()
	if number==8:
		return Eighth.medals()
	if number==7:
		return Seventh.medals()
	if number==6:
		return Sixth.medals()
	if number==5:
		return Fifth.medals()
	if number==4:
		return Fourth.medals()
	if number==3:
		return Third.medals()
	if number==2:
		return Second.medals()
	return First.medals()

func golden_hearts() -> Array[Vector2]:
	if number==9:
		return Ninth.golden_hearts()
	if number==8:
		return Eighth.golden_hearts()
	if number==7:
		return Seventh.golden_hearts()
	if number==6:
		return Sixth.golden_hearts()
	if number==5:
		return Fifth.golden_hearts()
	if number==4:
		return Fourth.golden_hearts()
	if number==3:
		return Third.golden_hearts()
	if number==2:
		return Second.golden_hearts()
	return First.golden_hearts()

func checkpoint() -> Vector2:
	if number==9:
		return Ninth.checkpoint()
	if number==8:
		return Eighth.checkpoint()
	if number==7:
		return Seventh.checkpoint()
	if number==6:
		return Sixth.checkpoint()
	if number==5:
		return Fifth.checkpoint()
	if number==4:
		return Fourth.checkpoint()
	if number==3:
		return Third.checkpoint()
	return Second.checkpoint() if number==2 else First.checkpoint()

func exit_door() -> Rect2:
	if number==9:
		return Ninth.exit_door()
	if number==8:
		return Eighth.exit_door()
	if number==7:
		return Seventh.exit_door()
	if number==6:
		return Sixth.exit_door()
	if number==5:
		return Fifth.exit_door()
	if number==4:
		return Fourth.exit_door()
	if number==3:
		return Third.exit_door()
	return Second.exit_door() if number==2 else First.exit_door()

func enemy_patrols() -> Array[Vector3]:
	if number==9:
		return Ninth.enemy_patrols()
	if number==8:
		return Eighth.enemy_patrols()
	if number==7:
		return Seventh.enemy_patrols()
	if number==6:
		return Sixth.enemy_patrols()
	if number==5:
		return Fifth.enemy_patrols()
	if number==4:
		return Fourth.enemy_patrols()
	if number==3:
		return Third.enemy_patrols()
	if number==2:
		return Second.enemy_patrols()
	return First.enemy_patrols()

func enemy_types() -> Array[String]:
	if number==9:
		return Ninth.enemy_types()
	if number==8:
		return Eighth.enemy_types()
	if number==7:
		return Seventh.enemy_types()
	if number==6:
		return Sixth.enemy_types()
	if number==5:
		return Fifth.enemy_types()
	if number==4:
		return Fourth.enemy_types()
	if number==3:
		return Third.enemy_types()
	if number==2:
		return Second.enemy_types()
	return First.enemy_types()

func moving_obstacles() -> Array[Vector3]:
	if number==9:
		return Ninth.moving_obstacles()
	if number==8:
		return Eighth.moving_obstacles()
	if number==7:
		return Seventh.moving_obstacles()
	if number==6:
		return Sixth.moving_obstacles()
	if number==5:
		return Fifth.moving_obstacles()
	if number==4:
		return Fourth.moving_obstacles()
	if number==3:
		return Third.moving_obstacles()
	if number==2:
		return Second.moving_obstacles()
	return First.moving_obstacles()

func combat_pickups() -> Array[Vector3]:
	if number==9:
		return Ninth.combat_pickups()
	if number==8:
		return Eighth.combat_pickups()
	if number==7:
		return Seventh.combat_pickups()
	if number==6:
		return Sixth.combat_pickups()
	if number==5:
		return Fifth.combat_pickups()
	if number==4:
		return Fourth.combat_pickups()
	if number==3:
		return Third.combat_pickups()
	if number==2:
		return Second.combat_pickups()
	return First.combat_pickups()

func nano_pickups() -> Array[Vector2]:
	if number==9:
		return Ninth.nano_pickups()
	if number==8:
		return Eighth.nano_pickups()
	if number==7:
		return Seventh.nano_pickups()
	if number==6:
		return Sixth.nano_pickups()
	if number==5:
		return Fifth.nano_pickups()
	if number==4:
		return Fourth.nano_pickups()
	if number==3:
		return Third.nano_pickups()
	if number==2:
		return Second.nano_pickups()
	return First.nano_pickups()

func nano_tunnels() -> Array[Rect2]:
	if number==9:
		return Ninth.nano_tunnels()
	if number==8:
		return Eighth.nano_tunnels()
	if number==7:
		return Seventh.nano_tunnels()
	if number==6:
		return Sixth.nano_tunnels()
	if number==5:
		return Fifth.nano_tunnels()
	if number==4:
		return Fourth.nano_tunnels()
	if number==3:
		return Third.nano_tunnels()
	if number==2:
		return Second.nano_tunnels()
	return First.nano_tunnels()

func ledge_grab_points() -> Array[Vector3]:
	if number==9:
		return Ninth.ledge_grab_points()
	if number==8:
		return Eighth.ledge_grab_points()
	if number==7:
		return Seventh.ledge_grab_points()
	if number==6:
		return Sixth.ledge_grab_points()
	if number==5:
		return Fifth.ledge_grab_points()
	if number==4:
		return Fourth.ledge_grab_points()
	if number==3:
		return Third.ledge_grab_points()
	if number==2:
		return Second.ledge_grab_points()
	return First.ledge_grab_points()

func moving_platforms() -> Array[Dictionary]:
	if number==9:
		return Ninth.moving_platforms()
	if number==8:
		return Eighth.moving_platforms()
	if number==7:
		return Seventh.moving_platforms()
	if number==6:
		return Sixth.moving_platforms()
	if number==5:
		return Fifth.moving_platforms()
	if number==4:
		return Fourth.moving_platforms()
	if number==3:
		return Third.moving_platforms()
	if number==2:
		return Second.moving_platforms()
	return First.moving_platforms()

func levers() -> Array[Vector3]:
	if number==9:
		return Ninth.levers()
	if number==8:
		return Eighth.levers()
	if number==7:
		return Seventh.levers()
	if number==6:
		return Sixth.levers()
	if number==5:
		return Fifth.levers()
	if number==4:
		return Fourth.levers()
	if number==3:
		return Third.levers()
	if number==2:
		return Second.levers()
	return First.levers()

func lever_gate() -> Rect2:
	if number==9:
		return Ninth.lever_gate()
	if number==8:
		return Eighth.lever_gate()
	if number==7:
		return Seventh.lever_gate()
	if number==6:
		return Sixth.lever_gate()
	if number==5:
		return Fifth.lever_gate()
	if number==4:
		return Fourth.lever_gate()
	if number==3:
		return Third.lever_gate()
	return Second.lever_gate() if number==2 else First.lever_gate()

func fragile_walls() -> Array[Rect2]:
	if number==9:
		return Ninth.fragile_walls()
	if number==8:
		return Eighth.fragile_walls()
	if number==7:
		return Seventh.fragile_walls()
	if number==6:
		return Sixth.fragile_walls()
	if number==5:
		return Fifth.fragile_walls()
	if number==4:
		return Fourth.fragile_walls()
	if number==3:
		return Third.fragile_walls()
	if number==2:
		return Second.fragile_walls()
	return First.fragile_walls()

func secret_rewards() -> Array[Vector2]:
	if number==9:
		return Ninth.secret_rewards()
	if number==8:
		return Eighth.secret_rewards()
	if number==7:
		return Seventh.secret_rewards()
	if number==6:
		return Sixth.secret_rewards()
	if number==5:
		return Fifth.secret_rewards()
	if number==4:
		return Fourth.secret_rewards()
	if number==3:
		return Third.secret_rewards()
	if number==2:
		return Second.secret_rewards()
	return First.secret_rewards()

func story_dialogue(scene_id: String) -> Array[Dictionary]:
	if number==9:
		return Ninth.story_dialogue(scene_id)
	if number==8:
		return Eighth.story_dialogue(scene_id)
	if number==7:
		return Seventh.story_dialogue(scene_id)
	if number==6:
		return Sixth.story_dialogue(scene_id)
	if number==5:
		return Fifth.story_dialogue(scene_id)
	if number==4:
		return Fourth.story_dialogue(scene_id)
	if number==3:
		return Third.story_dialogue(scene_id)
	if number==2:
		return Second.story_dialogue(scene_id)
	return First.story_dialogue(scene_id)

func rescue_npc() -> Vector2:
	if number==9:
		return Ninth.rescue_npc()
	if number==8:
		return Eighth.rescue_npc()
	if number==7:
		return Seventh.rescue_npc()
	if number==6:
		return Sixth.rescue_npc()
	if number==5:
		return Fifth.rescue_npc()
	if number==4:
		return Fourth.rescue_npc()
	if number==3:
		return Third.rescue_npc()
	return Second.rescue_npc() if number==2 else First.rescue_npc()

func checkpoints() -> Array[Vector2]:
	if number==9:
		return Ninth.checkpoints()
	if number==8:
		return Eighth.checkpoints()
	if number==7:
		return Seventh.checkpoints()
	if number==6:
		return Sixth.checkpoints()
	if number==5:
		return Fifth.checkpoints()
	if number==4:
		return Fourth.checkpoints()
	if number==3:
		return Third.checkpoints()
	if number==2:
		return Second.checkpoints()
	return First.checkpoints()

func checkpoint_index_from_save(data: Dictionary) -> int:
	if number==9:
		return Ninth.checkpoint_index_from_save(data)
	if number==8:
		return Eighth.checkpoint_index_from_save(data)
	if number==7:
		return Seventh.checkpoint_index_from_save(data)
	if number==6:
		return Sixth.checkpoint_index_from_save(data)
	if number==5:
		return Fifth.checkpoint_index_from_save(data)
	if number==4:
		return Fourth.checkpoint_index_from_save(data)
	if number==3:
		return Third.checkpoint_index_from_save(data)
	return Second.checkpoint_index_from_save(data) if number==2 else First.checkpoint_index_from_save(data)

func lessons() -> Array[Dictionary]:
	if number==9:
		return Ninth.lessons()
	if number==8:
		return Eighth.lessons()
	if number==7:
		return Seventh.lessons()
	if number==6:
		return Sixth.lessons()
	if number==5:
		return Fifth.lessons()
	if number==4:
		return Fourth.lessons()
	if number==3:
		return Third.lessons()
	if number==2:
		return Second.lessons()
	return First.lessons()

func lesson_at(x: float) -> Dictionary:
	if number==9:
		return Ninth.lesson_at(x)
	if number==8:
		return Eighth.lesson_at(x)
	if number==7:
		return Seventh.lesson_at(x)
	if number==6:
		return Sixth.lesson_at(x)
	if number==5:
		return Fifth.lesson_at(x)
	if number==4:
		return Fourth.lesson_at(x)
	if number==3:
		return Third.lesson_at(x)
	return Second.lesson_at(x) if number==2 else First.lesson_at(x)
