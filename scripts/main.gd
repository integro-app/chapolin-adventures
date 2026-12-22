extends Node2D

# Cenário de testes horizontal. Toda a arte oficial do Chapolin segue intacta.
const Stage = preload("res://scripts/stage_test.gd")
const StageRuntime = preload("res://scripts/stage_runtime.gd")
const F02 = preload("res://scripts/stage_f02.gd")
const F02Routes = preload("res://scripts/f02_route_redesign.gd")
const F03 = preload("res://scripts/stage_f03.gd")
const F04 = preload("res://scripts/stage_f04.gd")
const F03Art = preload("res://scripts/f03_theatre_art.gd")
var f03_art = F03Art.new()
const F04Art = preload("res://scripts/f04_twins_art.gd")
var f04_art = F04Art.new()
const F05 = preload("res://scripts/stage_f05.gd")
const F05Art = preload("res://scripts/f05_construction_art.gd")
var f05_art = F05Art.new()
const F06 = preload("res://scripts/stage_f06.gd")
const F06Art = preload("res://scripts/f06_workshop_art.gd")
const F06Hazards = preload("res://scripts/f06_workshop_hazards.gd")
var f06_art = F06Art.new()
var f06_test_elapsed := 0.0
const F09 = preload("res://scripts/stage_f09.gd")
const F09Art = preload("res://scripts/f09_goteiras.gd")
var f09_art = F09Art.new()
const F08 = preload("res://scripts/stage_f08.gd")
const F08Art = preload("res://scripts/f08_bairro_art.gd")
const F08Hazards = preload("res://scripts/f08_bairro_hazards.gd")
var f08_art = F08Art.new()
var f08_street_furthest := F08.RESPAWN.x
var f08_boss_awake := false
var f08_boss_intro_seen := false
var f08_boss_captured := false
var f08_boss_retreating := false
var f08_boss_volleys := 0
const F07 = preload("res://scripts/stage_f07.gd")
const F07_NEXT_TEST_RECT := Rect2(216,298,208,51)
const F07Art = preload("res://scripts/f07_blockout_art.gd")
var f07_art = F07Art.new()
var f07_chase_clock := 0.0
var f07_has_key := false
const F07Setpieces = preload("res://scripts/f07_setpieces.gd")
var f07_tile_elapsed: Array[float] = []

const F02Items = preload("res://scripts/f02_items.gd")
const F02Stunts = preload("res://scripts/f02_stunts.gd")
const F02Mission = preload("res://scripts/f02_mission.gd")
const F02ArtMaster2 = preload("res://scripts/f02_art_master_002.gd")
const F02Structure = preload("res://scripts/f02_structure_art.gd")
const F02LiveArt = preload("res://scripts/f02_live_art.gd")
var f02_structure_members: Array[Dictionary] = []
var f02_act_seen: Array[bool] = []
const F02Scenery = preload("res://scripts/f02_scenery_challenge.gd")
var f02_deck_age: Array[float] = []
var f02_deck_recovery: Array[float] = []
var f02_stunts_done: Array[bool] = []
var f02_barrels_broken: Array[bool] = []
var f02_active_tool := ""
var f02_dropped_hammer := Vector2(-1,-1)
var f02_hammer_recover_after := 0.0
const F02Env = preload("res://scripts/f02_environment.gd")
const F02Art = preload("res://scripts/f02_art.gd")
const ArtReference = preload("res://scripts/art_reference_001.gd")
const F02Master = preload("res://scripts/f02_master_art.gd")
const F02Cast = preload("res://scripts/f02_cast_002.gd")
var f02_cast = F02Cast.new()
var f02_cast_stride: Array[float] = []
var f02_cast_running: Array[bool] = []
var f02_cast_landing: Array[float] = []
var f02_cast_react: Array[float] = []
var f02_master = F02Master.new()
var art_reference = ArtReference.new()
var art_reference_mode := false
const F02Living = preload("res://scripts/f02_living.gd")
const F02Details = preload("res://scripts/f02_details.gd")
const F02Polish = preload("res://scripts/f02_polish.gd")
var f02_ledge_machine := -1
var f02_machine_delay: Array[float] = []
# Visual state only: records whether the existing safety hold blocked this tick.
var f02_machine_held: Array[bool] = []
var f02_foley_after := 0.0
const F02Hazard = preload("res://scripts/f02_hazards.gd")
const F02Motion = preload("res://scripts/f02_motion.gd")
const F02Premium = preload("res://scripts/f02_premium.gd")
const F02Vertical = preload("res://scripts/f02_vertical.gd")
const F02Collision = preload("res://scripts/f02_collision_final.gd")
const F02AAA = preload("res://scripts/f02_aaa.gd")
var f02_drop_elapsed: Array[float] = []
var f02_route_gates: Array[Dictionary] = []
var f02_falling_props: Array[Vector4] = []
var f02_fall_age: Array[float] = []
var f02_art = F02Art.new()
var stage_loading := false
var campaign_advance_pending := false
var stage_loading_text := ""
var stage_loading_progress := 0.0
var stage_data: StageRuntime = StageRuntime.new()
var f02_env = F02Env.new()
var film_reels: Array[bool] = [false,false]
const TutorialCast = preload("res://scripts/tutorial_cast.gd")
const CheckpointLove = preload("res://scripts/checkpoint_love.gd")
const Recovered = preload("res://scripts/hero_recovered_actions.gd")
const FinalEnvironment = preload("res://scripts/final_environment.gd")
const PremiumTiles = preload("res://scripts/premium_tiles.gd")
const World01Environment = preload("res://scripts/world01_environment.gd")
const PremiumRebuild = preload("res://scripts/f01_premium_rebuild.gd")
const Living = preload("res://scripts/f01_living.gd")
const Cinematic = preload("res://scripts/f01_cinematic.gd")
const AudioDirector = preload("res://scripts/f01_audio.gd")
const F02Sound = preload("res://scripts/f02_sound_master.gd")
const F02CoinIndex = preload("res://scripts/f02_coin_index.gd")
const F02Bundled = preload("res://scripts/f02_bundled_scenery.gd")
var f02_bundled = F02Bundled.new()
var f02_coin_index = F02CoinIndex.new()
const StoryDirector = preload("res://scripts/f01_story.gd")
const SaveGuard = preload("res://scripts/f01_save_guard.gd")
const CastPreview = preload("res://scripts/f02_cast_preview.gd")
const StageSelector = preload("res://scripts/stage_selector.gd")
const AnimationLab = preload("res://scripts/animation_lab_001.gd")
const HeroMotion = preload("res://scripts/hero_motion_002.gd")
const HeroActing = preload("res://scripts/hero_motion_002b.gd")
var hero_acting = HeroActing.new() # Retained for archived pack inspection/tests only.
const HeroIdle = preload("res://scripts/hero_rebuild_001.gd")
var hero_idle = HeroIdle.new()
const HeroRun = preload("res://scripts/hero_rebuild_003.gd")
var hero_run = HeroRun.new()
const HeroWalk = preload("res://scripts/hero_rebuild_004.gd")
var hero_walk = HeroWalk.new()
const HeroRun006 = preload("res://scripts/hero_rebuild_006.gd")
var hero_run_006 = HeroRun006.new()
const HeroStart007 = preload("res://scripts/hero_rebuild_007.gd")
var hero_start_007 = HeroStart007.new()
const HeroStop009 = preload("res://scripts/hero_rebuild_009.gd")
var hero_stop_009 = HeroStop009.new()
const HeroAlert011 = preload("res://scripts/hero_rebuild_011.gd")
var hero_alert_011 = HeroAlert011.new()
const HeroRefined = preload("res://scripts/hero_ca16_refined_001.gd")
var hero_refined = HeroRefined.new()
var theatre_hero = HeroRefined.new()
const RawTexture = preload("res://scripts/safe_texture.gd")
const HeroJump005 = preload("res://scripts/hero_rebuild_005.gd")
var hero_jump_005 = HeroJump005.new()
var hero_gait_phase := 0.0
var hero_gait_travel := 0.0
var animation_lab = AnimationLab.new()
var animation_lab_open := false
const TEST_EXIT_RECT := Rect2(140,310,358,39)
var phase_selector = StageSelector.new()
var phase_selector_open := false
var test_run := false
var test_exit_pending := false
const CAST_PREVIEW_RECT := Rect2(505,299,126,34)
var cast_preview = CastPreview.new()
var cast_preview_open := false
const PlatformImpulse = preload("res://scripts/platform_impulse.gd")
var premium_rebuild = PremiumRebuild.new()
const PremiumHud = preload("res://scripts/premium_hud.gd")
const Feedback = preload("res://scripts/game_feedback.gd")
const AnimCatalog = preload("res://scripts/animation_catalog.gd")
const CombatProfiles = preload("res://scripts/combat_profiles.gd")
const RegressionGuard = preload("res://scripts/regression_guard.gd")
const Progression = preload("res://scripts/progression.gd")
const CombatGeometry = preload("res://scripts/combat_geometry.gd")
const CharacterScale = preload("res://scripts/character_scale.gd")
const ItemProfiles = preload("res://scripts/item_profiles.gd")
const BossDirector = preload("res://scripts/boss_director.gd")
const TripaAI = preload("res://scripts/tripa_seca_ai.gd")
const TripaFrames = preload("res://scripts/tripa_seca_frames.gd")
const TripaShots = preload("res://scripts/tripa_seca_shots.gd")
const SPEED := 190.0
const RUN_SPEED := 290.0
const RUN_DELAY := 0.32
const RUN_FPS := 11.8
const JUMP_SPEED := -350.0
const GRAVITY := 900.0
const GROUND_ACCEL := 2050.0
const GROUND_DECEL := 1900.0
const AIR_ACCEL := 1050.0
const LAND_DURATION := 0.24
const LAND_APPROACH_DISTANCE := 28.0
const JUMP_CUT_FACTOR := 0.46
const JUMP_CUT_MIN_SPEED := 135.0
const IDLE_FPS := 4.35
const WALK_FPS := 8.3
const SCREEN_WIDTH := 640.0
const HERO_HALF_WIDTH := 11.0
const STAND_HEIGHT := 101.0
const DEMO_VILLAIN_HALF_WIDTH := 15.0
const CROUCH_HEIGHT := 83.0
const CROUCH_SPEED := 92.0
const CROUCH_ENTER_SECONDS := 0.19
const CROUCH_EXIT_SECONDS := 0.16
const CLIMB_SPEED := AnimCatalog.LADDER_CLIMB_SPEED
const JOYSTICK_RADIUS := 51.0
const JOYSTICK_DEADZONE := 9.0
const MOUSE_POINTER_ID := -2
const ROPE_FOOT_OFFSET := 82.0
const ROPE_GRAB_DISTANCE := 18.0
const ROPE_MIN_GRIP := 12.0
const ROPE_CLIMB_SPEED := 95.0
const ROPE_SWING_ACCEL := 8.4
const ROPE_MAX_ANGLE := 0.78
const ROPE_LAUNCH_MULTIPLIER := 1.55
const ROPE_LAUNCH_MAX_SPEED := 460.0
const ROPE_LAUNCH_UPWARD_BOOST := 185.0
const ROPE_AIR_MOMENTUM_DRAG := 45.0
const ROPE_AIR_STEERING := 85.0
const ENEMY_SPEED := 46.0
const ENEMY_CHASE_SPEED := 68.0
const ENEMY_ALERT_RANGE := 150.0
const COYOTE_TIME := 0.11
const JUMP_BUFFER_TIME := 0.16
const ENEMY_HALF_WIDTH := 13.0
const ENEMY_HEIGHT := 27.0
const ENEMY_STOMP_BOUNCE := -245.0
const OBSTACLE_RADIUS := 14.0
const DAMAGE_GRACE := 1.5
const MAX_HEALTH := 3
const MAX_LIVES := 5
const DAMAGE_KNOCKBACK := 185.0
const DAMAGE_RECOIL_UP := -160.0
const HAMMER_REACH := 76.0
const HAMMER_COOLDOWN := 3.0
const HAMMER_SWING_DURATION := 0.23
const COMBO_WINDOW := 0.72
const COMBO_MAX := 3
const COMBO_REACH := 70.0
const COMBO_HIT_STUN := 0.24
const COMBO_FINISH_STUN := 0.52
const COMBO_KNOCKBACK := 22.0
const COMBO_FINISH_KNOCKBACK := 48.0
const COMBAT_INPUT_LOCK := 0.09
const COMBAT_INPUT_BUFFER := 0.45
const HITSTOP_LIGHT := 0.022
const HITSTOP_HEAVY := 0.045
const COMBAT_HIT_TIME := HAMMER_SWING_DURATION * 0.48
const TRIPA_MAX_HEALTH := 5
const TRIPA_ATTACK_RANGE := 58.0
const TRIPA_ATTACK_WINDUP := 0.48
const TRIPA_ATTACK_COOLDOWN := 1.25
const ENEMY_DEATH_DURATION := 0.82
const HORN_RANGE := 210.0
const HORN_COOLDOWN := 0.6
const HORN_EFFECT_DURATION := 0.32
const NANO_SPEED := 155.0
const NANO_TUNNEL_MARGIN := 0.5
const SAVE_PATH := "user://chapolin_save_tutorial_v2.json"
const SAVE_VERSION := 1
const AUTOSAVE_INTERVAL := 0.8
const LEDGE_HANG_DEPTH := AnimCatalog.LEDGE_HANG_DEPTH
const LEDGE_HANG_SIDE_OFFSET := 14.0
const LEDGE_GRAB_X_TOLERANCE := 32.0
const LEDGE_CLIMB_SECONDS := AnimCatalog.LEDGE_CLIMB_SECONDS
const LEDGE_RELEASE_DELAY := 0.55
const LEVER_REACH := 43.0
const LEVER_HEIGHT_REACH := 58.0
const MAX_STORED_LIVES := 99
const BREAK_EFFECT_SECONDS := 0.42
const PUSH_ANIMATION_HOLD := 0.16
const HURT_ANIMATION_HOLD := AnimCatalog.HURT_SECONDS
const RUN_START_HOLD := 0.20
const RUN_STOP_HOLD := 0.24
const STORY_SKIP_RECT := Rect2(63.0, 295.0, 157.0, 40.0)
const STORY_NEXT_RECT := Rect2(403.0, 295.0, 169.0, 40.0)
const TITLE_PLAY_RECT := Rect2(60.0, 245.0, 211.0, 54.0)
const TITLE_NEW_RECT := Rect2(286.0, 245.0, 211.0, 54.0)
const STAGE_BANNER_DURATION := 3.4
const ACT_BANNER_DURATION := 2.2
const CAMERA_SHAKE_DECAY := 12.0
const HUD_PAUSE_RECT := Rect2(572.0, 4.0, 62.0, 48.0)
# HUD v3 — layout da arte aprovada, em coordenadas 640x360.
const HUD_V3_PAUSE_RECT := Rect2(592.0, 0.0, 48.0, 40.0)
const HUD_V3_HAMMER_RECT := Rect2(332.0, 299.0, 51.0, 61.0)
const HUD_V3_HORN_RECT := Rect2(388.0, 299.0, 51.0, 61.0)
const HUD_V3_NANO_RECT := Rect2(479.0, 218.0, 50.0, 55.0)
const HUD_V3_ATTACK_RECT := Rect2(476.0,286.0,64.0,73.0)
const HUD_V3_USE_RECT := Rect2(405.0,206.0,66.0,66.0)
const HUD_V3_JUMP_RECT := Rect2(548.0, 277.0, 92.0, 83.0)
const HUD_V3_RUN_RECT := Rect2(551.0, 207.0, 78.0, 69.0)
const SOUND_TOGGLE_RECT := Rect2(420.0, 65.0, 113.0, 36.0)

var horn_max_charges := 3
var horn_stun_seconds := 3.5
var nano_max_charges := 3
var nano_duration := 9.0
var nano_scale := 0.34
var nano_body_scale := 1.0
var nano_shrink_elapsed := -1.0
var nano_grow_elapsed := -1.0
var golden_hearts_per_life := 100

var hero_pos := Vector2(120.0, 300.0)
var vertical_speed := 0.0
var horizontal_velocity := 0.0
var grounded := true
var move_axis := 0.0
var run_hold_time := 0.0
var run_direction := 0
var running := false
var climb_up_held := false
var climb_down_held := false
var climbing := false
var swinging := false
var rope_anchor := Vector2.ZERO
var rope_length := 0.0
var rope_grip_distance := 0.0
var rope_blocked_anchor_x := -1.0
var rope_angle := 0.0
var rope_angular_velocity := 0.0
var rope_release_vx := 0.0
var rope_regrab_delay := 0.0
var climb_ladder := Rect2()
var ladder_cycle_phase := 0.25
var ladder_enter_elapsed := -1.0
var ladder_enter_count := 0
var ladder_enter_side := 1
var ladder_enter_start_x := 0.0
var ladder_exit_elapsed := -1.0
var ladder_exit_first := 0
var ladder_exit_side := 1
var ledge_hanging := false
var ledge_climbing := false
var ledge_edge := Vector2.ZERO
var ledge_grab_points: Array[Vector3] = []
var ledge_side := 1
var ledge_cooldown := 0.0
var ledge_blocked_edge := Vector2(-1000.0, -1000.0)
var ledge_climb_elapsed := 0.0
var ledge_climb_from := Vector2.ZERO
var ledge_climb_to := Vector2.ZERO
var crouch_held := false
var is_crouching := false
var crawling := false
var crawl_distance := 0.0
var crouch_amount := 0.0
var crouch_hold_time := 0.0
var crouch_reached_bottom := false
var joystick_touch_id := -1
var run_touch_id := -1
var joystick_origin := Vector2.ZERO
var joystick_offset := Vector2.ZERO
var jump_requested := false
var jump_cut_requested := false
var buffered_short_jump := false
var jump_touch_id := -1
var desktop_run_held := false
var gamepad_move_axis := 0.0
var gamepad_vertical_axis := 0.0
var gamepad_run_held := false
var gamepad_jump_held := false
var facing := 1
var animation_time := 0.0
var current_animation := "idle"
var air_time := 0.0
var landing_timer := 0.0
var push_animation_timer := 0.0
var hurt_animation_timer := 0.0
var strong_knockback_active := false
var defeat_elapsed := -1.0
var get_up_elapsed := -1.0
var hurt_visual_facing := 1
var pending_lever_index := -1
var button_press_short := false
var valve_turn_index := -1
var ability_animation_timer := 0.0
var ability_animation_state := ""
var sandwich_pending_index := -1
var sandwich_pending_secret := false
var sandwich_pending_kind := ""
var run_start_timer := 0.0
var run_stop_timer := 0.0
var was_running_last_frame := false
var coyote_timer := 0.0
var jump_buffer_timer := 0.0
var camera_x := Stage.RESPAWN.x - SCREEN_WIDTH * 0.5
var camera_y: float = 0.0

var ground_segments: Array[Rect2] = []
var raised_platforms: Array[Rect2] = []
var impulse_pads: Array[Dictionary] = []
var comic_cues: Array[Dictionary] = []
var comic_seen: Array[bool] = []
var bonus_routes: Array[Dictionary] = []
var impulse_visual_index := -1
var impulse_visual_time := 0.0
var impulse_protect_time := 0.0
var impulse_contact_side := 1.0
var moving_platform_specs: Array[Dictionary] = []
var moving_platform_rects: Array[Rect2] = []
var moving_platform_directions: Array[float] = []
var crates: Array[Rect2] = []
var pressure_plates: Array[Rect2] = []
var puzzle_gates: Array[Rect2] = []
var puzzle_gate_open := false
var lever_points: Array[Vector3] = []
var lever_states: Array[bool] = []
var lever_gate: Rect2 = Rect2()
var fragile_walls: Array[Rect2] = []
var fragile_broken: Array[bool] = []
var secret_rewards: Array[Vector2] = []
var secret_collected: Array[bool] = []
var secret_count := 0
var break_effects: Array[float] = []
var medals: Array[Vector2] = []
var medal_collected: Array[bool] = []
var medal_count := 0
var golden_hearts: Array[Vector2] = []
var golden_heart_collected: Array[bool] = []
var golden_heart_bank := 0
var respawn_point := Stage.RESPAWN
var checkpoint_active := false
var checkpoint_love_state: Dictionary = {}
var checkpoint_auto_remaining := 0.0
var checkpoint_auto_index := -1
var checkpoint_love_facing := 1
var tutorial_checkpoint_index := -1
var stage_complete := false
var finish_medals := 0
var stage_metadata: Dictionary = {}
var stage_sections: Array[Dictionary] = []
var active_act_index := -1
var act_banner_timer := 0.0
var stage_elapsed := 0.0
var damage_taken_count := 0
var lives_lost_count := 0
var stage_result_recorded := false
var stage_records: Dictionary = {}
var rescue_complete := false
var intro_seen := false
var checkpoint_story_seen := false
var story_active := false
var story_scene_id := ""
var story_step := 0
var story_age := 0.0
var story_page_age := 0.0
var story_reveal_all := false
var story_input_guard := 0.0
var finish_clock := 0.0
var story_pages: Array[Dictionary] = []
var title_active := true
var title_has_save := false
var title_clock := 0.0
var stage_banner_timer := 0.0
var scene_ambience_clock := 0.0
var camera_shake_strength := 0.0
var camera_shake_time := 0.0
var feedback = Feedback.new()
var enemy_patrols: Array[Vector3] = []
var enemy_positions: Array[Vector2] = []
var enemy_types: Array[String] = []
var enemy_directions: Array[float] = []
var enemy_active: Array[bool] = []
var moving_obstacles: Array[Vector3] = []
var hazard_clock := 0.0
var hurt_grace := 0.0
var health := MAX_HEALTH
var lives := MAX_LIVES
var game_over := false
var damage_knockback_vx := 0.0
var combat_pickups: Array[Vector3] = []
var pickup_collected: Array[bool] = []
var hammer_unlocked := false
var horn_unlocked := false
var horn_charges := 0
var hammer_cooldown := 0.0
var hammer_swing_time := 0.0
var combo_step := 0
var combo_timer := 0.0
var combo_display_timer := 0.0
var combo_last_hit := false
var combat_attack_step := 0
var combat_attack_state := ""
var combat_facing := 1
var air_attack_used := false
var swimming := false
var swim_phase := 0.0
var swim_reentry := 0.0
var swim_water_texture: Texture2D
var combat_hit_pending := false
var combat_input_lock := 0.0
var combat_input_buffer := 0.0
var combat_combo_queue := 0
var combat_attack_pointers: Dictionary = {}
var combat_keyboard_held := false
var combat_gamepad_held := false
var hitstop_time := 0.0
var hammer_tool_swinging := false
var hammer_special_elapsed := -1.0
var hammer_flight_texture: Texture2D
var horn_cooldown := 0.0
var horn_effect_time := 0.0
var horn_blast_origin := Vector2.ZERO
var horn_blast_facing := 1
var enemy_stun: Array[float] = []
var enemy_health: Array[int] = []
var enemy_max_health: Array[int] = []
var enemy_hit_flash: Array[float] = []
var enemy_knockback: Array[float] = []
var enemy_attack_windup: Array[float] = []
var enemy_attack_cooldown: Array[float] = []
var enemy_recovery: Array[float] = []
var enemy_engaged: Array[bool] = []
var enemy_phase: Array[int] = []
var enemy_states: Array[String] = []
var enemy_state_time: Array[float] = []
var enemy_death_timer: Array[float] = []
var nano_pickups: Array[Vector2] = []
var nano_pickup_collected: Array[bool] = []
var nano_tunnels: Array[Rect2] = []
var nano_unlocked := false
var nano_charges := 0
var nano_remaining := 0.0
var pause_menu_open := false
var save_dirty := false
var save_delay := 0.0
var save_notice_time := 0.0
var installed_build := "SEM MARCADOR"
var sound_enabled := true
var sfx_players: Dictionary = {}
var audio_director = AudioDirector.new()
var f02_sound = F02Sound.new()
var audio_settings_open := false
var audio_step_clock := 0.0
var audio_was_swinging := false
var low_beams: Array[Rect2] = []
var ladders: Array[Rect2] = []
var ropes: Array[Vector3] = []
var sky_panorama: Texture2D
var city_facades: Texture2D
var city_bg_art: Texture2D
var city_mid_art: Texture2D
var city_set_art: Texture2D
var ca_env_floor: Texture2D
var ca_env_platform: Texture2D
var ca_env_003_panorama: Texture2D
var ca_env_003_sky: Texture2D
var ca_env_003_mountains: Texture2D
var ca_env_003_facades: Texture2D
var ca_env_003_rig: Texture2D
var ca_env_003_curtain: Texture2D
var ca_env_003_ready := false
var ca_env_002_ladder: Texture2D
var ca_env_002_rope_knot: Texture2D
var ca_env_002_support: Texture2D
var ca_env_002_moving_deck: Texture2D
var city_lights_art: Texture2D
# Quatro alas de cenografia independentes, carregadas uma unica vez.
const STUDIO_SET_FILES := [
	"res://assets/stage/studio_ensaio.svg",
	"res://assets/stage/studio_armadilhas.svg",
	"res://assets/stage/studio_figurantes.svg",
	"res://assets/stage/studio_resgate.svg"
]
var studio_sets: Array[Texture2D] = []
var hud_v4_bar: Texture2D
var hud_v4_status_icons: Texture2D
var hud_v3_icons: Texture2D
var hud_v3_controls: Texture2D
var hud_icons: Texture2D
var idle_texture: Texture2D
var walk_texture: Texture2D
var run_texture: Texture2D
var jump_texture: Texture2D
var combat_texture: Texture2D
var tripa_seca_texture: Texture2D
var hero_animation_textures: Dictionary = {}
var enemy_animation_textures: Dictionary = {}
var tripa_frame_textures: Dictionary = {}
var tripa_volleys: Dictionary = {}
var tripa_projectiles: Array[Dictionary] = []
var missing_animation_assets: Array[String] = []

func _configure_stage_geometry() -> void:
	swimming=false
	swim_phase=0.0
	swim_reentry=0.0
	checkpoint_auto_remaining=0.0
	checkpoint_auto_index=-1
	lever_states.clear()
	fragile_broken.clear()
	break_effects.clear()
	secret_collected.clear()
	medal_collected.clear()
	golden_heart_collected.clear()
	pickup_collected.clear()
	nano_pickup_collected.clear()
	f02_falling_props.clear()
	f02_route_gates.clear()
	if stage_data.number==2:
		f02_falling_props.assign(F02.falling_props())
		f02_route_gates.assign(F02.route_gates())
	stage_metadata = stage_data.metadata()
	stage_sections = stage_data.sections()
	ground_segments = stage_data.ground()
	raised_platforms = stage_data.platforms()
	if stage_data.number==2:
		raised_platforms.append_array(F02Routes.surfaces())
	impulse_pads = stage_data.impulse_pads()
	bonus_routes = stage_data.bonus_routes()
	comic_cues = stage_data.comic_cues()
	comic_seen.resize(comic_cues.size())
	comic_seen.fill(false)
	moving_platform_specs = stage_data.moving_platforms()
	_setup_moving_platforms()
	ledge_grab_points = stage_data.ledge_grab_points()
	crates = stage_data.crates()
	pressure_plates = stage_data.pressure_plates()
	puzzle_gates = stage_data.puzzle_gates()
	lever_points = stage_data.levers()
	lever_gate = stage_data.lever_gate()
	for _lever in lever_points:
		lever_states.append(false)
	fragile_walls = stage_data.fragile_walls()
	secret_rewards = stage_data.secret_rewards()
	for _panel in fragile_walls:
		fragile_broken.append(false)
		break_effects.append(0.0)
	for _reward in secret_rewards:
		secret_collected.append(false)
	medals = stage_data.medals()
	for _medal in medals:
		medal_collected.append(false)
	golden_hearts = stage_data.golden_hearts()
	if stage_data.number==2:
		f02_coin_index.rebuild(golden_hearts)
	else:
		f02_coin_index.clear()
	for _heart in golden_hearts:
		golden_heart_collected.append(false)
	low_beams = stage_data.low_beams()
	ladders = stage_data.ladders()
	ropes = stage_data.ropes()
	enemy_patrols = stage_data.enemy_patrols()
	enemy_types = stage_data.enemy_types()
	moving_obstacles = stage_data.moving_obstacles()
	combat_pickups = stage_data.combat_pickups()
	if stage_data.number==2:
		# Reserve three randomized pickup slots; values set on a fresh run only.
		for i in range(F02Items.RANDOM_FIRST,F02Items.RANDOM_FIRST+3):
			var spec: Array = F02Items.BARRELS[i-1]
			combat_pickups.append(Vector3(float(spec[0]),float(spec[1])-62.0,4))
	for _pickup in combat_pickups:
		pickup_collected.append(false)
	nano_pickups = stage_data.nano_pickups()
	nano_tunnels = stage_data.nano_tunnels()
	for _nano_pickup in nano_pickups:
		nano_pickup_collected.append(false)
	_reset_enemies()

func _campaign_enabled() -> bool:
	return true

func _ready() -> void:
	var direct_test: bool = get_tree().has_meta("ca_start_test_stage")
	var saved_campaign: Dictionary = {}
	if not direct_test and _campaign_enabled():
		saved_campaign=SaveGuard.read(SAVE_PATH,SAVE_VERSION)
	var start_stage: int = int(get_tree().get_meta("ca_start_test_stage",1)) if direct_test else int(saved_campaign.get("stage_number",1))
	if direct_test:
		get_tree().remove_meta("ca_start_test_stage")
	stage_data.select_stage(start_stage if direct_test or start_stage in [1,2] else 1)
	if stage_data.number in [3,4,5,6,7,8,9]:
		test_run=true
		_theatre_art().prepare()
		theatre_hero.prepare_theatre()
		respawn_point=stage_data.RESPAWN
	if stage_data.number==2:
		test_run=direct_test
		cast_preview.prepare()
		f02_art.load_all()
		f02_bundled.prepare()
		if F02Master.pack_present():
			f02_master.load_all()
		if F02Cast.pack_present():
			f02_cast.load_all()
		hero_idle.load_all()
		hero_run.load_all()
		respawn_point=stage_data.RESPAWN
	# Approved motion pack: available in both campaign stages; originals retained.
	hero_walk.load_all()
	hero_run_006.load_all()
	hero_start_007.load_all()
	hero_stop_009.load_all()
	hero_alert_011.load_all()
	hero_jump_005.load_all()
	hero_refined.load_all()
	print("CA16 MOTION | ",_hero_pack_status()," | REF001 ",hero_refined.textures.size(),"/3")
	var horn_rules: Dictionary = ItemProfiles.profile("horn")
	var nano_rules: Dictionary = ItemProfiles.profile("nanicolina")
	horn_max_charges = int(horn_rules.get("max_charges", horn_max_charges))
	horn_stun_seconds = float(horn_rules.get("base_stun_seconds", horn_stun_seconds))
	nano_max_charges = int(nano_rules.get("max_charges", nano_max_charges))
	nano_duration = float(nano_rules.get("duration_seconds", nano_duration))
	nano_scale = float(nano_rules.get("visual_scale", nano_scale))
	golden_hearts_per_life = ItemProfiles.golden_hearts_per_life()
	# A revisao mostrada no menu identifica QUAL copia foi aberta no Godot.
	# O sincronizador grava o arquivo na pasta do projeto depois do download.
	var build_file: FileAccess = FileAccess.open("res://CHAPOLIN_VERSAO.txt", FileAccess.READ)
	if build_file != null:
		for build_line in build_file.get_as_text().split("\n"):
			if build_line.begins_with("Commit: "):
				installed_build = build_line.substr(8, 12)
				break
	# Refresh item atlases if the editor completed importing after script initialization.
	F02Items.refresh_textures()
	# Pixel-art filtering prevents neighboring atlas pixels bleeding into frames.
	texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	TutorialCast.prepare_checkpoint_textures()
	premium_rebuild.load_pack()
	_configure_stage_geometry()

	# Os quatro PNGs correspondem as imagens aprovadas. A cenografia
	# anterior permanece como fallback para problemas de importacao.
	ca_env_003_panorama = PremiumTiles.load_panorama()
	if ca_env_003_panorama == null:
		push_warning("CA-ANDROID-BOOT-001: panorama indisponivel; fundo alternativo ativo.")
	if ResourceLoader.exists("res://assets/stage/ca_env_003/sky.png"):
		ca_env_003_sky = load("res://assets/stage/ca_env_003/sky.png") as Texture2D
	if ResourceLoader.exists("res://assets/stage/ca_env_003/mountains.png"):
		ca_env_003_mountains = load("res://assets/stage/ca_env_003/mountains.png") as Texture2D
	if ResourceLoader.exists("res://assets/stage/ca_env_003/facades.png"):
		ca_env_003_facades = load("res://assets/stage/ca_env_003/facades.png") as Texture2D
	if ResourceLoader.exists("res://assets/stage/ca_env_003/rig.png"):
		ca_env_003_rig = load("res://assets/stage/ca_env_003/rig.png") as Texture2D
	if ResourceLoader.exists("res://assets/stage/ca_env_003/curtain.png"):
		ca_env_003_curtain = load("res://assets/stage/ca_env_003/curtain.png") as Texture2D
	ca_env_003_ready = ca_env_003_sky != null and ca_env_003_mountains != null and ca_env_003_facades != null and ca_env_003_rig != null and ca_env_003_curtain != null
	if ResourceLoader.exists("res://assets/stage/cidade_bg.png"):
		city_bg_art = load("res://assets/stage/cidade_bg.png")
	if ResourceLoader.exists("res://assets/stage/cidade_mid.png"):
		city_mid_art = load("res://assets/stage/cidade_mid.png")
	if ResourceLoader.exists("res://assets/stage/ca_env_002/ladder.png"):
		ca_env_002_ladder = load("res://assets/stage/ca_env_002/ladder.png") as Texture2D
	if ResourceLoader.exists("res://assets/stage/ca_env_002/rope_knot.png"):
		ca_env_002_rope_knot = load("res://assets/stage/ca_env_002/rope_knot.png") as Texture2D
	if ResourceLoader.exists("res://assets/stage/ca_env_002/support.png"):
		ca_env_002_support = load("res://assets/stage/ca_env_002/support.png") as Texture2D
	if ResourceLoader.exists("res://assets/stage/ca_env_002/moving_deck.png"):
		ca_env_002_moving_deck = load("res://assets/stage/ca_env_002/moving_deck.png") as Texture2D
	if ResourceLoader.exists("res://assets/stage/ca_env_001/floor.png"):
		ca_env_floor = load("res://assets/stage/ca_env_001/floor.png") as Texture2D
	if ResourceLoader.exists("res://assets/stage/ca_env_001/platform.png"):
		ca_env_platform = load("res://assets/stage/ca_env_001/platform.png") as Texture2D
	if ResourceLoader.exists("res://assets/stage/cidade_set.png"):
		city_set_art = load("res://assets/stage/cidade_set.png")
	if ResourceLoader.exists("res://assets/stage/cidade_lights.png"):
		city_lights_art = load("res://assets/stage/cidade_lights.png")
	if ResourceLoader.exists("res://assets/stage/cidade_papelao_sky.svg"):
		sky_panorama = load("res://assets/stage/cidade_papelao_sky.svg")
	if ResourceLoader.exists("res://assets/stage/cidade_papelao_facades.svg"):
		city_facades = load("res://assets/stage/cidade_papelao_facades.svg")

	studio_sets.clear()
	for path in STUDIO_SET_FILES:
		var texture: Texture2D = load(path) as Texture2D if ResourceLoader.exists(path) else null
		studio_sets.append(texture)

	# HUD v4 oficial: moldura sem icones ou dados gravados no fundo.
	# Cada coracao, retrato, moeda e caixa e desenhado apenas uma vez.
	hud_v4_bar = RawTexture.load_texture("res://assets/hud/v4/hud_bar_clean.webp")
	hud_v4_status_icons = RawTexture.load_texture("res://assets/hud/v4/hud_status_icons.webp")
	hud_v3_icons = RawTexture.load_texture("res://assets/hud/v3/hud_icons.webp")
	hud_v3_controls = RawTexture.load_texture("res://assets/hud/v3/hud_controls.webp")
	# Fallback v2 caso algum atlas ainda nao tenha importado no Godot.
	hud_icons = RawTexture.load_texture("res://assets/hud/icons_v2.svg")

	# Mesmos sprites aprovados para idle, caminhada e salto.
	idle_texture = RawTexture.load_texture("res://assets/chapolin_idle.png")
	walk_texture = RawTexture.load_texture("res://assets/chapolin/walk.png")
	run_texture = RawTexture.load_texture("res://assets/chapolin/run.png")
	jump_texture = RawTexture.load_texture("res://assets/chapolin/jump.png")
	# Atlas de combate: 8 quadros, mesma altura oficial do Chapolin.
	# R2: nao reintroduzir o atlas legado truncado.
	combat_texture = null
	print("CA-REGRESSION-R2 | base 063f9982c541 | build ", installed_build)
	hammer_flight_texture = RawTexture.load_texture("res://assets/chapolin/hammer_flight.webp")
	hero_animation_textures.clear()
	for state in AnimCatalog.chapolin_states():
		var spec: Dictionary = AnimCatalog.chapolin_spec(String(state))
		var path: String = String(spec.get("path", ""))
		if not path.is_empty() and (FileAccess.file_exists(path) or ResourceLoader.exists(path)):
			var tex = RawTexture.load_texture(path)
			if tex is Texture2D and AnimCatalog.valid_texture(tex, spec):
				hero_animation_textures[String(state)] = tex
			else:
				push_warning("ATLAS_HERO_INVALIDO: %s" % path)

	# Tripa Seca oficial aprovado: WebP lossless, igual aos assets de HUD que
	# ja sao carregados corretamente no Godot Android.
	var tripa_webp_path := "res://assets/enemies/tripa_seca/idle.webp"
	tripa_seca_texture=RawTexture.load_texture(tripa_webp_path)
	if tripa_seca_texture == null:
		push_error("TRIPA_SECA_ASSET_INVALIDO: falha ao carregar WebP oficial")
	enemy_animation_textures.clear()
	for kind in AnimCatalog.enemy_kinds():
		for state in AnimCatalog.enemy_states(String(kind)):
			var spec: Dictionary = AnimCatalog.enemy_spec(String(kind), String(state))
			var path: String = String(spec.get("path", ""))
			if not path.is_empty() and (FileAccess.file_exists(path) or ResourceLoader.exists(path)):
				var tex = RawTexture.load_texture(path)
				if tex is Texture2D and AnimCatalog.valid_texture(tex, spec):
					enemy_animation_textures["%s:%s" % [String(kind), String(state)]] = tex
				else:
					push_warning("ATLAS_INIMIGO_INVALIDO: %s" % path)
	tripa_frame_textures.clear()
	for state in ["idle", "walk", "run", "draw", "attack"]:
		var tripa_spec: Dictionary = AnimCatalog.enemy_spec("tripa_seca", state)
		var frames: Dictionary = TripaFrames.load_frames(String(tripa_spec["path"]), int(tripa_spec["frames"]))
		if frames.is_empty():
			push_error("TRIPA_SECA_ATLAS_INVALIDO: %s" % state)
		else:
			tripa_frame_textures[state] = frames
			print("TRIPA_SECA_ATLAS_OK: %s (%d quadros, duas direcoes)" % [state, int(tripa_spec["frames"])])
	swim_water_texture=RawTexture.load_texture("res://assets/art/f08/tiles/water.png")
	missing_animation_assets = AnimCatalog.missing_planned_assets()
	if not missing_animation_assets.is_empty():
		print("Chapolin Adventures: %d animacoes planejadas ainda aguardam arte definitiva." % missing_animation_assets.size())
	# Never assign an untyped [] from a conditional to Array[String].
	# Godot 4.7 rejects that assignment during direct F02 initialization.
	if stage_data.number==1:
		var regression_errors: Array[String] = RegressionGuard.validate(Stage, enemy_types)
		for regression_error in regression_errors:
			push_error("REGRESSION_GUARD: %s" % regression_error)
	_setup_sfx()
	add_child(audio_director)
	add_child(f02_sound)
	# A tela inicial deixa o jogador escolher continuar ou iniciar a aventura.
	if stage_data.number in [3,4,5,6,7,8,9]:
		_restart_stage()
		return
	if stage_data.number==2:
		if test_run:
			_restart_stage()
			return
		_reset_f02_items()
	_load_game()
	title_active = true
	if get_tree().has_meta("ca_return_to_selector"):
		get_tree().remove_meta("ca_return_to_selector")
		phase_selector_open = true
	queue_redraw()

# Presentation-only audio updates, even while the manual pause menu is open.
func _f07_music_cue() -> String:
	var continuous := audio_director.f07_preferred("f07_baddy","")
	if not continuous.is_empty():
		return continuous
	if lever_states.size()!=3:
		return "street"
	if lever_states[2]:
		if f07_chase_clock>=F07.CHASE_DURATION:
			return audio_director.f07_preferred("f07_fuga","")
		return audio_director.f07_preferred("f07_perseguicao","mischief")
	if lever_states[1]:
		return audio_director.f07_preferred("f07_resgate","street")
	return audio_director.f07_preferred("f07_suspense","" if hero_pos.y>382.0 else "street")

func _process(delta: float) -> void:
	var cue: String = "street"
	if title_active or game_over:
		cue = "menu"
	elif stage_complete:
		cue = "victory"
		if stage_data.number==7:
			var continuous := audio_director.f07_preferred("f07_baddy","")
			cue = continuous if not continuous.is_empty() else audio_director.f07_preferred("f07_fuga","victory")
	elif stage_data.number==7:
		cue=_f07_music_cue()
	elif not story_active and (hero_pos.x >= 2040.0 and hero_pos.x < 2650.0 or hero_pos.x >= 3320.0 and hero_pos.x < 4530.0):
		cue = "mischief"
	var in_stage: bool = not title_active and not stage_complete and not game_over
	var f02_play: bool=stage_data.number==2 and in_stage and not stage_loading and not story_active and not pause_menu_open
	if f02_play:
		cue=F02Sound.music_cue(F02Sound.sector(hero_pos.x,f02_sound.sector_index))
	# Tutorial-only optional master, continuous across sections.
	if in_stage and stage_data.number==1:
		cue=audio_director.f01_preferred(cue)
	f02_sound.mix(delta,hero_pos.x,f02_play and sound_enabled,float(audio_director.levels["ambience"]))
	audio_director.mix(delta,cue,in_stage and stage_data.number!=2,pause_menu_open or story_active,sound_enabled)
	for key in sfx_players:
		var player: AudioStreamPlayer = sfx_players[key] as AudioStreamPlayer
		if player != null:
			player.volume_db = AudioDirector.db(float(audio_director.levels["sfx"])*0.28 if sound_enabled else 0.0)
	if not in_stage or pause_menu_open or story_active or _defeat_active() or _get_up_active() or _hammer_special_active():
		audio_step_clock = 0.0
		audio_was_swinging = swinging
		return
	if swinging and not audio_was_swinging:
		_play_sfx("rope")
	audio_was_swinging = swinging
	audio_step_clock = maxf(0.0,audio_step_clock-delta)
	if grounded and not climbing and not swinging and absf(horizontal_velocity)>75.0 and audio_step_clock<=0.0:
		if stage_data.number==2:
			var wood: Array[Rect2]=crates.duplicate()
			wood.append_array(_f02_solid_barrels())
			wood.append_array(_f02_live_decks())
			_play_sfx(F02Sound.material(hero_pos,ground_segments,raised_platforms,moving_platform_rects,wood))
		else:
			_play_sfx("step_wood" if hero_pos.y < stage_data.FLOOR_Y-8.0 else "step_street")
		audio_step_clock = 0.17 if running else (0.34 if crawling else 0.25)

func _physics_process(delta: float) -> void:
	if stage_loading:
		queue_redraw()
		return
	if title_active:
		title_clock += delta
		if animation_lab_open:
			animation_lab.tick(delta)
		queue_redraw()
		return
	if save_dirty:
		save_delay -= delta
		if save_delay <= 0.0:
			_save_game()
	save_notice_time = maxf(0.0, save_notice_time - delta)
	if story_active:
		story_age += delta
		story_page_age += delta
		story_input_guard = maxf(0.0,story_input_guard-delta)
		jump_requested = false
		queue_redraw()
		return
	if pause_menu_open:
		queue_redraw()
		return
	# Victory presentation must not increase the recorded play time.
	if stage_complete or game_over:
		finish_clock += delta
		animation_time += delta
		if finish_clock >= 0.35 and (Input.is_action_just_pressed("ui_accept") or jump_requested):
			if not _request_campaign_advance():
				_restart_stage()
		jump_requested = false
		queue_redraw()
		return
	# O especial possui um relogio proprio. Nenhum relogio da fase avanca.
	if _hammer_special_active():
		_update_hammer_special(delta)
		return
	if hitstop_time > 0.0:
		hitstop_time = maxf(0.0, hitstop_time - delta)
		queue_redraw()
		return
	if _defeat_active():
		_update_defeat(delta)
		return
	if _get_up_active():
		_update_get_up(delta)
		return
	feedback.tick(delta)
	if stage_data.number==2:
		_tick_f02_decks(delta)
	if stage_data.number==7:
		_tick_f07_tiles(delta)
	impulse_visual_time = maxf(0.0, impulse_visual_time - delta)
	impulse_protect_time = maxf(0.0, impulse_protect_time - delta)
	stage_elapsed += delta
	if stage_data.number==7 and lever_states.size()==3 and lever_states[2]:
		var before := f07_chase_clock
		var limit := F07.chase_limit(hero_pos)
		var step := delta*(1.75 if hero_pos.x>=4040.0 and hero_pos.y<=135.0 else 1.0)
		f07_chase_clock=maxf(before,minf(limit,before+step))
		if before<F07.CHASE_DURATION and f07_chase_clock>=F07.CHASE_DURATION:
			feedback.burst(F07.villain_position(F07.CHASE_DURATION)-Vector2(0,110),"land","TRIPA SECA FUGIU PARA O BAIRRO!")
	if stage_data.number==6 and lever_states.size()==4 and lever_states[2] and f06_test_elapsed<F06.TEST_DURATION:
		var before := f06_test_elapsed
		f06_test_elapsed=minf(F06.TEST_DURATION,f06_test_elapsed+delta)
		if before<1.3 and f06_test_elapsed>=1.3:
			feedback.burst(F06.CAR_START+Vector2(104,-60),"land","FOM! FOM!")
			_play_sfx("horn")
		if f06_test_elapsed>=F06.TEST_DURATION:
			feedback.burst(F06.lever_gate().get_center()-Vector2(0,40),"checkpoint","TESTE CONCLUÍDO")
			_play_sfx("checkpoint")
	scene_ambience_clock += delta
	stage_banner_timer = maxf(0.0, stage_banner_timer - delta)
	act_banner_timer = maxf(0.0, act_banner_timer - delta)
	_update_stage_act()
	push_animation_timer = maxf(0.0, push_animation_timer - delta)
	if strong_knockback_active:
		hurt_animation_timer = AnimCatalog.throw_remaining(hurt_animation_timer, delta)
	else:
		hurt_animation_timer = maxf(0.0, hurt_animation_timer - delta)
	var previous_ability_time := ability_animation_timer
	ability_animation_timer = maxf(0.0, ability_animation_timer - delta)
	if ability_animation_state in ["lever_pull","lever_push"] and AnimCatalog.lever_contact_crossed(previous_ability_time,ability_animation_timer):
		_commit_lever_pull()
	if ability_animation_state=="valve_turn" and AnimCatalog.valve_contact_crossed(previous_ability_time,ability_animation_timer):
		_commit_valve_turn()
	if ability_animation_state=="button_press" and AnimCatalog.button_contact_crossed(previous_ability_time,ability_animation_timer,button_press_short):
		_commit_button_press()
	if ability_animation_state == "horn" and not stage_complete and not game_over and AnimCatalog.horn_press_crossed(previous_ability_time, ability_animation_timer):
		_resolve_horn_press()
	if ability_animation_state == "eat_sandwich" and not stage_complete and not game_over and AnimCatalog.sandwich_bite_crossed(previous_ability_time, ability_animation_timer):
		_resolve_sandwich_bite()
	run_start_timer = maxf(0.0, run_start_timer - delta)
	run_stop_timer = maxf(0.0, run_stop_timer - delta)
	if ability_animation_timer <= 0.0:
		valve_turn_index=-1
		if ability_animation_state == "nano" and previous_ability_time > 0.0 and not stage_complete and not game_over:
			_activate_nanicolina()
		ability_animation_state = ""
	camera_shake_time = maxf(0.0, camera_shake_time - delta)
	camera_shake_strength = move_toward(camera_shake_strength, 0.0, CAMERA_SHAKE_DECAY * delta)
	var previous_foot_y: float = hero_pos.y
	var previous_ledge_position: Vector2 = hero_pos
	for i in range(break_effects.size()):
		break_effects[i] = maxf(0.0, break_effects[i] - delta)
	_update_nano_timer(delta)
	hammer_cooldown = maxf(0.0, hammer_cooldown - delta)
	_tick_combat(delta)
	horn_cooldown = maxf(0.0, horn_cooldown - delta)
	horn_effect_time = maxf(0.0, horn_effect_time - delta)
	hurt_grace = maxf(0.0, hurt_grace - delta)
	coyote_timer = maxf(0.0, coyote_timer - delta)
	jump_buffer_timer = maxf(0.0, jump_buffer_timer - delta)
	var previous_hazard_clock: float = hazard_clock
	hazard_clock += delta
	_advance_moving_platforms(delta)
	if stage_data.number==2:
		_tick_f02_falls(delta)
		_update_f02_foley(previous_hazard_clock,hazard_clock)
	_update_enemy_patrols(delta)
	if _defeat_active() or game_over:
		queue_redraw()
		return
	swim_reentry=maxf(0.0,swim_reentry-delta)
	if _handle_swim(delta):
		checkpoint_love_state=CheckpointLove.advance(checkpoint_love_state,-1,false,delta)
		_update_level_progress()
		_update_camera(delta)
		queue_redraw()
		return
	rope_regrab_delay = maxf(0.0, rope_regrab_delay - delta)
	ledge_cooldown = maxf(0.0, ledge_cooldown - delta)
	# Depois de soltar, so libera a mesma borda quando o heroi se afasta.
	if ledge_blocked_edge.x > -900.0:
		if grounded or absf(hero_pos.x - ledge_blocked_edge.x) > LEDGE_GRAB_X_TOLERANCE + LEDGE_HANG_SIDE_OFFSET + 12.0 or hero_pos.y > ledge_blocked_edge.y + LEDGE_HANG_DEPTH + 35.0:
			ledge_blocked_edge = Vector2(-1000.0, -1000.0)
	if ledge_hanging or ledge_climbing:
		checkpoint_love_state = CheckpointLove.advance(checkpoint_love_state, -1, false, delta)
		_handle_ledge(delta)
		if not _check_threat_collisions(previous_foot_y, delta):
			_update_level_progress()
		_update_camera(delta)
		queue_redraw()
		return
	if hurt_animation_timer <= 0.0 and not _ability_pose_locked() and _handle_rope(delta):
		checkpoint_love_state = CheckpointLove.advance(checkpoint_love_state, -1, false, delta)
		if not _check_threat_collisions(previous_foot_y, delta):
			_update_level_progress()
		_update_camera(delta)
		queue_redraw()
		return
	if hurt_animation_timer <= 0.0 and not _ability_pose_locked() and _handle_ladder(delta):
		checkpoint_love_state = CheckpointLove.advance(checkpoint_love_state, -1, false, delta)
		if not _check_threat_collisions(previous_foot_y, delta):
			_update_level_progress()
		_update_camera(delta)
		queue_redraw()
		return
	var axis := Input.get_axis("ui_left", "ui_right")
	if absf(axis) < 0.1:
		axis = move_axis
	if absf(axis) < 0.1:
		axis = gamepad_move_axis
	if checkpoint_auto_remaining>0.0:
		if not grounded or hurt_animation_timer>0.0 or _ability_pose_locked() or hammer_swing_time>0.0 or jump_requested or Input.is_action_just_pressed("ui_accept") or (checkpoint_auto_remaining<0.38 and absf(axis)>0.1):
			checkpoint_auto_remaining=0.0
			checkpoint_love_state["remaining"]=0.0
		else:
			axis=0.0
			horizontal_velocity=0.0
	if _ability_pose_locked() or hurt_animation_timer > 0.0:
		axis = 0.0
	var direction := 0
	if absf(axis) > 0.1:
		direction = 1 if axis > 0.0 else -1
		if hammer_swing_time <= 0.0:
			facing = direction
	# Agachamento continua normal; a Nanicolina substitui a altura de colisao.
	var wants_crouch := crouch_held or gamepad_vertical_axis > 0.55 or (Input.is_action_pressed("ui_down") and _ladder_near(hero_pos.x, hero_pos.y).size.x == 0.0)
	is_crouching = grounded and not _nano_active() and not _ability_pose_locked() and (wants_crouch or _under_low_beam(hero_pos.x, hero_pos.y))
	# Mantem o agachamento original parado; entra no ciclo ao deslocar.
	# Uma vez engatinhando, fica baixo ate sair da passagem e soltar o comando.
	if not is_crouching or not hero_animation_textures.has("crawl"):
		crawling = false
		crawl_distance = 0.0
	elif crouch_amount >= 1.0 and direction != 0 and hurt_animation_timer <= 0.0:
		crawling = true
	if direction == 0 or direction != run_direction or not grounded or is_crouching:
		run_hold_time = 0.0
		if (direction != 0 and direction != run_direction) or not grounded or is_crouching:
			was_running_last_frame = false
			run_start_timer = 0.0
	else:
		run_hold_time += delta
	run_direction = direction
	running = direction != 0 and grounded and not is_crouching and not _nano_active() and (run_hold_time >= RUN_DELAY or run_touch_id != -1 or desktop_run_held or gamepad_run_held) and run_texture != null
	if running and not was_running_last_frame:
		run_start_timer = RUN_START_HOLD
		run_stop_timer = 0.0
	elif AnimCatalog.should_start_run_stop(was_running_last_frame, running, grounded, direction, is_crouching, _nano_active()):
		run_stop_timer = RUN_STOP_HOLD
		run_start_timer = 0.0
	if direction != 0 or not grounded or is_crouching or _nano_active():
		run_stop_timer = 0.0
	was_running_last_frame = running
	var move_speed := NANO_SPEED if _nano_active() else (CROUCH_SPEED if is_crouching else (RUN_SPEED if running else SPEED))
	var target_velocity_x: float = axis * move_speed
	if is_crouching and not crawling and hero_animation_textures.has("crawl"):
		target_velocity_x = 0.0
	if hammer_swing_time > 0.0:
		target_velocity_x *= 0.42 if hammer_tool_swinging else 0.72
	if grounded:
		var ground_rate: float = GROUND_ACCEL if absf(axis) > 0.1 else GROUND_DECEL
		horizontal_velocity = move_toward(horizontal_velocity, target_velocity_x, ground_rate * delta)
	else:
		horizontal_velocity = move_toward(horizontal_velocity, target_velocity_x, AIR_ACCEL * delta)
	var travel := horizontal_velocity * delta
	if not grounded and absf(rope_release_vx) > 0.1:
		# Preserva a velocidade do pendulo depois do salto; o joystick so faz
		# uma correcao leve na trajetoria, em vez de apagar o impulso.
		horizontal_velocity = rope_release_vx + axis * ROPE_AIR_STEERING
		travel = horizontal_velocity * delta
		rope_release_vx = move_toward(rope_release_vx, 0.0, ROPE_AIR_MOMENTUM_DRAG * delta)
	elif grounded:
		rope_release_vx = 0.0
	if absf(damage_knockback_vx) > 0.1:
		# Um golpe recua o heroi por pouco tempo; depois o joystick retoma.
		travel = damage_knockback_vx * delta
		var recoil_drag := AnimCatalog.THROW_DRAG if strong_knockback_active else 600.0
		damage_knockback_vx = move_toward(damage_knockback_vx, 0.0, recoil_drag * delta)
	# O contato e reavaliado a cada quadro: soltar ou inverter o comando
	# encerra o esforco imediatamente, sem alterar as colisoes existentes.
	push_animation_timer = 0.0
	var push_direction := direction if AnimCatalog.can_show_push(grounded, direction, travel, is_crouching, _nano_active(), hammer_swing_time > 0.0 or hurt_animation_timer > 0.0 or ability_animation_timer > 0.0) else 0
	var crawl_previous_x := hero_pos.x
	hero_pos.x = _move_x_with_crates(travel, push_direction)
	hero_gait_travel = hero_pos.x-crawl_previous_x
	if crawling:
		crawl_distance = AnimCatalog.crawl_advance(crawl_distance, hero_pos.x - crawl_previous_x)

	var was_grounded := grounded
	# Plataforma responsiva no celular: o comando de pulo fica memorizado por
	# alguns milissegundos e ainda funciona logo depois de sair da borda.
	var jump_pressed := hurt_animation_timer <= 0.0 and not _ability_pose_locked() and (Input.is_action_just_pressed("ui_accept") or jump_requested)
	if _ability_pose_locked() or hurt_animation_timer > 0.0:
		jump_buffer_timer = 0.0
	if jump_pressed:
		jump_buffer_timer = JUMP_BUFFER_TIME
		buffered_short_jump = false
	jump_requested = false
	if grounded:
		coyote_timer = COYOTE_TIME
	var is_jumping := jump_buffer_timer > 0.0 and (grounded or coyote_timer > 0.0) and not is_crouching
	if is_jumping:
		feedback.burst(hero_pos + Vector2(0.0, -3.0), "jump")
		_play_sfx("jump")
		grounded = false
		vertical_speed = JUMP_SPEED * (JUMP_CUT_FACTOR if buffered_short_jump else 1.0)
		buffered_short_jump = false
		air_time = 0.0
		landing_timer = 0.0
		jump_buffer_timer = 0.0
		coyote_timer = 0.0
	elif grounded and not _has_support(hero_pos.x, hero_pos.y):
		# Andou além da borda de uma plataforma: começa a cair, mas preserva
		# uma pequena janela de coyote-time para o toque ainda parecer justo.
		grounded = false
		vertical_speed = 0.0

	if Input.is_action_just_released("ui_accept"):
		jump_cut_requested = true
	if jump_cut_requested:
		jump_cut_requested = false
		if jump_buffer_timer > 0.0:
			buffered_short_jump = true
		if impulse_protect_time <= 0.0 and hurt_animation_timer <= 0.0 and not grounded and vertical_speed < -JUMP_CUT_MIN_SPEED:
			vertical_speed *= JUMP_CUT_FACTOR

	var launched_from_pad := false
	if not grounded:
		var last_y := hero_pos.y
		vertical_speed += GRAVITY * delta
		var next_y := last_y + vertical_speed * delta
		if vertical_speed >= 0.0:
			var top_y := _find_landing_surface(last_y, next_y, hero_pos.x)
			if top_y < INF:
				hero_pos.y = top_y
				vertical_speed = 0.0
				grounded = true
				impulse_protect_time = 0.0
				var pad_index := PlatformImpulse.landing_index(impulse_pads, hero_pos.x, last_y, next_y, top_y)
				if pad_index >= 0 and hurt_animation_timer <= 0.0 and not _ability_pose_locked():
					_launch_from_pad(pad_index)
					launched_from_pad = true
			else:
				hero_pos.y = next_y
		else:
			# Solid props and ceilings only. Ordinary decks remain one-way.
			if stage_data.number==2:
				var limited_y := _f02_ceiling_stop(last_y,next_y)
				if limited_y>next_y:
					vertical_speed=0.0
				next_y=limited_y
			hero_pos.y = next_y

	# Captura continua durante salto/queda; pousos normais tem prioridade.
	if not launched_from_pad and _try_grab_ledge(previous_ledge_position, direction):
		checkpoint_love_state = CheckpointLove.advance(checkpoint_love_state, -1, false, delta)
		feedback.burst(ledge_edge, "ledge")
		if not _check_threat_collisions(previous_foot_y, delta):
			_update_level_progress()
		_update_camera(delta)
		queue_redraw()
		return

	if grounded:
		if was_grounded and not is_crouching:
			feedback.footstep(hero_pos, horizontal_velocity, delta)
		air_attack_used = false
		if not was_grounded:
			if strong_knockback_active:
				strong_knockback_active = false
				hurt_animation_timer = 0.0
				damage_knockback_vx = 0.0
				_add_camera_shake(2.5, 0.12)
			landing_timer = LAND_DURATION
			feedback.burst(hero_pos + Vector2(0.0, -2.0), "land")
			_play_sfx("land")
		else:
			landing_timer = maxf(0.0, landing_timer - delta)
	else:
		air_time += delta

	# Cair num vao consome uma vida (sem apagar o checkpoint ou medalhas).
	if hero_pos.y > _stage_fall_limit():
		_lose_life(true)
		queue_redraw()
		return

	if _check_threat_collisions(previous_foot_y, delta):
		queue_redraw()
		return
	_update_level_progress()
	if stage_complete:
		queue_redraw()
		return

	_update_crouch_visuals(delta)
	var desired := "idle"
	if hammer_swing_time > 0.0 and combat_attack_state == "air_attack":
		desired = "air_attack"
	elif hurt_animation_timer > 0.0:
		desired = "knockback" if strong_knockback_active else "hurt"
	elif _nano_shrinking() and hero_animation_textures.has("nano_shrink"):
		desired = "nano_shrink"
	elif _nano_growing() and hero_animation_textures.has("nano_grow"):
		desired = "nano_grow"
	elif ability_animation_timer > 0.0 and not ability_animation_state.is_empty():
		desired = ability_animation_state
	elif push_animation_timer > 0.0 and grounded:
		desired = "push"
	elif not grounded:
		if vertical_speed >= 70.0 and hero_animation_textures.has("land_approach") and _landing_approach_distance() <= LAND_APPROACH_DISTANCE:
			desired = "land_approach"
		else:
			desired = "fall" if vertical_speed >= 70.0 else "jump"
	elif crawling and grounded and is_crouching:
		desired = "crawl"
	elif is_crouching or (grounded and crouch_amount > 0.0):
		desired = "crouch"
	elif landing_timer > 0.0:
		desired = "land"
	elif run_start_timer > 0.0 and running:
		desired = "run_start"
	elif run_stop_timer > 0.0 and not running and direction == 0:
		desired = "run_stop"
	elif running:
		desired = "run"
	elif absf(horizontal_velocity) > 12.0:
		desired = "walk"

	if HeroMotion.enabled(stage_data.number,art_reference_mode) or (not art_reference_mode and (hero_walk.ready or hero_run_006.ready)):
		# Use actual player travel after collisions, excluding moving-floor carry.
		# Keep phase through walk/run and their dedicated start/stop transitions.
		desired=HeroMotion.stopped_pose(desired,hero_gait_travel)
		if hero_start_007.ready and hero_run_006.ready and desired=="run" and current_animation=="run_start":
			# Final transition pose is airborne; continue on the first running contact.
			hero_gait_phase=0.0
		elif hero_run_006.ready and desired in ["run","run_start"]:
			hero_gait_phase=HeroRun006.advance(hero_gait_phase,hero_gait_travel,nano_body_scale)
		elif hero_run.ready and desired in ["run","run_start"]:
			hero_gait_phase=HeroRun.advance(hero_gait_phase,hero_gait_travel,nano_body_scale)
		elif hero_walk.ready and desired=="walk":
			hero_gait_phase=HeroWalk.advance(hero_gait_phase,hero_gait_travel,nano_body_scale)
		elif HeroMotion.gait(desired):
			hero_gait_phase=HeroMotion.advance(hero_gait_phase,hero_gait_travel,desired,nano_body_scale)
		elif desired=="run_start":
			hero_gait_phase=HeroMotion.advance(hero_gait_phase,hero_gait_travel,"run",nano_body_scale)
		elif desired=="run_stop":
			hero_gait_phase=HeroMotion.advance(hero_gait_phase,hero_gait_travel,"walk",nano_body_scale)
	_update_checkpoint_love(delta, direction, desired)
	if desired != current_animation:
		current_animation = desired
		animation_time = 0.0
	else:
		var animation_rate := 1.0
		if desired == "walk":
			animation_rate = clampf(absf(horizontal_velocity) / SPEED, 0.35, 1.15)
		elif desired == "run":
			animation_rate = clampf(absf(horizontal_velocity) / RUN_SPEED, 0.55, 1.15)
		animation_time += delta * animation_rate

	# A camera agora usa o mesmo seguimento em todos os modos.
	_update_camera(delta)
	queue_redraw()



func _update_stage_act() -> void:
	if stage_sections.is_empty():
		return
	var next_index := 0
	for i in range(stage_sections.size()):
		if hero_pos.x >= float(stage_sections[i].get("x", 0.0)):
			next_index = i
		else:
			break
	if next_index == active_act_index:
		return
	active_act_index = next_index
	if stage_data.number==2:
		if f02_act_seen.size()!=stage_sections.size():
			f02_act_seen.resize(stage_sections.size())
			f02_act_seen.fill(false)
		if f02_act_seen[next_index]:
			return
		f02_act_seen[next_index]=true
	act_banner_timer = ACT_BANNER_DURATION

func _draw_act_banner() -> void:
	if act_banner_timer <= 0.0 or active_act_index < 0 or active_act_index >= stage_sections.size():
		return
	var act: Dictionary = stage_sections[active_act_index]
	var elapsed := ACT_BANNER_DURATION - act_banner_timer
	var fade_in := clampf(elapsed / 0.22, 0.0, 1.0)
	var fade_out := clampf(act_banner_timer / 0.38, 0.0, 1.0)
	var alpha := minf(fade_in, fade_out)
	var title := String(act.get("title", "ATO"))
	var subtitle := String(act.get("subtitle", ""))
	var font := ThemeDB.fallback_font
	var width := maxf(224.0, font.get_string_size(subtitle, HORIZONTAL_ALIGNMENT_LEFT, -1, 14).x + 38.0)
	var left := (SCREEN_WIDTH - width) * 0.5
	draw_rect(Rect2(left + 2.0, 74.0, width, 44.0), Color(0.02, 0.02, 0.04, alpha * 0.55))
	draw_rect(Rect2(left, 72.0, width, 44.0), Color(0.08, 0.065, 0.105, alpha * 0.92))
	draw_rect(Rect2(left, 72.0, width, 1.0), Color(0.78, 0.59, 0.39, alpha * 0.85))
	draw_rect(Rect2(left, 72.0, 3.0, 44.0), Color(0.86, 0.58, 0.30, alpha))
	draw_string(font, Vector2(left + 16.0, 89.0), title, HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color(0.91, 0.72, 0.49, alpha))
	draw_string(font, Vector2(left + 16.0, 107.0), subtitle, HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color(1.0, 0.93, 0.84, alpha))

func _add_camera_shake(strength: float, duration: float = 0.18) -> void:
	camera_shake_strength = maxf(camera_shake_strength, strength)
	camera_shake_time = maxf(camera_shake_time, duration)

func _camera_shake_offset() -> Vector2:
	if camera_shake_time <= 0.0 or camera_shake_strength <= 0.01:
		return Vector2.ZERO
	var shake_clock := hammer_special_elapsed if _hammer_special_active() else scene_ambience_clock
	var x := sin(shake_clock * 79.0) * camera_shake_strength
	var y := cos(shake_clock * 103.0) * camera_shake_strength * 0.55
	return Vector2(x, y)

func _setup_sfx() -> void:
	# Dez efeitos 16-bit originais; players independentes permitem sons simultaneos.
	for name in ["jump", "land", "hurt", "hammer", "horn", "pickup", "checkpoint", "lever", "nano", "enemy"]:
		var path: String = "res://assets/sfx/%s.wav" % name
		if not ResourceLoader.exists(path):
			continue
		var audio: AudioStream = load(path) as AudioStream
		if audio == null:
			continue
		var player := AudioStreamPlayer.new()
		player.stream = audio
		player.volume_db = -11.0
		add_child(player)
		sfx_players[name] = player
	# Assovio original sintetizado, sem depender de arquivo externo.
	var whistle := AudioStreamWAV.new()
	whistle.format = AudioStreamWAV.FORMAT_16_BITS
	whistle.mix_rate = 22050
	whistle.stereo = false
	var samples := 7056
	var pcm := PackedByteArray()
	pcm.resize(samples * 2)
	var phase := 0.0
	for i in range(samples):
		var time := float(i) / 22050.0
		var frequency := 1550.0 + 650.0 * sin(PI * clampf(time / 0.32, 0.0, 1.0))
		phase += TAU * frequency / 22050.0
		var envelope := minf(1.0, time / 0.018) * minf(1.0, (0.32 - time) / 0.05)
		pcm.encode_s16(i * 2, int(sin(phase) * envelope * 10000.0))
	whistle.data = pcm
	# Four short original mechanical sounds; reuse the standard SFX volume/mute.
	for name in F02Living.SFX:
		var studio_player := AudioStreamPlayer.new()
		studio_player.stream=F02Living.sound(String(name))
		studio_player.volume_db=-16.0
		add_child(studio_player)
		sfx_players[name]=studio_player
	for name in F02Sound.EFFECTS:
		var effect_player:=AudioStreamPlayer.new()
		effect_player.stream=F02Sound.effect(String(name))
		effect_player.volume_db=-16.0
		add_child(effect_player)
		sfx_players[name]=effect_player
	var whistle_player := AudioStreamPlayer.new()
	whistle_player.stream = whistle
	whistle_player.volume_db = -12.0
	add_child(whistle_player)
	sfx_players["hammer_whistle"] = whistle_player
	for name in ["spring","step_wood","step_street","rope"]:
		var stream := AudioDirector.read_stream(AudioDirector.ROOT+String(name)+".wav",false)
		if stream == null:
			continue
		var player := AudioStreamPlayer.new()
		player.stream = stream
		player.volume_db = -11.0
		add_child(player)
		sfx_players[name] = player

func _play_sfx(name: String) -> void:
	if not sound_enabled or float(audio_director.levels["sfx"])<=0.0 or not sfx_players.has(name):
		return
	var player: AudioStreamPlayer = sfx_players[name] as AudioStreamPlayer
	if player != null:
		player.play()

func _active_duel_enemy_index() -> int:
	for i in range(enemy_positions.size()):
		if not enemy_active[i] or not _is_demo_villain(i):
			continue
		if i >= enemy_engaged.size() or not enemy_engaged[i]:
			continue
		if absf(hero_pos.y - enemy_positions[i].y) > 62.0:
			continue
		# A camera de duelo entra somente quando o confronto esta realmente
		# proximo. Isso evita a sensacao de camera "presa" ao avistar o Tripa.
		if absf(hero_pos.x - enemy_positions[i].x) <= 175.0:
			return i
	return -1

func _stage_fall_limit() -> float:
	return 675.0 if stage_data.number in [3,4,5,6,7,8,9] else (F02Vertical.fall_limit(hero_pos.x) if stage_data.number==2 else 435.0)

func _update_camera(_delta: float) -> void:
	# X acompanha cada passo; Y tem uma transicao suave para revelar as
	# plataformas altas sem tirar o piso da vista durante saltos pequenos.
	camera_x = AnimCatalog.centered_camera_x(hero_pos.x, SCREEN_WIDTH, stage_data.WORLD_WIDTH)
	if stage_data.number in [8,9]:
		camera_x=clampf(camera_x,0.0,stage_data.WORLD_WIDTH-SCREEN_WIDTH)
	var framing_y: float = hero_pos.y
	# As transicoes da escada desenham a arte ancorada na borda, nao nos pes.
	if climbing and (ladder_enter_elapsed >= 0.0 or ladder_exit_elapsed >= 0.0):
		framing_y = minf(framing_y, climb_ladder.position.y)
	camera_y = AnimCatalog.vertical_camera_y(framing_y, 360.0)
	if swimming:camera_y=clampf(hero_pos.y-300.0,0.0,64.0)
	if stage_data.number==2:
		camera_y=F02Vertical.camera_offset(hero_pos.x,hero_pos.y,camera_y)
	elif stage_data.number in [3,4,5,6,7,8,9]:
		camera_y=_test_layout().camera_y(hero_pos.y)

# Safe optional practice tank beneath the second rope. Dry geometry unchanged.
func _handle_swim(delta: float) -> bool:
	if stage_data.number!=1 or game_over or stage_complete:
		swimming=false
		return false
	if not swimming:
		if not hero_animation_textures.has("swim") or not Recovered.swim_entry(hero_pos,stage_data.number,grounded,swinging,climbing,swim_reentry) or ledge_hanging or ledge_climbing or _ability_pose_locked():
			return false
		swimming=true
		swim_phase=0.0
		hero_pos.y=Recovered.clamp_swim(hero_pos).y
		horizontal_velocity=clampf(horizontal_velocity,-Recovered.SWIM_SPEED,Recovered.SWIM_SPEED)
		vertical_speed=0.0
		air_time=0.0
		grounded=false
		is_crouching=false
		crawling=false
		running=false
		landing_timer=0.0
		hammer_swing_time=0.0
		combat_hit_pending=false
		combat_attack_state=""
		combat_input_lock=0.0
		combat_input_buffer=0.0
		combat_combo_queue=0
		combo_timer=0.0
		hammer_tool_swinging=false
		feedback.burst(hero_pos-Vector2(0,14),"land")
	var dx:=Input.get_axis("ui_left","ui_right")
	if absf(dx)<0.1:dx=move_axis
	if absf(dx)<0.1:dx=gamepad_move_axis
	var dy:=Input.get_axis("ui_up","ui_down")
	if absf(dy)<0.1:dy=gamepad_vertical_axis
	if joystick_touch_id!=-1 and absf(joystick_offset.y)>JOYSTICK_DEADZONE:
		dy=clampf(joystick_offset.y/JOYSTICK_RADIUS,-1.0,1.0)
	var wants_jump:=jump_requested or Input.is_action_just_pressed("ui_accept")
	jump_requested=false
	if wants_jump and Recovered.can_surface_jump(hero_pos):
		swimming=false
		swim_reentry=0.25
		vertical_speed=Recovered.SWIM_EXIT_SPEED
		air_time=0.0
		air_attack_used=false
		grounded=false
		current_animation="jump"
		animation_time=0.0
		return true
	var prior:=hero_pos
	horizontal_velocity=move_toward(horizontal_velocity,dx*Recovered.SWIM_SPEED,520.0*delta)
	var target_vy:=dy*Recovered.SWIM_VERTICAL_SPEED if absf(dy)>0.12 else -30.0
	if wants_jump:target_vy=-Recovered.SWIM_VERTICAL_SPEED
	vertical_speed=move_toward(vertical_speed,target_vy,420.0*delta)
	var bounded:=Recovered.clamp_swim(hero_pos+Vector2(horizontal_velocity,vertical_speed)*delta)
	# If entering alongside the bank, ease into the horizontal body clearance instead of snapping.
	hero_pos.x=move_toward(prior.x,bounded.x,Recovered.SWIM_SPEED*delta)
	hero_pos.y=bounded.y
	if absf(dx)>0.1:facing=1 if dx>0 else -1
	var travel:=hero_pos.distance_to(prior)
	swim_phase=Recovered.swim_phase(swim_phase,travel)
	current_animation="swim"
	animation_time+=delta
	return true

func _rope_near(x: float, y: float) -> Vector3:
	# Colisao real com o corpo: pode agarrar no meio da corda ou na ponta.
	var hero_top := y - STAND_HEIGHT
	for rope in ropes:
		var rope_bottom := rope.y + rope.z
		if absf(x - rope.x) <= ROPE_GRAB_DISTANCE and hero_top <= rope_bottom + 6.0 and y >= rope.y - 4.0:
			return rope
	return Vector3.ZERO

func _handle_rope(delta: float) -> bool:
	if not swinging:
		# Uma plataforma movel e uma rota valida, nao uma armadilha de captura.
		if grounded:
			for platform in moving_platform_rects:
				if _on_surface(hero_pos.x, hero_pos.y, platform):
					return false
		var nearby := _rope_near(hero_pos.x, hero_pos.y)
		# Ao soltar, o Chapolin deve se afastar antes de agarrar a mesma corda.
		if rope_blocked_anchor_x >= 0.0 and (nearby.z <= 0.0 or absf(nearby.x - rope_blocked_anchor_x) > 1.0):
			rope_blocked_anchor_x = -1.0
		if rope_regrab_delay > 0.0 or climbing or nearby.z <= 0.0 or rope_blocked_anchor_x >= 0.0:
			return false
		# Escadas continuam com prioridade se o Chapolin tocar nos dois objetos.
		if _ladder_near(hero_pos.x, hero_pos.y).size.x > 0.0:
			return false
		# Reject a grab that would snap the body into a solid prop.
		if stage_data.number==2:
			var initial_grip := clampf(hero_pos.y-ROPE_FOOT_OFFSET-nearby.y,ROPE_MIN_GRIP,nearby.z)
			var initial_angle := clampf((hero_pos.x-nearby.x)/maxf(initial_grip,1.0),-0.30,0.30)
			var initial_feet := Vector2(nearby.x,nearby.y)+Vector2(sin(initial_angle),cos(initial_angle))*initial_grip+Vector2(0,ROPE_FOOT_OFFSET)
			if not _f02_body_path_clear(hero_pos,initial_feet,_hero_collision_height(),_hero_collision_half_width()):
				return false
		# Agarra automaticamente; dispensa apertar CIMA.
		swinging = true
		horizontal_velocity = 0.0
		jump_buffer_timer = 0.0
		coyote_timer = 0.0
		rope_anchor = Vector2(nearby.x, nearby.y)
		rope_length = nearby.z
		rope_grip_distance = clampf(hero_pos.y - ROPE_FOOT_OFFSET - nearby.y, ROPE_MIN_GRIP, rope_length)
		rope_angle = clampf((hero_pos.x - nearby.x) / maxf(rope_grip_distance, 1.0), -0.30, 0.30)
		rope_angular_velocity = 0.0
		rope_release_vx = 0.0
		grounded = false
		climbing = false
		running = false
		is_crouching = false
		_reset_crouch_visuals()
		vertical_speed = 0.0
		run_hold_time = 0.0
		landing_timer = 0.0

	if Input.is_action_just_pressed("ui_accept") or jump_requested:
		# A velocidade real de soltura e tangente ao circulo descrito pela
		# pegada. Transfere tanto o componente horizontal quanto o vertical.
		var tangent := Vector2(cos(rope_angle), -sin(rope_angle))
		var tangential_speed := rope_angular_velocity * rope_grip_distance
		var launch_velocity := tangent * tangential_speed * ROPE_LAUNCH_MULTIPLIER
		swinging = false
		rope_blocked_anchor_x = rope_anchor.x
		rope_regrab_delay = 0.85
		rope_release_vx = clampf(launch_velocity.x, -ROPE_LAUNCH_MAX_SPEED, ROPE_LAUNCH_MAX_SPEED)
		# O botao PULO acrescenta impulso para cima mesmo no ponto mais baixo.
		vertical_speed = maxf(-390.0, minf(-125.0, launch_velocity.y - ROPE_LAUNCH_UPWARD_BOOST))
		grounded = false
		air_time = 0.0
		jump_requested = false
		_update_climb_visuals(delta, "jump")
		return true

	var prior_grip := rope_grip_distance
	var prior_angle := rope_angle
	# Joystick vertical desloca as maos ao longo de toda a corda.
	# Diagonais permitem escalar enquanto o corpo balanca.
	var climb_axis := Input.get_axis("ui_up", "ui_down")
	if absf(climb_axis) < 0.1 and absf(gamepad_vertical_axis) > 0.35:
		climb_axis = gamepad_vertical_axis
	if joystick_touch_id != -1 and absf(joystick_offset.y) > JOYSTICK_DEADZONE:
		climb_axis = clampf(joystick_offset.y / JOYSTICK_RADIUS, -1.0, 1.0)
	rope_grip_distance = clampf(rope_grip_distance + climb_axis * ROPE_CLIMB_SPEED * delta, ROPE_MIN_GRIP, rope_length)

	var axis := Input.get_axis("ui_left", "ui_right")
	if absf(axis) < 0.1:
		axis = move_axis
	if absf(axis) < 0.1:
		axis = gamepad_move_axis
	rope_angular_velocity += (-sin(rope_angle) * 5.0 + axis * ROPE_SWING_ACCEL) * delta
	rope_angular_velocity *= maxf(0.0, 1.0 - 1.1 * delta)
	rope_angle += rope_angular_velocity * delta
	if rope_angle >= ROPE_MAX_ANGLE:
		rope_angle = ROPE_MAX_ANGLE
		rope_angular_velocity = minf(0.0, rope_angular_velocity)
	elif rope_angle <= -ROPE_MAX_ANGLE:
		rope_angle = -ROPE_MAX_ANGLE
		rope_angular_velocity = maxf(0.0, rope_angular_velocity)

	var rope_direction := Vector2(sin(rope_angle), cos(rope_angle))
	var rope_feet := rope_anchor + rope_direction * rope_grip_distance + Vector2(0.0, ROPE_FOOT_OFFSET)
	if stage_data.number==2 and not _f02_body_path_clear(hero_pos,rope_feet,_hero_collision_height(),_hero_collision_half_width()):
		# Keep the grip on the same rope. Stop only the blocked angular/climb
		# step; next input can retreat, or jump to release normally.
		rope_grip_distance=prior_grip
		rope_angle=prior_angle
		rope_angular_velocity=0.0
	else:
		hero_pos=rope_feet
	hero_pos.x = clampf(hero_pos.x, HERO_HALF_WIDTH, stage_data.WORLD_WIDTH - HERO_HALF_WIDTH)
	vertical_speed = 0.0
	air_time = 0.0
	if absf(axis) > 0.1:
		facing = 1 if axis > 0.0 else -1
	_update_climb_visuals(delta, "rope")
	return true

func _ledge_destination_is_clear(destination: Vector2) -> bool:
	# Nao coloca o Chapolin dentro de uma viga, caixa ou grade.
	var bounds := Rect2(destination.x - HERO_HALF_WIDTH, destination.y - STAND_HEIGHT, HERO_HALF_WIDTH * 2.0, STAND_HEIGHT - 1.0)
	for beam in low_beams + nano_tunnels:
		if bounds.intersects(beam):
			return false
	for block in crates + _f02_solid_barrels() + _f02_scenic_solids():
		if bounds.intersects(block):
			return false
	if not puzzle_gate_open:
		for gate in puzzle_gates:
			if bounds.intersects(gate):
				return false
	if not _lever_gate_open() and bounds.intersects(lever_gate):
		return false
	for i in range(fragile_walls.size()):
		if not fragile_broken[i] and bounds.intersects(fragile_walls[i]):
			return false
	return true

func _ledge_climb_landing(edge: Vector2, side: int) -> Vector2:
	var distance := AnimCatalog.LEDGE_CLIMB_LANDING_X if hero_animation_textures.has("ledge_climb") else HERO_HALF_WIDTH + 6.0
	return edge + Vector2(float(side) * distance, 0.0)

func _ledge_hang_space_clear(position: Vector2) -> bool:
	# Usa o corpo na pose suspensa, sem atravessar caixas, vigas e grades.
	var bounds := Rect2(position.x - HERO_HALF_WIDTH, position.y - LEDGE_HANG_DEPTH, HERO_HALF_WIDTH * 2.0, LEDGE_HANG_DEPTH - 1.0)
	for obstacle in low_beams + nano_tunnels + crates + _f02_solid_barrels() + _f02_scenic_solids():
		if bounds.intersects(obstacle):
			return false
	if not puzzle_gate_open:
		for gate in puzzle_gates:
			if bounds.intersects(gate):
				return false
	if not _lever_gate_open() and bounds.intersects(lever_gate):
		return false
	for i in range(fragile_walls.size()):
		if not fragile_broken[i] and bounds.intersects(fragile_walls[i]):
			return false
	return true

func _try_grab_ledge(previous: Vector2, direction: int) -> bool:
	if hurt_animation_timer > 0.0 or grounded or _ability_pose_locked() or _nano_active() or swinging or climbing or ledge_cooldown > 0.0:
		return false
	var best_score := INF
	var candidate_edge := Vector2.ZERO
	var candidate_side := 0
	var candidates: Array[Vector3] = ledge_grab_points
	if stage_data.number==2:
		candidates=ledge_grab_points.duplicate()
		candidates.append_array(F02Polish.ledge_points(moving_platform_rects,stage_data.WORLD_WIDTH))
	for grip in candidates:
		var edge := Vector2(grip.x, grip.y)
		var side: int = int(grip.z)
		# Intencao: comando em direcao a borda ou inercia na mesma direcao.
		var toward: bool = direction == side or (direction == 0 and facing == side and horizontal_velocity * float(side) > 5.0)
		# On touch release, a falling hero still catches a nearby edge in the direction faced.
		if stage_data.number==2 and not F02Vertical.in_lower_bay(hero_pos.x) and direction==0 and facing==side and vertical_speed>20.0 and absf(hero_pos.x-edge.x)<=22.0 and horizontal_velocity*float(side)>=-1.0:
			toward=true
		if not AnimCatalog.ledge_capture_swept(previous, hero_pos, edge, side, vertical_speed, GRAVITY, toward):
			continue
		var target_x: float = edge.x - float(side) * LEDGE_HANG_SIDE_OFFSET
		# O corpo precisa caber fora do canto e sobre a plataforma.
		if _find_landing_surface(edge.y, edge.y + LEDGE_HANG_DEPTH - 0.1, target_x) < INF:
			continue
		if edge.distance_to(ledge_blocked_edge) < 2.0:
			continue
		var landing := _ledge_climb_landing(edge, side)
		if stage_data.number==2:
			# Never use a rescue grip to cross a locked story gate or a basement wall.
			var safe_x: float = F02Premium.clamp_x(f02_route_gates,film_reels,lever_states,hero_pos.x,landing.x,HERO_HALF_WIDTH)
			safe_x=F02Vertical.clamp_lower_x(hero_pos.x,hero_pos.y,safe_x,HERO_HALF_WIDTH)
			if absf(safe_x-landing.x)>0.1:
				continue
		if not _has_support(landing.x, landing.y) or not _ledge_destination_is_clear(landing):
			continue
		var hanging := Vector2(target_x, edge.y + LEDGE_HANG_DEPTH)
		if not _ledge_hang_space_clear(hanging):
			continue
		var score := hero_pos.distance_squared_to(hanging)
		if score < best_score:
			best_score = score
			candidate_edge = edge
			candidate_side = side
	if candidate_side == 0:
		return false
	var side := candidate_side
	facing = side
	ledge_hanging = true
	ledge_climbing = false
	# A captura interrompe o golpe: nao ha impacto invisivel pendurado.
	hammer_swing_time = 0.0
	hammer_tool_swinging = false
	combat_hit_pending = false
	combat_input_buffer = 0.0
	combat_combo_queue = 0
	combat_input_lock = 0.0
	combo_step = 0
	combo_timer = 0.0
	combo_display_timer = 0.0
	combat_attack_state = ""
	horizontal_velocity = 0.0
	ledge_edge = candidate_edge
	f02_ledge_machine=F02Polish.lift_grip_index(candidate_edge,side,moving_platform_rects) if stage_data.number==2 else -1
	ledge_side = side
	hero_pos = candidate_edge + Vector2(-float(side) * LEDGE_HANG_SIDE_OFFSET, LEDGE_HANG_DEPTH)
	grounded = false
	vertical_speed = 0.0
	rope_release_vx = 0.0
	damage_knockback_vx = 0.0
	running = false
	is_crouching = false
	_reset_crouch_visuals()
	jump_requested = false
	run_hold_time = 0.0
	air_time = 0.0
	_update_climb_visuals(0.0, "ledge")
	return true

func _handle_ledge(delta: float) -> void:
	if ledge_climbing:
		ledge_climb_elapsed = minf(LEDGE_CLIMB_SECONDS, ledge_climb_elapsed + delta)
		var fraction: float = clampf(ledge_climb_elapsed / LEDGE_CLIMB_SECONDS, 0.0, 1.0)
		if hero_animation_textures.has("ledge_climb"):
			hero_pos = ledge_edge + AnimCatalog.ledge_climb_offset(ledge_climb_elapsed, ledge_side)
		else:
			var eased: float = fraction * fraction * (3.0 - 2.0 * fraction)
			hero_pos = ledge_climb_from.lerp(ledge_climb_to, eased)
		horizontal_velocity = 0.0
		vertical_speed = 0.0
		jump_requested = false
		jump_buffer_timer = 0.0
		facing = ledge_side
		if fraction >= 1.0:
			ledge_climbing = false
			f02_ledge_machine=-1
			hero_pos = ledge_climb_to
			grounded = _has_support(hero_pos.x, hero_pos.y)
			vertical_speed = 0.0
			landing_timer = 0.0
			ledge_cooldown = LEDGE_RELEASE_DELAY
			_update_climb_visuals(delta, "idle" if grounded else "fall")
		else:
			_update_climb_visuals(delta, "ledge_climb")
		return

	if not ledge_hanging:
		return
	var up: bool = climb_up_held or Input.is_action_pressed("ui_up") or gamepad_vertical_axis < -0.55
	var down: bool = climb_down_held or Input.is_action_pressed("ui_down") or gamepad_vertical_axis > 0.55
	if up or Input.is_action_just_pressed("ui_accept") or jump_requested:
		var landing := _ledge_climb_landing(ledge_edge, ledge_side)
		jump_requested = false
		if _has_support(landing.x, landing.y) and _ledge_destination_is_clear(landing):
			ledge_hanging = false
			ledge_climbing = true
			ledge_climb_elapsed = 0.0
			ledge_climb_from = hero_pos
			ledge_climb_to = landing
			jump_buffer_timer = 0.0
			_update_climb_visuals(0.0, "ledge_climb")
			_handle_ledge(delta)
			return
	elif down:
		ledge_hanging = false
		ledge_blocked_edge = ledge_edge
		f02_ledge_machine=-1
		ledge_cooldown = LEDGE_RELEASE_DELAY
		vertical_speed = 38.0
		grounded = false
		air_time = 0.0
		_update_climb_visuals(delta, "fall")
		return

	# Permanece imovel na borda sem gastar tempo da corda ou do pulo.
	hero_pos = ledge_edge + Vector2(-float(ledge_side) * LEDGE_HANG_SIDE_OFFSET, LEDGE_HANG_DEPTH)
	grounded = false
	vertical_speed = 0.0
	facing = ledge_side
	_update_climb_visuals(delta, "ledge")

func _lever_gate_open() -> bool:
	if stage_data.number==9:
		return lever_states.size()==3 and lever_states[0] and lever_states[1]
	if stage_data.number==8:
		return lever_states.size()==3 and lever_states[0] and lever_states[1]
	if stage_data.number==6:
		return lever_states.size()==4 and lever_states.count(true)==4 and f06_test_elapsed>=F06.TEST_DURATION
	return lever_states.size() > 0 and lever_states[0]

func _nearby_lever_index() -> int:
	if _hammer_special_active() or _ability_pose_locked():
		return -1
	if pause_menu_open or title_active or story_active or stage_complete or game_over or ledge_hanging or ledge_climbing or swinging or climbing:
		return -1
	for i in range(lever_points.size()):
		if lever_states[i] or (stage_data.number==2 and i>=2) or (stage_data.number==7 and i==0):
			continue
		var lever: Vector3 = lever_points[i]
		var reach_x:=_context_action_range(i).y if _is_panel_station(i) else LEVER_REACH
		if absf(hero_pos.x - lever.x) <= reach_x and absf(hero_pos.y - lever.y) <= LEVER_HEIGHT_REACH:
			return i
	return -1

func _activate_nearby_lever() -> void:
	if _hammer_special_active():
		return
	var index: int = _nearby_lever_index()
	if index < 0:
		return
	_activate_lever_index(index)

# CA16 context control: one readiness contract for both HUD and input.
# No activation from the wrong position and no automatic approach.
func _is_floor_lever(index:int)->bool:
	return stage_data.number in [1,4,5] or (stage_data.number==2 and index in [0,1])

func _context_action_kind(index:int,side:float)->String:
	if _is_panel_station(index):return "button_press"
	if _is_valve_station(index):return "valve_turn"
	if _is_floor_lever(index):return "lever_pull" if side>0.0 else "lever_push"
	return ""

func _context_action_range(index:int)->Vector2:
	if _is_panel_station(index):
		return Vector2(31,46) if stage_data.number==6 else Vector2(28,46)
	if _is_valve_station(index):return Vector2(25,33)
	if _is_floor_lever(index):return Vector2(20,30)
	# Narrative stations continue to work on the same floor, until their own art exists.
	return Vector2(0,30)

func _context_prerequisites(index:int)->bool:
	if _is_panel_station(index):return _panel_prerequisites(index)
	if _is_valve_station(index):return _valve_prerequisites(index)
	if stage_data.number==2 and index==1:return lever_states[2] and lever_states[3] and lever_states[4]
	if stage_data.number==7:
		return (index==1 and lever_states[0] and f07_has_key) or (index==2 and lever_states[1])
	if stage_data.number==9 and index==2:return lever_states[1]
	return true

func _context_action_index()->int:
	var index:=_nearby_lever_index()
	if index<0 or not grounded or is_crouching or crawling or _nano_active() or hurt_animation_timer>0.0 or hammer_swing_time>0.0 or _under_low_beam(hero_pos.x,hero_pos.y):
		return -1
	# Panel input may be pressed while walking through the safe range.
	# Keep the original stopped stance requirement for levers and valves.
	var max_speed:=SPEED+1.0 if _is_panel_station(index) else 8.0
	if absf(horizontal_velocity)>max_speed:
		return -1
	var lever:Vector3=lever_points[index]
	var distance:=absf(hero_pos.x-lever.x)
	var reach:=_context_action_range(index)
	if absf(hero_pos.y-lever.y)>2.0 or distance<reach.x or distance>reach.y or not _has_support(hero_pos.x,hero_pos.y) or not _context_prerequisites(index):
		return -1
	var kind:=_context_action_kind(index,hero_pos.x-lever.x)
	if not kind.is_empty() and (art_reference_mode or not hero_animation_textures.has(kind)):
		return -1
	return index

func _context_action_available() -> bool:
	return _context_action_index()>=0

func _context_action_active() -> bool:
	return ability_animation_timer>0.0 and ability_animation_state in ["lever_pull","lever_push","valve_turn","button_press"]

func _request_context_action() -> void:
	var index:=_context_action_index()
	if index<0:
		return
	var lever:Vector3=lever_points[index]
	var kind:=_context_action_kind(index,hero_pos.x-lever.x)
	if kind.is_empty():
		_activate_lever_index(index)
		return
	pending_lever_index=index
	valve_turn_index=index if kind=="valve_turn" else -1
	button_press_short=kind=="button_press" and AnimCatalog.button_short_reach(absf(hero_pos.x-lever.x))
	facing=-1 if hero_pos.x>lever.x else 1
	horizontal_velocity=0.0
	hero_gait_travel=0.0
	_reset_crouch_visuals()
	ability_animation_state=kind
	ability_animation_timer=AnimCatalog.VALVE_TURN_SECONDS if kind=="valve_turn" else (AnimCatalog.button_press_duration(button_press_short) if kind=="button_press" else AnimCatalog.LEVER_PULL_SECONDS)
	current_animation=kind
	animation_time=0.0
	queue_redraw()

func _is_panel_station(index:int)->bool:
	return (stage_data.number==6 and index in [0,1,2,3]) or (stage_data.number==8 and index in [0,1])

func _panel_prerequisites(index:int)->bool:
	if stage_data.number==6:
		return index!=2 or (lever_states[0] and lever_states[1] and lever_states[3])
	if stage_data.number==8:
		return index==0 or (index==1 and lever_states[0])
	return false

func _commit_button_press()->void:
	var index:=pending_lever_index
	pending_lever_index=-1
	if index<0 or index>=lever_points.size() or not _is_panel_station(index) or not grounded or hurt_animation_timer>0.0:
		return
	var lever:Vector3=lever_points[index]
	var reach:=_context_action_range(index)
	var distance:=absf(hero_pos.x-lever.x)
	if distance>=reach.x and distance<=reach.y and absf(hero_pos.y-lever.y)<=2.0 and _has_support(hero_pos.x,hero_pos.y) and not _under_low_beam(hero_pos.x,hero_pos.y):
		_activate_lever_index(index)

func _is_valve_station(index: int) -> bool:
	return (stage_data.number==8 and index==2) or (stage_data.number==9 and index in [0,1])

func _valve_prerequisites(index: int) -> bool:
	if stage_data.number==8:
		return index==2 and lever_states.size()>1 and lever_states[1]
	if stage_data.number==9:
		return (index==0 and puzzle_gate_open) or (index==1 and lever_states[0])
	return false

func _commit_valve_turn() -> void:
	var index := pending_lever_index
	pending_lever_index=-1
	if index<0 or index>=lever_points.size() or not _is_valve_station(index) or not grounded or hurt_animation_timer>0.0:
		return
	var lever:Vector3=lever_points[index]
	if absf(hero_pos.x-lever.x)<=LEVER_REACH and absf(hero_pos.y-lever.y)<=2.0:
		_activate_lever_index(index)

func _commit_lever_pull() -> void:
	var index := pending_lever_index
	pending_lever_index=-1
	if index<0 or index>=lever_points.size() or not _is_floor_lever(index) or not grounded or hurt_animation_timer>0.0:
		return
	var lever: Vector3 = lever_points[index]
	if absf(hero_pos.x-lever.x)<=LEVER_REACH and absf(hero_pos.y-lever.y)<=2.0:
		_activate_lever_index(index)

func _activate_lever_index(index: int) -> void:
	if index<0 or index>=lever_states.size() or lever_states[index]:
		return
	if stage_data.number==9:
		if (index==0 and not puzzle_gate_open) or (index>0 and not lever_states[index-1]):
			feedback.burst(hero_pos-Vector2(0,103),"land",["EMPURRE A CAIXA SOBRE A PLACA","FECHE A VÁLVULA ANTES","REPARE O TELHADO PRIMEIRO"][index])
			return
		lever_states[index]=true
		feedback.burst(hero_pos+Vector2(48.0*facing if ability_animation_state=="valve_turn" else 0.0,-103),"checkpoint",F09.MESSAGES[index])
		_play_sfx("lever")
		queue_redraw()
		return
	if stage_data.number==8:
		if index>0 and not lever_states[index-1]:
			feedback.burst(hero_pos-Vector2(0,104),"land","ABRA O BECO PRIMEIRO" if index==1 else "ACIONE O ALARME DO MERCADO")
			return
		lever_states[index]=true
		feedback.burst(hero_pos+Vector2(48.0*facing if ability_animation_state in ["valve_turn","button_press"] else 0.0,-104),"checkpoint",F08.MESSAGES[index])
		_play_sfx("lever")
		queue_redraw()
		return
	if stage_data.number==7:
		if index>0 and not lever_states[index-1]:
			feedback.burst(hero_pos-Vector2(0,100),"land","LIBERE O PORÃO" if index==1 else "PROCURE BEBÊ NO QUARTO PRIMEIRO")
			return
		if index==1 and not f07_has_key:
			feedback.burst(hero_pos-Vector2(0,96),"land","A CHAVE DO QUARTO ESTÁ NO PORÃO")
			return
		lever_states[index]=true
		feedback.burst(hero_pos-Vector2(0,82),"checkpoint",F07.MESSAGES[index])
		_play_sfx("lever")
		queue_redraw()
		return
	if stage_data.number==6:
		if index==2 and not (lever_states[0] and lever_states[1] and lever_states[3]):
			feedback.burst(hero_pos-Vector2(0,105),"land","FALTA COMPLETAR A REVISÃO")
			return
		lever_states[index]=true
		if index==2:
			f06_test_elapsed=0.0
		feedback.burst(Vector2(lever_points[index].x,lever_points[index].y-(72.0 if ability_animation_state=="button_press" else 34.0)),"checkpoint",F06.STATION_RESULTS[index])
		_play_sfx("lever")
		queue_redraw()
		return
	if stage_data.number==2 and index==1 and not (lever_states[2] and lever_states[3] and lever_states[4]):
		feedback.burst(hero_pos-Vector2(0,105),"land","ACENDA AS 3 LUZES DO PALCO")
		return
	# Disparos unicos: a grade nunca fecha sobre o Chapolin e a plataforma
	# nao desliga quando ele estiver em cima. Mantem estado no autosave.
	lever_states[index] = true
	if stage_data.number==2 and index==1:
		feedback.burst(Vector2(2587,250),"checkpoint","GALPÃO LIBERADO")
		_play_sfx("studio_projector")
	_mark_save_dirty()
	feedback.burst(Vector2(lever_points[index].x - (48.0*float(-facing) if ability_animation_state in ["lever_pull","lever_push"] else 0.0), lever_points[index].y - 32.0), "checkpoint", "ATIVADO")
	_play_sfx("lever")
	queue_redraw()

func _setup_moving_platforms() -> void:
	f02_machine_delay.resize(moving_platform_specs.size())
	f02_machine_delay.fill(0.0)
	f02_machine_held.resize(moving_platform_specs.size())
	f02_machine_held.fill(false)
	moving_platform_rects.clear()
	moving_platform_directions.clear()
	for spec in moving_platform_specs:
		if stage_data.number in [2,3,4,5,6,7,8,9]:
			moving_platform_rects.append(F02Motion.rect_at(spec,0.0))
			moving_platform_directions.append(1.0)
			continue
		var start_x: float = float(spec["min_x"])
		var top_y: float = float(spec["y"])
		var width: float = float(spec["width"])
		moving_platform_rects.append(Rect2(start_x, top_y, width, 14.0))
		moving_platform_directions.append(1.0)

func _reset_f02_falls() -> void:
	f02_fall_age.resize(f02_falling_props.size())
	f02_fall_age.fill(-1.0)

func _tick_f02_falls(delta: float) -> void:
	if f02_fall_age.size()!=f02_falling_props.size():
		_reset_f02_falls()
	for i in range(f02_falling_props.size()):
		if not F02Stunts.hazard_enabled(f02_stunts_done,"fall",i):
			f02_fall_age[i]=-1.0
			continue
		f02_fall_age[i]=F02Hazard.advance_local(f02_falling_props[i],f02_fall_age[i],hero_pos,delta)

func _update_f02_foley(before: float,after: float) -> void:
	if after<f02_foley_after:
		return
	# Only the nearest visible mechanism is heard; no chorus of offscreen motors.
	var best := INF
	var event := ""
	for i in range(moving_platform_specs.size()):
		var rect: Rect2 = moving_platform_rects[i]
		var center: Vector2 = rect.get_center()
		if not F02Living.nearby(center,hero_pos):
			continue
		var delay: float = f02_machine_delay[i] if i<f02_machine_delay.size() else 0.0
		var local_after := maxf(0.0,after-delay)
		var local_before := maxf(0.0,before-delay)
		# If the deck is held, no docking cue should be emitted from global time.
		if delay>0.0 and F02Motion.rect_at(moving_platform_specs[i],local_before).position.distance_to(rect.position)<0.001:
			continue
		var cue: String = F02Living.machine_event(moving_platform_specs[i],local_before,local_after)
		var distance: float = center.distance_squared_to(hero_pos)
		if not cue.is_empty() and distance<best:
			best=distance
			event=cue
	for i in range(f02_falling_props.size()):
		if not F02Stunts.hazard_enabled(f02_stunts_done,"fall",i):
			continue
		var spec: Vector4=f02_falling_props[i]
		var center := Vector2(spec.x,spec.y)
		if i<f02_fall_age.size() and f02_fall_age[i]>=0.0 and F02Living.nearby(center,hero_pos) and F02Living.crossed_period(maxf(0.0,f02_fall_age[i]-(after-before)),f02_fall_age[i],spec.z,0.0,F02Hazard.WARNING+F02Hazard.FALL):
			var distance: float = center.distance_squared_to(hero_pos)
			if distance<best:
				best=distance
				event="studio_impact"
	if not event.is_empty():
		f02_foley_after=after+F02Living.LIMIT
		_play_sfx(event)

func _advance_f02_machines(delta: float=1.0/60.0) -> void:
	var carried := false
	if f02_machine_delay.size()!=moving_platform_specs.size():
		f02_machine_delay.resize(moving_platform_specs.size())
		f02_machine_delay.fill(0.0)
	if f02_machine_held.size()!=moving_platform_specs.size():
		f02_machine_held.resize(moving_platform_specs.size())
	f02_machine_held.fill(false)
	for i in range(moving_platform_rects.size()):
		var previous: Rect2 = moving_platform_rects[i]
		var next: Rect2 = F02Motion.rect_at(moving_platform_specs[i],maxf(0.0,hazard_clock-f02_machine_delay[i]))
		var displacement: Vector2 = next.position-previous.position
		var riding: bool = not carried and grounded and not climbing and not swinging and _on_surface(hero_pos.x,hero_pos.y,previous) and hero_pos.x>=previous.position.x+2.0 and hero_pos.x<=previous.end.x-2.0
		# Hold a loaded machine at its last safe position instead of crushing
		# the rider or teleporting to a later clock position after release.
		if riding and displacement.length_squared()>0.000001 and not _f02_carried_path_clear(displacement):
			f02_machine_delay[i]+=maxf(0.0,delta)
			f02_machine_held[i]=true
			carried=true
			continue
		moving_platform_rects[i]=next
		if i==f02_ledge_machine and (ledge_hanging or ledge_climbing):
			ledge_edge+=displacement
			ledge_climb_from+=displacement
			ledge_climb_to+=displacement
			hero_pos+=displacement
			if not _ledge_hang_space_clear(ledge_edge+Vector2(-float(ledge_side)*LEDGE_HANG_SIDE_OFFSET,LEDGE_HANG_DEPTH)) or not _ledge_destination_is_clear(_ledge_climb_landing(ledge_edge,ledge_side)):
				ledge_hanging=false
				ledge_climbing=false
				f02_ledge_machine=-1
				vertical_speed=38.0
		if riding:
			hero_pos.x=_move_x_with_crates(displacement.x)
			hero_pos.y+=displacement.y
			carried=true

func _advance_moving_platforms(delta: float) -> void:
	if stage_data.number in [2,3,4,5,6,7,8,9]:
		_advance_f02_machines(delta)
		return
	# Translada o Chapolin junto com a plataforma em que ele esta apoiado.
	# Nao altera a velocidade do pulo nem exige novo botao no celular.
	for i in range(moving_platform_rects.size()):
		# A segunda plataforma aguarda o acionamento da alavanca.
		if i == 1 and (lever_states.size() < 2 or not lever_states[1]):
			continue
		var spec: Dictionary = moving_platform_specs[i]
		var platform: Rect2 = moving_platform_rects[i]
		var carried: bool = grounded and _on_surface(hero_pos.x, hero_pos.y, platform)
		var direction: float = moving_platform_directions[i]
		var limit_left: float = float(spec["min_x"])
		var limit_right: float = float(spec["max_x"])
		var next_x: float = platform.position.x + direction * float(spec["speed"]) * delta
		if next_x >= limit_right:
			next_x = limit_right
			direction = -1.0
		elif next_x <= limit_left:
			next_x = limit_left
			direction = 1.0
		var displacement: float = next_x - platform.position.x
		moving_platform_rects[i] = Rect2(next_x, platform.position.y, platform.size.x, platform.size.y)
		moving_platform_directions[i] = direction
		if carried and absf(displacement) > 0.0001:
			hero_pos.x = _move_x_with_crates(displacement)

func _ladder_near(x: float, y: float) -> Rect2:
	for ladder in ladders:
		var ladder_center := ladder.position.x + ladder.size.x / 2.0
		if absf(x - ladder_center) <= 28.0 and y >= ladder.position.y - 4.0 and y <= ladder.end.y + 4.0:
			return ladder
	return Rect2()

func _handle_ladder(delta: float) -> bool:
	if climbing and ladder_enter_elapsed >= 0.0:
		return _handle_ladder_enter(delta)
	if climbing and ladder_exit_elapsed >= 0.0:
		return _handle_ladder_exit(delta)
	# Regra de subida/descida em coordenadas do mundo, sem mudar as artes.
	var climb_dir := (1.0 if climb_down_held else 0.0) - (1.0 if climb_up_held else 0.0)
	if absf(climb_dir) < 0.1:
		climb_dir = Input.get_axis("ui_up", "ui_down")
	if absf(climb_dir) < 0.1 and absf(gamepad_vertical_axis) > 0.35:
		climb_dir = gamepad_vertical_axis
	if not climbing and grounded and absf(climb_dir) > 0.1:
		var possible := _ladder_near(hero_pos.x, hero_pos.y)
		if stage_data.number in [2,3,4,5,6,7,8,9]:
			possible=F02AAA.ladder_for_direction(ladders,hero_pos.x,hero_pos.y,climb_dir)
		var ascending := climb_dir < 0.0 and hero_pos.y > possible.position.y + 1.0
		var descending := climb_dir > 0.0 and hero_pos.y < possible.end.y - 1.0
		if possible.size.x > 0.0 and (ascending or descending):
			climbing = true
			horizontal_velocity = 0.0
			jump_buffer_timer = 0.0
			coyote_timer = 0.0
			climb_ladder = possible
			ladder_cycle_phase = 0.25
			ladder_exit_elapsed = -1.0
			ladder_enter_elapsed = -1.0
			grounded = false
			vertical_speed = 0.0
			running = false
			is_crouching = false
			_reset_crouch_visuals()
			run_hold_time = 0.0
			landing_timer = 0.0
			var center := possible.get_center().x
			if descending and absf(hero_pos.y - possible.position.y) <= 4.0 and not _nano_active() and hero_animation_textures.has("ladder_enter"):
				var count := AnimCatalog.ladder_enter_count(possible.size.y)
				if count > 0:
					ladder_enter_count = count
					ladder_enter_start_x = hero_pos.x - center
					ladder_enter_side = 1 if ladder_enter_start_x < -2.0 else (-1 if ladder_enter_start_x > 2.0 else facing)
					ladder_enter_elapsed = 0.0
					hero_pos.y = possible.position.y
					_update_climb_visuals(delta, "ladder_enter")
					return true
			hero_pos.x = center
	if not climbing:
		return false
	if Input.is_action_just_pressed("ui_accept") or jump_requested:
		# Desprender-se com PULO executa o salto normal neste mesmo quadro.
		climbing = false
		grounded = false
		vertical_speed = JUMP_SPEED
		air_time = 0.0
		jump_requested = false
		return false

	hero_pos.x = climb_ladder.position.x + climb_ladder.size.x / 2.0
	# A zona morta impede microdeslocamentos e troca de pose sem comando.
	climb_dir = clampf(climb_dir, -1.0, 1.0) if absf(climb_dir) > 0.1 else 0.0
	var before_climb_y := hero_pos.y
	var next_climb_y := clampf(hero_pos.y + climb_dir * CLIMB_SPEED * delta, climb_ladder.position.y, climb_ladder.end.y)
	if climb_dir < 0.0 and not _nano_active() and hero_animation_textures.has("ladder_exit"):
		var first := AnimCatalog.ladder_exit_first_frame(climb_ladder.size.y)
		if first >= 0 and next_climb_y <= climb_ladder.position.y + float(AnimCatalog.LADDER_EXIT_DEPTHS[first]):
			var side := _ladder_exit_destination_side()
			if side != 0:
				ladder_exit_first = first
				ladder_exit_side = side
				ladder_exit_elapsed = 0.0
				hero_pos.y = climb_ladder.position.y + float(AnimCatalog.LADDER_EXIT_DEPTHS[first])
				_update_climb_visuals(delta, "ladder_exit")
				return true
	hero_pos.y = next_climb_y
	ladder_cycle_phase = AnimCatalog.ladder_phase(ladder_cycle_phase, hero_pos.y - before_climb_y)
	var at_top := climb_dir < 0.0 and hero_pos.y <= climb_ladder.position.y + 0.01
	var at_bottom := climb_dir > 0.0 and hero_pos.y >= climb_ladder.end.y - 0.01
	if at_top or at_bottom:
		if stage_data.number in [2,3,4,5,6,7,8,9] and at_top and (not _has_support(hero_pos.x,hero_pos.y) or not _ledge_destination_is_clear(hero_pos)):
			# No false grounded state at a blocked/open ladder top.
			# Remain attached; down or jump still works.
			_update_climb_visuals(delta,"climb")
			return true
		climbing = false
		grounded = _has_support(hero_pos.x,hero_pos.y) if stage_data.number in [2,3,4,5,6,7,8,9] else true
		vertical_speed = 0.0
		landing_timer = 0.0
		_update_climb_visuals(delta, "idle")
	else:
		air_time = 0.0
		_update_climb_visuals(delta, "climb")
	return true

# Transicao unica: agachar, virar de costas, apoiar as maos e procurar o degrau.
func _handle_ladder_enter(delta: float) -> bool:
	var duration := AnimCatalog.ladder_enter_duration(ladder_enter_count)
	ladder_enter_elapsed = minf(duration, ladder_enter_elapsed + delta)
	var center := climb_ladder.get_center().x
	hero_pos = Vector2(center + AnimCatalog.ladder_enter_offset(ladder_enter_start_x, ladder_enter_elapsed), climb_ladder.position.y + AnimCatalog.ladder_enter_depth(ladder_enter_count, ladder_enter_elapsed))
	vertical_speed = 0.0
	horizontal_velocity = 0.0
	jump_requested = false
	jump_buffer_timer = 0.0
	if ladder_enter_elapsed >= duration:
		ladder_enter_elapsed = -1.0
		ladder_cycle_phase = 0.25
		_update_climb_visuals(delta, "climb")
	else:
		_update_climb_visuals(delta, "ladder_enter")
	return true

# Mantem o apoio real na plataforma e permite espelhar a saida se preciso.
func _ladder_exit_destination_side() -> int:
	var center := climb_ladder.position.x + climb_ladder.size.x * 0.5
	var top := climb_ladder.position.y
	for candidate in [facing, -facing]:
		var side := int(candidate)
		var target := Vector2(center + float(side) * AnimCatalog.LADDER_EXIT_STEP_X, top)
		if _has_support(target.x, target.y) and _ledge_destination_is_clear(target):
			return side
	return 0

func _handle_ladder_exit(delta: float) -> bool:
	var duration := AnimCatalog.ladder_exit_duration(ladder_exit_first)
	ladder_exit_elapsed = minf(duration, ladder_exit_elapsed + delta)
	var center := climb_ladder.position.x + climb_ladder.size.x * 0.5
	hero_pos = Vector2(center + float(ladder_exit_side) * AnimCatalog.ladder_exit_travel(ladder_exit_first, ladder_exit_elapsed), climb_ladder.position.y + AnimCatalog.ladder_exit_depth(ladder_exit_first, ladder_exit_elapsed))
	vertical_speed = 0.0
	horizontal_velocity = 0.0
	jump_requested = false
	jump_buffer_timer = 0.0
	if ladder_exit_elapsed >= duration:
		facing = ladder_exit_side
		climbing = false
		ladder_exit_elapsed = -1.0
		grounded = _has_support(hero_pos.x, hero_pos.y)
		landing_timer = 0.0
		_update_climb_visuals(delta, "idle" if grounded else "fall")
	else:
		_update_climb_visuals(delta, "ladder_exit")
	return true

func _climb_axis_for_visuals() -> float:
	var axis := Input.get_axis("ui_up", "ui_down")
	if absf(axis) < 0.1:
		axis = gamepad_vertical_axis
	if absf(axis) < 0.1:
		axis = (1.0 if climb_down_held else 0.0) - (1.0 if climb_up_held else 0.0)
	return axis

func _update_climb_visuals(delta: float, desired: String) -> void:
	if desired != current_animation:
		current_animation = desired
		animation_time = 0.0
	else:
		var moving := absf(_climb_axis_for_visuals()) > 0.1
		if desired != "climb" or moving:
			animation_time += delta
	# Todos os estados compartilham a mesma camera; evita tranco ao alternar
	# entre caminhada, corda, escada e borda.
	_update_camera(delta)
	queue_redraw()

func _launch_from_pad(index: int) -> void:
	var pad: Dictionary = impulse_pads[index]
	var surface: Rect2 = pad["rect"]
	impulse_contact_side = -1.0 if hero_pos.x < surface.get_center().x else 1.0
	impulse_visual_index = index
	impulse_visual_time = 0.24
	impulse_protect_time = 0.70
	grounded = false
	vertical_speed = PlatformImpulse.launch_speed(pad)
	air_time = 0.0
	landing_timer = 0.0
	coyote_timer = 0.0
	jump_buffer_timer = 0.0
	buffered_short_jump = false
	jump_cut_requested = false
	air_attack_used = false
	rope_release_vx = 0.0
	feedback.burst(hero_pos + Vector2(0.0, -3.0), "spring")
	_play_sfx("spring" if sfx_players.has("spring") else "jump")

func _f07_supports() -> Array[Rect2]:
	var result: Array[Rect2] = []
	if stage_data.number!=7:
		return result
	for i in range(f07_tile_elapsed.size()):
		if F07Setpieces.live(f07_tile_elapsed[i]):
			result.append(F07Setpieces.TILES[i])
	return result

func _tick_f07_tiles(delta: float) -> void:
	for i in range(f07_tile_elapsed.size()):
		var r: Rect2=F07Setpieces.TILES[i]
		var age := f07_tile_elapsed[i]
		if age<0.0:
			if grounded and _on_surface(hero_pos.x,hero_pos.y,r):
				f07_tile_elapsed[i]=0.0
			continue
		age+=delta
		if age>=F07Setpieces.TILE_RESET:
			var body := CombatGeometry.hurtbox(hero_pos,_hero_collision_half_width(),_hero_collision_height())
			if not r.grow(4.0).intersects(body):
				age=-1.0
		f07_tile_elapsed[i]=age

func _has_support(x: float, y: float) -> bool:
	if stage_data.number==7:
		for surface in _f07_supports():
			if _on_surface(x,y,surface):
				return true
	for surface in _f02_live_decks():
		if _on_surface(x,y,surface):
			return true
	for barrel in _f02_solid_barrels():
		if _on_surface(x,y,barrel):
			return true
	for surface in ground_segments:
		if _on_surface(x, y, surface):
			return true
	for surface in raised_platforms:
		if _on_surface(x, y, surface):
			return true
	for surface in crates:
		if _on_surface(x, y, surface):
			return true
	for surface in moving_platform_rects:
		if _on_surface(x, y, surface):
			return true
	for pad in impulse_pads:
		if _on_surface(x, y, pad["rect"]):
			return true
	return false

func _on_surface(x: float, y: float, surface: Rect2) -> bool:
	return absf(y - surface.position.y) <= 1.0 and x + 6.0 > surface.position.x and x - 6.0 < surface.end.x

func _landing_approach_distance() -> float:
	var top := _find_landing_surface(hero_pos.y, hero_pos.y + LAND_APPROACH_DISTANCE, hero_pos.x)
	return maxf(0.0, top - hero_pos.y)

func _find_landing_surface(from_y: float, to_y: float, x: float) -> float:
	var landing := INF
	if stage_data.number==7:
		for surface in _f07_supports():
			if _crosses_top(from_y,to_y,x,surface):
				landing=minf(landing,surface.position.y)
	for surface in _f02_live_decks():
		if _crosses_top(from_y,to_y,x,surface):
			landing=minf(landing,surface.position.y)
	for barrel in _f02_solid_barrels():
		if _crosses_top(from_y,to_y,x,barrel):
			landing=minf(landing,barrel.position.y)
	for surface in ground_segments:
		if _crosses_top(from_y, to_y, x, surface):
			landing = minf(landing, surface.position.y)
	for surface in raised_platforms:
		if _crosses_top(from_y, to_y, x, surface):
			landing = minf(landing, surface.position.y)
	for surface in crates:
		if _crosses_top(from_y, to_y, x, surface):
			landing = minf(landing, surface.position.y)
	for surface in moving_platform_rects:
		if _crosses_top(from_y, to_y, x, surface):
			landing = minf(landing, surface.position.y)
	for pad in impulse_pads:
		var surface: Rect2 = pad["rect"]
		if _crosses_top(from_y, to_y, x, surface):
			landing = minf(landing, surface.position.y)
	return landing

func _crosses_top(from_y: float, to_y: float, x: float, surface: Rect2) -> bool:
	return from_y <= surface.position.y and to_y >= surface.position.y and x + 6.0 > surface.position.x and x - 6.0 < surface.end.x

func _under_low_beam(x: float, y: float) -> bool:
	# An upright hero would collide with any overhead panel at this position.
	for beam in low_beams:
		if x + HERO_HALF_WIDTH > beam.position.x and x - HERO_HALF_WIDTH < beam.end.x:
			if y > beam.position.y and y - STAND_HEIGHT < beam.end.y:
				return true
	return false

func _is_plate_pressed() -> bool:
	# A caixa precisa apoiar uma porcao significativa sobre a placa.
	for plate in pressure_plates:
		for block in crates:
			var horizontal_overlap: float = maxf(0.0, minf(block.end.x, plate.end.x) - maxf(block.position.x, plate.position.x))
			if horizontal_overlap >= block.size.x * 0.40 and absf(block.end.y - plate.end.y) < 3.0:
				return true
	return false

func _try_push_crate(crate_index: int, delta_x: float) -> bool:
	# Empurra com o joystick, somente em terra firme e sem mover outra caixa.
	if not grounded or absf(delta_x) < 0.0001:
		return false
	var block: Rect2 = crates[crate_index]
	var next_block: Rect2 = Rect2(block.position + Vector2(delta_x, 0.0), block.size)
	if next_block.position.x < 0.0 or next_block.end.x > stage_data.WORLD_WIDTH:
		return false
	# Nao deixa a caixa flutuar nem cair em um vao irreversivel.
	var supported := false
	for ground_surface in ground_segments:
		if absf(block.end.y - ground_surface.position.y) <= 2.0:
			if next_block.position.x >= ground_surface.position.x and next_block.end.x <= ground_surface.end.x:
				supported = true
				break
	if not supported:
		return false
	for i in range(crates.size()):
		if i != crate_index and next_block.intersects(crates[i]):
			return false
	for barrel in _f02_solid_barrels():
		if next_block.intersects(barrel):
			return false
	if not puzzle_gate_open:
		for gate in puzzle_gates:
			if next_block.intersects(gate):
				return false
	if not _lever_gate_open() and next_block.intersects(lever_gate):
		return false
	for i in range(fragile_walls.size()):
		if not fragile_broken[i] and next_block.intersects(fragile_walls[i]):
			return false
	if stage_data.number==2:
		# Validate the entire proposed displacement, not just the final rectangle.
		var swept := F02Collision.swept_box(block,delta_x)
		for solid in _f02_fixed_collision_solids():
			if swept.intersects(solid):
				return false
		for i in range(crates.size()):
			if i!=crate_index and swept.intersects(crates[i]):
				return false
		var cx := block.get_center().x
		var target := cx+delta_x
		if not is_equal_approx(F02Premium.clamp_x(f02_route_gates,film_reels,lever_states,cx,target,block.size.x*0.5),target):
			return false
	crates[crate_index] = next_block
	_mark_save_dirty()
	if _is_plate_pressed():
		# Primeiro desafio: a grade permanece aberta depois da ativacao.
		puzzle_gate_open = true
	return true






func _refined_crawl_contact() -> bool:
	return not art_reference_mode and grounded and is_crouching and crawling and not _nano_active() and ((hero_refined.has("crawl") and (hero_refined.exclusive or stage_data.number==2)) or (stage_data.number in [3,4,5,6,7,8,9] and theatre_hero.has("crawl"))) and hurt_animation_timer<=0.0 and hammer_swing_time<=0.0 and not _ability_pose_locked()

# Physical props, shutters and breakable walls. Route gates also retain
# their existing mission-wide horizontal progression check.
func _f02_scenic_solids() -> Array[Rect2]:
	return F02Routes.fixed_props() if stage_data.number==2 else []

func _f02_fixed_collision_solids() -> Array[Rect2]:
	var solids: Array[Rect2]=_f02_solid_barrels()
	solids.append_array(_f02_scenic_solids())
	solids.append_array(low_beams)
	solids.append_array(nano_tunnels)
	for i in range(fragile_walls.size()):
		if not fragile_broken[i]:
			solids.append(fragile_walls[i])
	if not _lever_gate_open():
		solids.append(lever_gate)
	if not puzzle_gate_open:
		solids.append_array(puzzle_gates)
	return solids

func _f02_body_path_clear(from: Vector2,to: Vector2,height: float,half: float) -> bool:
	var solids := _f02_fixed_collision_solids()
	solids.append_array(crates)
	return F02Collision.body_path_clear(from,to,height,half,solids)

func _f02_carried_path_clear(displacement: Vector2) -> bool:
	var next := hero_pos+displacement
	var half := _hero_collision_half_width()
	if _refined_crawl_contact():
		half=maxf(half,HeroRefined.CRAWL_SIDE_RADIUS)
	if next.x<half or next.x>stage_data.WORLD_WIDTH-half:
		return false
	if not is_equal_approx(F02Premium.clamp_x(f02_route_gates,film_reels,lever_states,hero_pos.x,next.x,half),next.x):
		return false
	if stage_data.number==2 and not is_equal_approx(F02Vertical.clamp_lower_x(hero_pos.x,hero_pos.y,next.x,half),next.x):
		return false
	return _f02_body_path_clear(hero_pos,next,_hero_collision_height(),half)

func _f02_ceiling_stop(from_y: float,to_y: float) -> float:
	var solids := _f02_fixed_collision_solids()
	solids.append_array(crates)
	var limited := to_y
	for solid in solids:
		limited=F02Collision.ceiling_stop(from_y,limited,hero_pos.x,_hero_collision_height(),_hero_collision_half_width(),solid)
	return limited

func _move_f02_solids(distance: float,push_direction: int) -> float:
	var x: float=hero_pos.x
	var half := _hero_collision_half_width()
	var height := _hero_collision_height()
	var crawl_contact := _refined_crawl_contact()
	var prop_half := maxf(half,HeroRefined.CRAWL_SIDE_RADIUS) if crawl_contact else half
	var target := clampf(x+distance,half,stage_data.WORLD_WIDTH-half)
	target=F02Vertical.clamp_lower_x(x,hero_pos.y,target,half)
	target=F02Premium.clamp_x(f02_route_gates,film_reels,lever_states,x,target,half)
	# Resolve immovable solids BEFORE mutating a movable crate.
	for prop in _f02_solid_barrels() + _f02_scenic_solids():
		target=F02Collision.side_stop(x,target,hero_pos.y,height,prop_half,prop,1.0)
	for beam in low_beams+nano_tunnels:
		if hero_pos.y-height>=beam.end.y-NANO_TUNNEL_MARGIN:
			continue
		target=F02Collision.side_stop(x,target,hero_pos.y,height,half,beam)
	for i in range(fragile_walls.size()):
		if not fragile_broken[i]:
			target=F02Collision.side_stop(x,target,hero_pos.y,height,half,fragile_walls[i])
	if not _lever_gate_open():
		target=F02Collision.side_stop(x,target,hero_pos.y,height,half,lever_gate)
	if not puzzle_gate_open:
		for gate in puzzle_gates:
			target=F02Collision.side_stop(x,target,hero_pos.y,height,half,gate)
	# Find only the first crate in the direction of travel; never chain-push.
	var contact := target
	var first := -1
	for i in range(crates.size()):
		var stop := F02Collision.side_stop(x,contact,hero_pos.y,height,prop_half,crates[i],4.0)
		if not is_equal_approx(stop,contact):
			contact=stop
			first=i
	if first<0:
		return target
	var direction := 1 if target>x else -1
	if not crawl_contact and grounded and push_direction==direction:
		push_animation_timer=PUSH_ANIMATION_HOLD
		var block: Rect2=crates[first]
		var edge := block.position.x-half if direction>0 else block.end.x+half
		# A pre-existing overlap must permit retreat, not push a prop at a distance.
		if absf(contact-edge)<=0.01 and _try_push_crate(first,target-contact):
			return target
	return contact

func _move_x_with_crates(distance: float, push_direction: int = 0) -> float:
	if stage_data.number==2:
		return _move_f02_solids(distance,push_direction)
	var half_width: float = _hero_collision_half_width()
	var next_x: float = clampf(hero_pos.x + distance, half_width, stage_data.WORLD_WIDTH - half_width)
	# The refined crawling silhouette is horizontal; its feet/support radius
	# remains unchanged, but its body must not pass through solid props.
	var crawl_contact := _refined_crawl_contact()
	if crawl_contact:
		for solid in crates + _f02_solid_barrels():
			next_x=HeroRefined.crawl_side_stop(hero_pos.x,next_x,hero_pos.y,_hero_collision_height(),solid)
	for i in range(crates.size()):
		var block: Rect2 = crates[i]
		# Continua permitindo subir e aterrissar no topo das caixas.
		if hero_pos.y <= block.position.y + 4.0 or hero_pos.y - _hero_collision_height() >= block.end.y:
			continue
		if distance > 0.0 and hero_pos.x + half_width <= block.position.x + 0.001 and next_x + half_width > block.position.x:
			var push_right: float = next_x + half_width - block.position.x
			if push_direction == 1:
				push_animation_timer = PUSH_ANIMATION_HOLD
			if crawl_contact or not _try_push_crate(i, push_right):
				next_x = block.position.x - half_width
		elif distance < 0.0 and hero_pos.x - half_width >= block.end.x - 0.001 and next_x - half_width < block.end.x:
			var push_left: float = next_x - half_width - block.end.x
			if push_direction == -1:
				push_animation_timer = PUSH_ANIMATION_HOLD
			if crawl_contact or not _try_push_crate(i, push_left):
				next_x = block.end.x + half_width

	# Obstaculos superiores usam a altura real: normal, agachado ou nano.
	var head_y: float = hero_pos.y - _hero_collision_height()
	for beam in low_beams + nano_tunnels:
		if head_y >= beam.end.y - NANO_TUNNEL_MARGIN or hero_pos.y <= beam.position.y:
			continue
		if distance > 0.0 and hero_pos.x + half_width <= beam.position.x and next_x + half_width > beam.position.x:
			next_x = beam.position.x - half_width
		elif distance < 0.0 and hero_pos.x - half_width >= beam.end.x and next_x - half_width < beam.end.x:
			next_x = beam.end.x + half_width

	# Paineis frageis continuam solidos ate um golpe de marreta.
	for i in range(fragile_walls.size()):
		if fragile_broken[i]:
			continue
		var wall: Rect2 = fragile_walls[i]
		if head_y >= wall.end.y or hero_pos.y <= wall.position.y:
			continue
		if distance > 0.0 and hero_pos.x + half_width <= wall.position.x and next_x + half_width > wall.position.x:
			next_x = wall.position.x - half_width
		elif distance < 0.0 and hero_pos.x - half_width >= wall.end.x and next_x - half_width < wall.end.x:
			next_x = wall.end.x + half_width

	# As grades dos dois desafios tem condicoes independentes.
	if not _lever_gate_open() and head_y < lever_gate.end.y and hero_pos.y > lever_gate.position.y:
		if distance > 0.0 and hero_pos.x + half_width <= lever_gate.position.x and next_x + half_width > lever_gate.position.x:
			next_x = lever_gate.position.x - half_width
		elif distance < 0.0 and hero_pos.x - half_width >= lever_gate.end.x and next_x - half_width < lever_gate.end.x:
			next_x = lever_gate.end.x + half_width

	if stage_data.number==8 and not f08_boss_captured:
		next_x=F02Collision.side_stop(hero_pos.x,next_x,hero_pos.y,_hero_collision_height(),half_width,F08.ARENA_RIGHT)
		if f08_boss_awake:
			next_x=F02Collision.side_stop(hero_pos.x,next_x,hero_pos.y,_hero_collision_height(),half_width,F08.ARENA_LEFT)

	if stage_data.number==7 and not f07_has_key:
		next_x=F02Collision.side_stop(hero_pos.x,next_x,hero_pos.y,_hero_collision_height(),half_width,F07.rescue_gate())

	if stage_data.number==6:
		for door in F06Hazards.barriers(hazard_clock):
			next_x=F02Collision.side_stop(hero_pos.x,next_x,hero_pos.y,_hero_collision_height(),half_width,door)

	# A primeira grade ainda depende da caixa sobre a placa de pressao.
	if not puzzle_gate_open:
		for gate in puzzle_gates:
			if head_y >= gate.end.y or hero_pos.y <= gate.position.y:
				continue
			if distance > 0.0 and hero_pos.x + half_width <= gate.position.x and next_x + half_width > gate.position.x:
				next_x = gate.position.x - half_width
			elif distance < 0.0 and hero_pos.x - half_width >= gate.end.x and next_x - half_width < gate.end.x:
				next_x = gate.end.x + half_width
	return next_x

func _reset_enemies() -> void:
	tripa_volleys.clear()
	tripa_projectiles.clear()
	enemy_positions.clear()
	enemy_directions.clear()
	enemy_active.clear()
	enemy_stun.clear()
	enemy_health.clear()
	enemy_max_health.clear()
	enemy_hit_flash.clear()
	enemy_knockback.clear()
	enemy_attack_windup.clear()
	enemy_attack_cooldown.clear()
	enemy_recovery.clear()
	enemy_engaged.clear()
	enemy_phase.clear()
	enemy_states.clear()
	enemy_state_time.clear()
	enemy_death_timer.clear()
	f02_drop_elapsed.clear()
	f02_cast_stride.clear()
	f02_cast_running.clear()
	f02_cast_landing.clear()
	f02_cast_react.resize(stage_data.checkpoints().size())
	f02_cast_react.fill(0.0)
	for i in range(enemy_patrols.size()):
		var patrol: Vector3 = enemy_patrols[i]
		enemy_positions.append(Vector2(patrol.x, patrol.z))
		enemy_directions.append(1.0)
		enemy_active.append(true)
		enemy_stun.append(0.0)
		var kind: String = enemy_types[i] if i < enemy_types.size() else "capanga"
		var profile: Dictionary = CombatProfiles.enemy(kind)
		if _is_f08_boss(i):
			profile=F08.boss_profile(profile)
			enemy_positions[i]=F08.BOSS_START
		var hp: int = int(profile.get("max_health", 1))
		enemy_health.append(hp)
		enemy_max_health.append(hp)
		enemy_hit_flash.append(0.0)
		enemy_knockback.append(0.0)
		enemy_attack_windup.append(0.0)
		enemy_attack_cooldown.append(0.0)
		enemy_recovery.append(0.0)
		enemy_engaged.append(false)
		enemy_phase.append(1)
		enemy_states.append("idle" if kind == "tripa_seca" else "walk")
		enemy_state_time.append(0.0)
		enemy_death_timer.append(0.0)
		f02_drop_elapsed.append(-1.0 if stage_data.number==2 and i in F02.drop_enemy_indices() else -2.0)
		f02_cast_stride.append(0.0)
		f02_cast_running.append(false)
		f02_cast_landing.append(0.0)

# Primeiro inimigo da fase demo: Tripa Seca oficial.
# O corpo usa a escala de Ramon Valdes (1,77 m) contra Chapolin (1,55 m).
func _is_f08_boss(index: int) -> bool:
	return stage_data.number==8 and index==F08.BOSS_SLOT

func _f08_reset_duel() -> void:
	if stage_data.number!=8 or f08_boss_captured or enemy_positions.size()<=F08.BOSS_SLOT:
		return
	var boss: int=F08.BOSS_SLOT
	f08_boss_awake=false
	f08_boss_retreating=false
	f08_boss_volleys=0
	enemy_positions[boss]=F08.BOSS_START
	enemy_health[boss]=enemy_max_health[boss]
	enemy_active[boss]=true
	enemy_directions[boss]=-1.0
	enemy_stun[boss]=0.0
	enemy_knockback[boss]=0.0
	enemy_hit_flash[boss]=0.0
	enemy_attack_windup[boss]=0.0
	enemy_attack_cooldown[boss]=0.24
	enemy_recovery[boss]=0.0
	enemy_engaged[boss]=false
	enemy_phase[boss]=1
	enemy_death_timer[boss]=0.0
	_set_enemy_state(boss,"idle")
	enemy_state_time[boss]=0.0

func _is_demo_villain(index: int) -> bool:
	return index >= 0 and index < enemy_types.size() and enemy_types[index] == "tripa_seca"

func _set_enemy_state(index: int, state: String) -> void:
	if index < 0 or index >= enemy_states.size():
		return
	if enemy_states[index] == state:
		return
	enemy_states[index] = state
	enemy_state_time[index] = 0.0

func _enemy_state(index: int) -> String:
	if index < 0 or index >= enemy_states.size():
		return "idle"
	return enemy_states[index]

func _enemy_collision_height(index: int) -> float:
	var kind: String = enemy_types[index] if index >= 0 and index < enemy_types.size() else "capanga"
	var profile: Dictionary = CombatProfiles.enemy(kind)
	var actor_id: String = String(profile.get("actor_id", ""))
	if not actor_id.is_empty():
		return CharacterScale.calibrated_pixels_for_actor(actor_id, STAND_HEIGHT)
	return ENEMY_HEIGHT * float(profile.get("height_scale", 1.0))

func _enemy_collision_half_width(index: int) -> float:
	var kind: String = enemy_types[index] if index >= 0 and index < enemy_types.size() else "capanga"
	var profile: Dictionary = CombatProfiles.enemy(kind)
	var width: float = float(profile.get("body_half_width", ENEMY_HALF_WIDTH))
	if not String(profile.get("actor_id", "")).is_empty():
		width *= CharacterScale.VISUAL_CALIBRATION
	return width

func _f02_drop_pending(index: int) -> bool:
	return stage_data.number==2 and index<f02_drop_elapsed.size() and f02_drop_elapsed[index]>=-1.0

func _tick_f02_drop(index: int,delta: float) -> bool:
	if not _f02_drop_pending(index):
		return false
	var patrol: Vector3 = enemy_patrols[index]
	if f02_drop_elapsed[index]<0.0:
		if absf(hero_pos.x-patrol.x)>165.0 or absf(hero_pos.y-patrol.z)>115.0:
			return true
		f02_drop_elapsed[index]=0.0
		feedback.burst(Vector2(patrol.x,patrol.z-30.0),"land","CUIDADO!")
	f02_drop_elapsed[index]+=delta
	if f02_drop_elapsed[index]>=F02AAA.DROP_WARNING+F02AAA.DROP_DURATION:
		f02_drop_elapsed[index]=-2.0
		if f02_cast.ready and not art_reference_mode:
			f02_cast_landing[index]=F02Cast.LAND_TIME
			enemy_state_time[index]=0.0
		enemy_positions[index]=Vector2(patrol.x,patrol.z)
		enemy_attack_cooldown[index]=0.8
		feedback.burst(enemy_positions[index],"land")
		_play_sfx("land")
		return true
	enemy_positions[index]=Vector2(patrol.x,F02AAA.drop_y(patrol.z,f02_drop_elapsed[index]))
	_set_enemy_state(index,"idle")
	return true

func _f02_enemy_barriers() -> Array[Rect2]:
	var blocks: Array[Rect2]=[]
	if stage_data.number!=2:
		return blocks
	blocks.append_array(crates)
	blocks.append_array(_f02_solid_barrels())
	blocks.append_array(_f02_scenic_solids())
	for i in range(fragile_walls.size()):
		if not fragile_broken[i]:
			blocks.append(fragile_walls[i])
	if not puzzle_gate_open:
		blocks.append_array(puzzle_gates)
	if not _lever_gate_open():
		blocks.append(lever_gate)
	return blocks

func _update_enemy_patrols(delta: float) -> void:
	# Build once per tick; no allocation of barrier lists per enemy.
	var f02_blocks: Array[Rect2]=_f02_enemy_barriers()
	for i in range(enemy_positions.size()):
		if _is_f08_boss(i) and not f08_boss_awake:
			continue
		if i < enemy_state_time.size():
			enemy_state_time[i] += delta
		if not enemy_active[i]:
			if i < enemy_death_timer.size() and enemy_death_timer[i] > 0.0:
				enemy_death_timer[i] = maxf(0.0, enemy_death_timer[i] - delta)
			continue

		if _tick_f02_drop(i,delta):
			continue
		enemy_hit_flash[i] = maxf(0.0, enemy_hit_flash[i] - delta)
		enemy_attack_cooldown[i] = maxf(0.0, enemy_attack_cooldown[i] - delta)
		enemy_recovery[i] = maxf(0.0, enemy_recovery[i] - delta)
		if stage_data.number==2 and f02_cast_landing[i]>0.0:
			f02_cast_landing[i]=maxf(0.0,f02_cast_landing[i]-delta)
			if enemy_hit_flash[i]<=0.0 and enemy_stun[i]<=0.0 and f02_cast_landing[i]>0.0:
				_set_enemy_state(i,"idle")
				continue

		if absf(enemy_knockback[i]) > 0.1:
			var patrol_knock: Vector3 = enemy_patrols[i]
			var knocked: Vector2 = enemy_positions[i]
			var next_knock: float=clampf(knocked.x + enemy_knockback[i] * delta, patrol_knock.x, patrol_knock.y)
			knocked.x=F02Polish.clamp_patrol_x(knocked,next_knock,_enemy_collision_half_width(i),f02_blocks) if stage_data.number==2 else next_knock
			enemy_positions[i] = knocked
			enemy_knockback[i] = move_toward(enemy_knockback[i], 0.0, 420.0 * delta)

		# O primeiro instante do impacto pertence ao estado HURT; depois entra
		# em STUN. Isso permite sprites distintos sem mudar a logica de dano.
		if enemy_hit_flash[i] > 0.0:
			_cancel_tripa_volley(i)
			_set_enemy_state(i, "hurt")
			continue

		if enemy_stun[i] > 0.0:
			_cancel_tripa_volley(i)
			_set_enemy_state(i, "stun")
			enemy_stun[i] = maxf(0.0, enemy_stun[i] - delta)
			enemy_attack_windup[i] = 0.0
			continue

		var patrol: Vector3 = enemy_patrols[i]
		var enemy_pos: Vector2 = enemy_positions[i]
		var direction: float = enemy_directions[i]
		var kind: String = enemy_types[i] if i < enemy_types.size() else "capanga"
		var profile: Dictionary = CombatProfiles.enemy(kind)
		if stage_data.number==2:
			profile=F02Polish.profile(profile,kind,i)
		elif _is_f08_boss(i):
			profile=F08.boss_profile(profile)
		var alert_range: float = float(profile.get("alert_range", ENEMY_ALERT_RANGE))
		var attack_range: float = float(profile.get("attack_range", TRIPA_ATTACK_RANGE))
		var attack_windup: float = float(profile.get("attack_windup", TRIPA_ATTACK_WINDUP))
		var attack_cooldown: float = float(profile.get("attack_cooldown", TRIPA_ATTACK_COOLDOWN))
		var chase_speed_mult := 1.0
		var retreat_speed_mult := 1.0
		if _is_demo_villain(i):
			var thresholds: Array = profile.get("phase_thresholds", [])
			var computed_phase: int = BossDirector.phase_from_thresholds(enemy_health[i], enemy_max_health[i], thresholds)
			if BossDirector.phase_changed(enemy_phase[i], computed_phase):
				enemy_phase[i] = computed_phase
				if _is_f08_boss(i):
					f08_boss_retreating=true
					tripa_projectiles.clear()
				feedback.burst(enemy_pos + Vector2(0.0, -118.0), "enemy", "O DUELO VAI PARA A RUA!" if _is_f08_boss(i) else "TRIPA SECA SE IRRITOU!")
				_add_camera_shake(2.0, 0.16)
			if enemy_phase[i] >= 2:
				attack_windup *= float(profile.get("phase_two_windup_mult", 1.0))
				attack_cooldown *= float(profile.get("phase_two_cooldown_mult", 1.0))
				chase_speed_mult = float(profile.get("phase_two_chase_mult", 1.0))
				retreat_speed_mult = float(profile.get("phase_two_retreat_mult", 1.0))
		if _is_f08_boss(i):
			patrol=F08.boss_patrol(enemy_phase[i])
			if f08_boss_retreating:
				var previous_x:=enemy_pos.x
				enemy_pos.x=move_toward(enemy_pos.x,F08.BOSS_STREET_MARK,184.0*delta)
				enemy_positions[i]=enemy_pos
				enemy_directions[i]=signf(enemy_pos.x-previous_x)
				_set_enemy_state(i,"run")
				if is_equal_approx(enemy_pos.x,F08.BOSS_STREET_MARK):
					f08_boss_retreating=false
					enemy_attack_cooldown[i]=0.18
				continue
		var dx: float = hero_pos.x - enemy_pos.x
		var same_floor: bool = absf(hero_pos.y - enemy_pos.y) <= 54.0
		var clear_lane: bool=true
		if stage_data.number==2:
			same_floor=F02Polish.same_lane(hero_pos,enemy_pos)
			var clear_x: float = F02Premium.clamp_x(f02_route_gates,film_reels,lever_states,enemy_pos.x,hero_pos.x,13.0)
			clear_lane=absf(clear_x-hero_pos.x)<0.1 and F02Polish.lane_clear(enemy_pos,hero_pos,f02_blocks)
			same_floor=same_floor and clear_lane
		var sees_hero: bool = absf(dx) <= alert_range and same_floor
		if _is_demo_villain(i) and sees_hero and not enemy_engaged[i]:
			enemy_engaged[i] = true
			feedback.burst(enemy_pos + Vector2(0.0, -112.0), "enemy", "TRIPA SECA!")
			_add_camera_shake(1.6, 0.12)
		# Tripa Seca usa exclusivamente disparos; nunca o ataque dos capangas.
		if _is_demo_villain(i):
			enemy_attack_windup[i] = 0.0
			enemy_recovery[i] = 0.0
			if _update_tripa_volley(i, dx, sees_hero):
				continue
			var decision: Dictionary = TripaAI.step(enemy_pos.x, direction, _enemy_state(i), enemy_state_time[i], dx, sees_hero, patrol, profile, chase_speed_mult, delta)
			enemy_pos.x = float(decision["x"])
			enemy_positions[i] = enemy_pos
			enemy_directions[i] = float(decision["direction"])
			_set_enemy_state(i, String(decision["state"]))
			continue
		var retreat_range: float = float(profile.get("retreat_range", 0.0))
		var retreat_speed: float = float(profile.get("retreat_speed", 40.0)) * retreat_speed_mult

		# Tripa Seca nao fica colado no jogador depois de atacar. Ele recupera
		# espaco dentro do proprio trecho de patrulha, criando ritmo de duelo.
		if enemy_recovery[i] > 0.0 and (same_floor or stage_data.number==2):
			if stage_data.number==2:
				_set_enemy_state(i,"idle")
				continue # clear recovery window; do not moonwalk or hit twice
			_set_enemy_state(i, "walk")
			direction = -1.0 if dx > 0.0 else 1.0
			enemy_pos.x = clampf(enemy_pos.x + direction * retreat_speed * delta, patrol.x, patrol.y)
			enemy_positions[i] = enemy_pos
			enemy_directions[i] = 1.0 if dx > 0.0 else -1.0
			continue

		# Se o Chapolin entra dentro do espaco minimo, o Tripa recua antes de
		# preparar outro ataque. Capangas comuns podem manter retreat_range=0.
		if _is_demo_villain(i) and same_floor and retreat_range > 0.0 and absf(dx) < retreat_range and enemy_attack_cooldown[i] > 0.0:
			_set_enemy_state(i, "walk")
			direction = -1.0 if dx > 0.0 else 1.0
			enemy_pos.x = clampf(enemy_pos.x + direction * retreat_speed * delta, patrol.x, patrol.y)
			enemy_positions[i] = enemy_pos
			enemy_directions[i] = 1.0 if dx > 0.0 else -1.0
			continue

		# Skittish actors retreat only AFTER the visible recovery window.
		if stage_data.number==2 and String(profile.get("role",""))=="skittish" and sees_hero and enemy_attack_windup[i]<=0.0 and enemy_attack_cooldown[i]>0.0 and absf(dx)<retreat_range:
			var away: float=-1.0 if dx>0.0 else 1.0
			var target: float=clampf(enemy_pos.x+away*retreat_speed*delta,patrol.x,patrol.y)
			var moved: float=F02Polish.clamp_patrol_x(enemy_pos,target,_enemy_collision_half_width(i),f02_blocks)
			f02_cast_running[i]=false
			f02_cast_stride[i]=F02Cast.advance_stride(f02_cast_stride[i],moved-enemy_pos.x,F02Cast.actor_for(i,kind),false,_enemy_collision_height(i))
			_set_enemy_state(i,"walk" if absf(moved-enemy_pos.x)>0.01 else "idle")
			enemy_pos.x=moved
			enemy_positions[i]=enemy_pos
			enemy_directions[i]=away
			continue

		if enemy_attack_windup[i] > 0.0 or (same_floor and absf(dx) <= attack_range and enemy_attack_cooldown[i] <= 0.0):
			if enemy_attack_windup[i] <= 0.0:
				direction = 1.0 if dx > 0.0 else -1.0
				enemy_attack_windup[i] = attack_windup
				_set_enemy_state(i, "alert")
			else:
				enemy_attack_windup[i] = maxf(0.0, enemy_attack_windup[i] - delta)
				if enemy_attack_windup[i] <= attack_windup * 0.48:
					_set_enemy_state(i, "attack")
				if enemy_attack_windup[i] <= 0.0:
					var enemy_attack_box: Rect2 = CombatGeometry.melee_hitbox(
						enemy_pos,
						int(direction),
						attack_range + 10.0,
						float(profile.get("attack_hit_height", 70.0)),
						2.0,
						float(profile.get("attack_hit_bottom_offset", 6.0))
					)
					var hero_hurtbox: Rect2 = CombatGeometry.hurtbox(
						hero_pos,
						_hero_collision_half_width(),
						_hero_collision_height()
					)
					if CombatGeometry.overlaps(enemy_attack_box, hero_hurtbox) and (stage_data.number!=2 or (clear_lane and absf(hero_pos.y-enemy_pos.y)<=52.0)):
						_take_damage(enemy_pos.x, _is_demo_villain(i))
						feedback.burst(enemy_pos + Vector2(float(direction) * 28.0, -72.0), "enemy")
						feedback.show_combat_caption("POW!")
						_add_camera_shake(4.0, 0.18)
					enemy_attack_cooldown[i] = attack_cooldown
					enemy_recovery[i] = float(profile.get("post_attack_recovery", 0.24))
			enemy_directions[i] = direction
			continue
		else:
			enemy_attack_windup[i] = 0.0

		if sees_hero and absf(dx) <= float(profile.get("preferred_range", 24.0)) and enemy_attack_cooldown[i] > 0.0:
			_set_enemy_state(i, "idle")
			enemy_directions[i] = 1.0 if dx > 0.0 else -1.0
			continue
		_set_enemy_state(i, "walk")
		var speed: float = float(profile.get("walk_speed", ENEMY_SPEED))
		if sees_hero:
			direction = 1.0 if dx > 0.0 else -1.0
			speed = float(profile.get("chase_speed", ENEMY_CHASE_SPEED)) * chase_speed_mult
		var old_x: float = enemy_pos.x
		enemy_pos.x += direction * speed * delta
		if enemy_pos.x >= patrol.y:
			enemy_pos.x = patrol.y
			direction = -1.0
		elif enemy_pos.x <= patrol.x:
			enemy_pos.x = patrol.x
			direction = 1.0
		if stage_data.number==2:
			var desired: float=enemy_pos.x
			enemy_pos.x=F02Polish.clamp_patrol_x(Vector2(old_x,enemy_pos.y),desired,_enemy_collision_half_width(i),f02_blocks)
			if absf(enemy_pos.x-desired)>0.01:
				direction=-direction
			if absf(enemy_pos.x-old_x)<=0.01:
				_set_enemy_state(i,"idle")
			f02_cast_running[i]=sees_hero and absf(enemy_pos.x-old_x)>0.01
			f02_cast_stride[i]=F02Cast.advance_stride(f02_cast_stride[i],enemy_pos.x-old_x,F02Cast.actor_for(i,kind),sees_hero,_enemy_collision_height(i))
		enemy_positions[i] = enemy_pos
		enemy_directions[i] = direction

func _cancel_tripa_volley(index: int) -> void:
	if tripa_volleys.has(index):
		tripa_volleys.erase(index)
		enemy_attack_cooldown[index] = maxf(enemy_attack_cooldown[index], 0.75)

func _tripa_scale_factor() -> float:
	return CharacterScale.calibrated_pixels_for_actor("ramon_valdes", STAND_HEIGHT) / TripaFrames.BODY_HEIGHT

func _tripa_begin_aim(index: int, volley: Dictionary) -> void:
	var dx: float = hero_pos.x - enemy_positions[index].x
	var direction: float = 1.0 if dx >= 0.0 else -1.0
	var remaining: Array = volley["remaining"]
	volley["low"] = bool(remaining.pop_front())
	volley["direction"] = direction
	volley["target_x"] = hero_pos.x
	volley["bank"] = (int(volley["bank"]) + 1) % 2
	enemy_directions[index] = direction
	_set_enemy_state(index, "aim")

func _update_tripa_volley(index: int, dx: float, sees_hero: bool) -> bool:
	if not tripa_frame_textures.has("draw") or not tripa_frame_textures.has("attack"):
		return false
	if not tripa_volleys.has(index):
		if not sees_hero or absf(dx) < TripaShots.MIN_RANGE or absf(dx) > TripaShots.MAX_RANGE or enemy_attack_cooldown[index] > 0.0:
			return false
		var pattern := F08.boss_pattern(enemy_phase[index],f08_boss_volleys) if _is_f08_boss(index) else TripaShots.pattern(enemy_phase[index])
		if _is_f08_boss(index):
			f08_boss_volleys+=1
		tripa_volleys[index] = {"remaining":pattern, "low": false, "direction": 1.0 if dx >= 0.0 else -1.0, "target_x": hero_pos.x, "bank": 1}
		enemy_directions[index] = float(tripa_volleys[index]["direction"])
		_set_enemy_state(index, "draw")
		return true
	var volley: Dictionary = tripa_volleys[index]
	var age: float = enemy_state_time[index]
	var state: String = _enemy_state(index)
	enemy_directions[index] = float(volley["direction"])
	match state:
		"draw":
			var draw_time: float=0.42 if _is_f08_boss(index) and enemy_phase[index]>=2 else TripaShots.DRAW_TIME
			if age >= draw_time:
				_tripa_begin_aim(index, volley)
		"aim":
			var aim_duration: float = TripaShots.AIM_TIME if enemy_phase[index] < 2 else (0.55 if _is_f08_boss(index) else 0.68)
			if age >= aim_duration:
				var feet: Vector2 = enemy_positions[index]
				var direction: float = float(volley["direction"])
				var origin: Vector2 = TripaShots.muzzle(feet, direction, _tripa_scale_factor())
				tripa_projectiles.append(TripaShots.projectile(origin, feet.y, direction, float(volley["target_x"]), bool(volley["low"])))
				_play_sfx("enemy")
				_set_enemy_state(index, "attack")
		"attack":
			if age >= TripaShots.SHOT_TIME:
				var remaining: Array = volley["remaining"]
				if not remaining.is_empty() and sees_hero and absf(dx) >= TripaShots.MIN_RANGE and absf(dx) <= TripaShots.MAX_RANGE:
					_tripa_begin_aim(index, volley)
				else:
					_set_enemy_state(index, "holster")
		"holster":
			var holster_time: float=0.43 if _is_f08_boss(index) and enemy_phase[index]>=2 else TripaShots.HOLSTER_TIME
			if age >= holster_time:
				tripa_volleys.erase(index)
				enemy_attack_cooldown[index] = (0.62 if enemy_phase[index]>=2 else 1.3) if _is_f08_boss(index) else randf_range(0.9, 1.45)
				_set_enemy_state(index, "idle")
		_:
			_cancel_tripa_volley(index)
			return false
	return true

func _tick_tripa_projectiles(delta: float) -> bool:
	var hit_hero := false
	if tripa_projectiles.is_empty():
		return false
	var solids: Array[Rect2] = []
	solids.append_array(ground_segments)
	solids.append_array(raised_platforms)
	solids.append_array(_f02_live_decks())
	solids.append_array(moving_platform_rects)
	solids.append_array(crates)
	if stage_data.number==8 and f08_boss_awake:
		for cover in F08.COVERS:
			solids.append(cover)
		solids.append(F08.ARENA_LEFT)
		solids.append(F08.ARENA_RIGHT)
	if not puzzle_gate_open:
		solids.append_array(puzzle_gates)
	if not _lever_gate_open():
		solids.append(lever_gate)
	for i in range(fragile_walls.size()):
		if not fragile_broken[i]:
			solids.append(fragile_walls[i])
	var body_height: float = _hero_collision_height()
	if is_crouching and not _nano_active():
		body_height = minf(body_height, TripaShots.CROUCH_PROJECTILE_HEIGHT)
	var hero_box: Rect2 = CombatGeometry.hurtbox(hero_pos, _hero_collision_half_width(), body_height)
	for i in range(tripa_projectiles.size() - 1, -1, -1):
		var shot: Dictionary = tripa_projectiles[i]
		var start: Vector2 = shot["pos"]
		var velocity: Vector2 = shot["vel"]
		var finish: Vector2 = start + velocity * delta
		var first_solid := 2.0
		for solid in solids:
			var t: float = TripaShots.hit_fraction(start, finish, solid)
			if t >= 0.0:
				first_solid = minf(first_solid, t)
		var hero_t: float = TripaShots.hit_fraction(start, finish, hero_box)
		if hero_t >= 0.0 and hero_t < first_solid:
			tripa_projectiles.remove_at(i)
			if hurt_grace <= 0.0 and not hit_hero:
				_take_damage(start.x - signf(velocity.x) * 12.0, false)
				hit_hero = true
			continue
		if first_solid <= 1.0:
			tripa_projectiles.remove_at(i)
			continue
		shot["pos"] = finish
		shot["life"] = float(shot["life"]) - delta
		if float(shot["life"]) <= 0.0 or finish.x < 0.0 or finish.x > stage_data.WORLD_WIDTH or finish.y > 360.0:
			tripa_projectiles.remove_at(i)
	return hit_hero

func _draw_tripa_projectiles() -> void:
	for shot in tripa_projectiles:
		var center: Vector2 = shot["pos"]
		var velocity: Vector2 = shot["vel"]
		var direction: Vector2 = velocity.normalized()
		draw_line(center - direction * 11.0, center, Color(1.0, 0.40, 0.12, 0.52), 4.0, true)
		draw_line(center - direction * 6.0, center, Color("#ffbf46"), 3.0, true)
		draw_circle(center, 2.6, Color("#fff5b0"))
		draw_circle(center, 1.3, Color.WHITE)

func _obstacle_position(obstacle: Vector3, index: int) -> Vector2:
	if stage_data.number==2:
		return F02Premium.rolling_center(obstacle,index,hazard_clock,OBSTACLE_RADIUS)
	var center_x: float = (obstacle.x + obstacle.y) * 0.5
	var amplitude: float = (obstacle.y - obstacle.x) * 0.5
	var phase: float = hazard_clock * 1.75 + float(index) * 1.8
	return Vector2(center_x + sin(phase) * amplitude, obstacle.z - OBSTACLE_RADIUS)

func _check_threat_collisions(previous_foot_y: float, delta: float) -> bool:
	if _tick_tripa_projectiles(delta):
		return true
	if hurt_grace > 0.0 or stage_complete:
		return false
	var hero_height: float = _hero_collision_height()
	var hero_width: float = _hero_collision_half_width()
	var hero_box: Rect2 = CombatGeometry.hurtbox(hero_pos, hero_width, hero_height)
	if stage_data.number==9 and not game_over:
		var impact := F09Art.hazard_hit(hero_box,hero_pos,hazard_clock,lever_states)
		if impact.is_finite():
			_take_damage(impact.x,false)
			return true
	if stage_data.number==8 and not game_over:
		var impact := F08Hazards.hit(hero_box,hero_pos,hazard_clock,lever_states)
		if impact.is_finite():
			_take_damage(impact.x,false)
			return true
	if stage_data.number==6 and not game_over:
		var impact := F06Hazards.hit(hero_box,hero_pos,hazard_clock)
		if impact.is_finite():
			_take_damage(impact.x,false)
			return true
	if stage_data.number==7 and not game_over:
		var impact := F07Setpieces.hit(hero_box,hero_pos,hazard_clock)
		if impact.is_finite():
			_take_damage(impact.x,false)
			return true
	for i in range(enemy_positions.size()):
		if not enemy_active[i] or _f02_drop_pending(i):
			continue
		if enemy_stun[i] > 0.0:
			# Figurantes paralisados nao causam dano por contato.
			continue
		var enemy_pos: Vector2 = enemy_positions[i]
		var enemy_height: float = _enemy_collision_height(i)
		var enemy_half_width: float = _enemy_collision_half_width(i)
		var enemy_top: float = enemy_pos.y - enemy_height
		var enemy_box: Rect2 = CombatGeometry.hurtbox(enemy_pos, enemy_half_width, enemy_height)
		if not CombatGeometry.overlaps(hero_box, enemy_box):
			continue
		# Todos os inimigos usam ataque anunciado; contato lateral nao causa dano.
		if not (previous_foot_y <= enemy_top + 6.0 and hero_pos.y > previous_foot_y + 0.1):
			continue
		# Ao cair de cima, vence o inimigo e ganha rebote.
		# O dano lateral vem apenas do golpe anunciado.
		if previous_foot_y <= enemy_top + 6.0 and hero_pos.y > previous_foot_y + 0.1:
			_enemy_take_hit(i, 1, 20.0, 0.38, "TUM!")
			hero_pos.y = enemy_top - 3.0
			grounded = false
			vertical_speed = ENEMY_STOMP_BOUNCE
			air_time = 0.0
			landing_timer = 0.0
			return false
	if stage_data.number==2:
		for i in range(f02_falling_props.size()):
			if not F02Stunts.hazard_enabled(f02_stunts_done,"fall",i):
				continue
			var spec: Vector4=f02_falling_props[i]
			if i<f02_fall_age.size() and absf(hero_pos.x-spec.x)<55.0 and F02Hazard.hits_lane(spec,f02_fall_age[i],hero_box,hero_pos.y):
				_take_damage(spec.x,false)
				return true
	for i in range(moving_obstacles.size()):
		if stage_data.number==2 and not F02Stunts.hazard_enabled(f02_stunts_done,"roll",i):
			continue
		var center: Vector2 = _obstacle_position(moving_obstacles[i], i)
		var obstacle_box := Rect2(center.x - OBSTACLE_RADIUS, center.y - OBSTACLE_RADIUS, OBSTACLE_RADIUS * 2.0, OBSTACLE_RADIUS * 2.0)
		if CombatGeometry.overlaps(hero_box, obstacle_box):
			_take_damage(center.x, true)
			return true
	return false

func _take_damage(source_x: float, heavy: bool = false) -> void:
	if _defeat_active() or _get_up_active() or _hammer_special_active() or strong_knockback_active:
		return
	if hurt_grace > 0.0 or game_over or stage_complete:
		return
	checkpoint_love_state["remaining"] = 0.0
	checkpoint_love_state["hold"] = 0.0
	if _ability_pose_locked():
		_cancel_pending_sandwich()
		pending_lever_index=-1
		valve_turn_index=-1
		ability_animation_timer = 0.0
		ability_animation_state = ""
	# F02: shield/active-tool loss; F01 baseline keeps its original rule.
	var absorbed: bool = stage_data.number==2 and _f02_damage_active_tool()
	if not absorbed:
		health -= 1
	damage_taken_count += 1
	strong_knockback_active = heavy and hero_animation_textures.has("knockback")
	hurt_animation_timer = AnimCatalog.THROW_SECONDS if strong_knockback_active else HURT_ANIMATION_HOLD
	hurt_visual_facing = AnimCatalog.hurt_facing(hero_pos.x, source_x, facing)
	facing = hurt_visual_facing
	current_animation = "knockback" if strong_knockback_active else "hurt"
	animation_time = 0.0
	hammer_swing_time = 0.0
	horizontal_velocity = 0.0
	jump_buffer_timer = 0.0
	combo_step = 0
	combo_timer = 0.0
	combo_display_timer = 0.0
	combat_attack_step = 0
	combat_attack_state = ""
	combat_facing = facing
	combat_hit_pending = false
	combat_input_lock = 0.0
	combat_input_buffer = 0.0
	combat_combo_queue = 0
	hitstop_time = 0.0
	hammer_tool_swinging = false
	_mark_save_dirty()
	feedback.burst(hero_pos + Vector2(0.0, -48.0), "hurt", "MARRETA PROTEGEU!" if absorbed else "-1 CORACAO")
	hitstop_time = maxf(hitstop_time, HITSTOP_HEAVY)
	if strong_knockback_active:
		_add_camera_shake(7.0, 0.30)
	else:
		_add_camera_shake(5.2, 0.24)
	_play_sfx("hurt")
	if health <= 0:
		_lose_life()
		return
	# Protecao e recuo apenas quando ainda ha coracoes.
	ledge_hanging = false
	ledge_climbing = false
	hurt_grace = DAMAGE_GRACE
	damage_knockback_vx = -float(hurt_visual_facing) * (AnimCatalog.THROW_SPEED_X if strong_knockback_active else DAMAGE_KNOCKBACK)
	vertical_speed = AnimCatalog.THROW_SPEED_Y if strong_knockback_active else DAMAGE_RECOIL_UP
	jump_cut_requested = false
	buffered_short_jump = false
	grounded = false
	swinging = false
	climbing = false
	rope_release_vx = 0.0
	running = false
	is_crouching = false
	_reset_crouch_visuals()
	run_hold_time = 0.0
	landing_timer = 0.0
	air_time = 0.0
	jump_requested = false
	queue_redraw()

func _get_up_active() -> bool:
	return get_up_elapsed >= 0.0

func _update_get_up(delta: float) -> void:
	# O renascimento ja foi contabilizado; nao avanca inimigos nem cronometro.
	feedback.tick(delta)
	camera_shake_time = maxf(0.0, camera_shake_time - delta)
	camera_shake_strength = move_toward(camera_shake_strength, 0.0, CAMERA_SHAKE_DECAY * delta)
	get_up_elapsed = AnimCatalog.get_up_advance(get_up_elapsed, delta)
	animation_time = get_up_elapsed
	_update_camera(delta)
	if get_up_elapsed >= AnimCatalog.GET_UP_SECONDS:
		get_up_elapsed = -1.0
		current_animation = "idle"
		animation_time = 0.0
		hurt_grace = DAMAGE_GRACE
		_clear_gameplay_input()
	queue_redraw()

func _defeat_active() -> bool:
	return defeat_elapsed >= 0.0

func _lose_life(void_fall: bool = false) -> void:
	swimming=false
	swim_phase=0.0
	swim_reentry=0.0
	checkpoint_auto_remaining=0.0
	checkpoint_auto_index=-1
	pending_lever_index=-1
	valve_turn_index=-1
	if _defeat_active() or _get_up_active() or game_over:
		return
	strong_knockback_active = false
	hurt_animation_timer = 0.0
	_cancel_pending_sandwich()
	nano_grow_elapsed = -1.0
	nano_shrink_elapsed = -1.0
	hammer_special_elapsed = -1.0
	ability_animation_timer = 0.0
	ability_animation_state = ""
	lives = maxi(0, lives - 1)
	lives_lost_count += 1
	health = 0
	combo_step = 0
	combo_timer = 0.0
	combo_display_timer = 0.0
	combat_attack_step = 0
	combat_attack_state = ""
	combat_facing = facing
	combat_hit_pending = false
	combat_input_lock = 0.0
	combat_input_buffer = 0.0
	combat_combo_queue = 0
	hammer_swing_time = 0.0
	hammer_tool_swinging = false
	horn_effect_time = 0.0
	damage_knockback_vx = 0.0
	horizontal_velocity = 0.0
	ledge_hanging = false
	ledge_climbing = false
	running = false
	swinging = false
	climbing = false
	is_crouching = false
	_reset_crouch_visuals()
	hurt_grace = 0.0
	_clear_gameplay_input()
	current_animation = "death"
	animation_time = 0.0
	if void_fall:
		_finish_defeat()
		return
	grounded = grounded and _has_support(hero_pos.x, hero_pos.y)
	vertical_speed = 0.0 if grounded else maxf(0.0, vertical_speed)
	defeat_elapsed = 0.0
	_mark_save_dirty()
	queue_redraw()

func _update_defeat(delta: float) -> void:
	feedback.tick(delta)
	camera_shake_time = maxf(0.0, camera_shake_time - delta)
	camera_shake_strength = move_toward(camera_shake_strength, 0.0, CAMERA_SHAKE_DECAY * delta)
	if not grounded:
		var last_y := hero_pos.y
		vertical_speed += GRAVITY * delta
		var next_y := last_y + vertical_speed * delta
		var surface := _find_landing_surface(last_y, next_y, hero_pos.x)
		if surface < INF:
			hero_pos.y = surface
			vertical_speed = 0.0
			grounded = true
		else:
			hero_pos.y = next_y
		if hero_pos.y > _stage_fall_limit():
			_finish_defeat()
			return
	var previous := defeat_elapsed
	defeat_elapsed = AnimCatalog.defeat_advance(previous, delta, grounded)
	animation_time = defeat_elapsed
	if AnimCatalog.defeat_impact_crossed(previous, defeat_elapsed):
		feedback.burst(hero_pos + Vector2(0.0, -2.0), "land")
		_play_sfx("land")
		_add_camera_shake(3.5, 0.16)
	_update_camera(delta)
	if defeat_elapsed >= AnimCatalog.DEFEAT_SECONDS:
		_finish_defeat()
	queue_redraw()

func _finish_defeat() -> void:
	defeat_elapsed = -1.0
	_clear_gameplay_input()
	if lives == 0:
		game_over = true
		current_animation = "death"
		animation_time = AnimCatalog.DEFEAT_SECONDS
		vertical_speed = 0.0
	else:
		health = MAX_HEALTH
		_respawn()
		if hero_animation_textures.has("get_up"):
			get_up_elapsed = 0.0
			current_animation = "get_up"
		else:
			current_animation = "idle"
		animation_time = 0.0
	_mark_save_dirty()
	queue_redraw()

func _nano_active() -> bool:
	return nano_remaining > 0.0 or nano_body_scale < 0.9999

func _nano_shrinking() -> bool:
	return nano_shrink_elapsed >= 0.0

func _nano_growing() -> bool:
	return nano_grow_elapsed >= 0.0

func _ability_pose_locked() -> bool:
	return _nano_shrinking() or _nano_growing() or (ability_animation_timer > 0.0 and ability_animation_state in ["horn", "nano", "eat_sandwich", "lever_pull", "lever_push", "valve_turn", "button_press"])

func _hero_collision_height() -> float:
	if swimming:return Recovered.SWIM_HEIGHT*nano_body_scale
	if ledge_hanging:
		return LEDGE_HANG_DEPTH + 4.0
	if _nano_active():
		return STAND_HEIGHT * nano_body_scale
	if is_crouching and crawling:
		return AnimCatalog.CRAWL_HEIGHT
	return CROUCH_HEIGHT if is_crouching else STAND_HEIGHT

func _hero_collision_half_width() -> float:
	if swimming:return Recovered.SWIM_WIDTH*nano_body_scale
	return HERO_HALF_WIDTH * nano_body_scale if _nano_active() else HERO_HALF_WIDTH

func _inside_nano_passage() -> bool:
	# So mantem o efeito ativo enquanto o personagem esta abaixo do telhado.
	for tunnel in nano_tunnels:
		if hero_pos.y > tunnel.end.y and hero_pos.x + HERO_HALF_WIDTH > tunnel.position.x and hero_pos.x - HERO_HALF_WIDTH < tunnel.end.x:
			return true
	return false

func _nano_growth_clear() -> bool:
	if swinging or climbing or ledge_hanging or ledge_climbing or _inside_nano_passage() or _under_low_beam(hero_pos.x, hero_pos.y):
		return false
	if hero_pos.x < HERO_HALF_WIDTH or hero_pos.x > stage_data.WORLD_WIDTH - HERO_HALF_WIDTH:
		return false
	if not _ledge_destination_is_clear(hero_pos):
		return false
	var bounds := Rect2(hero_pos.x - HERO_HALF_WIDTH, hero_pos.y - STAND_HEIGHT, HERO_HALF_WIDTH * 2.0, STAND_HEIGHT - 1.0)
	for surface in raised_platforms + moving_platform_rects + ground_segments + _f02_live_decks():
		if bounds.intersects(surface):
			return false
	return true

func _update_nano_timer(delta: float) -> void:
	# Relogio compartilhado pela pose, escala fisica e zoom. Os nove segundos
	# de efeito comecam somente apos o encolhimento completo.
	if _nano_shrinking():
		nano_shrink_elapsed = minf(AnimCatalog.NANO_RESIZE_SECONDS, nano_shrink_elapsed + delta)
		nano_body_scale = AnimCatalog.nano_shrink_scale(nano_shrink_elapsed, nano_scale)
		if nano_shrink_elapsed >= AnimCatalog.NANO_RESIZE_SECONDS:
			nano_shrink_elapsed = -1.0
		return
	if nano_remaining <= 0.0 and nano_body_scale >= 1.0 and not _nano_growing():
		return
	nano_remaining = maxf(0.0, nano_remaining - delta)
	if nano_remaining > 0.0:
		nano_body_scale = AnimCatalog.nano_resize(nano_body_scale, nano_scale, nano_scale, delta)
		return
	# Aguarda apoio e espaco para o corpo adulto; nao interrompe um golpe.
	var busy := hammer_swing_time > 0.0 or combat_hit_pending or hurt_animation_timer > 0.0 or absf(damage_knockback_vx) > 0.1 or ability_animation_timer > 0.0
	var safe := AnimCatalog.nano_growth_ready(grounded and _has_support(hero_pos.x, hero_pos.y), _nano_growth_clear(), busy)
	if not safe:
		# Se uma plataforma mudar durante a transicao, volta ao tamanho seguro.
		nano_grow_elapsed = -1.0
		nano_remaining = 0.12
		nano_body_scale = nano_scale
		return
	if not _nano_growing():
		nano_grow_elapsed = 0.0
		nano_body_scale = nano_scale
		horizontal_velocity = 0.0
		jump_requested = false
		jump_buffer_timer = 0.0
		combat_input_buffer = 0.0
		combat_combo_queue = 0
		return
	nano_grow_elapsed = minf(AnimCatalog.NANO_RESIZE_SECONDS, nano_grow_elapsed + delta)
	nano_body_scale = AnimCatalog.nano_grow_scale(nano_grow_elapsed, nano_scale)
	if nano_grow_elapsed >= AnimCatalog.NANO_RESIZE_SECONDS:
		nano_body_scale = 1.0
		nano_grow_elapsed = -1.0

func _use_nano() -> void:
	if swimming:return
	if _hammer_special_active() or ability_animation_timer > 0.0:
		return
	if pause_menu_open or title_active or story_active or game_over or stage_complete or not nano_unlocked or nano_charges <= 0 or _nano_active() or combat_hit_pending or hammer_swing_time > 0.0 or hurt_animation_timer > 0.0 or ledge_hanging or ledge_climbing:
		return
	if swinging or climbing or not grounded or _under_low_beam(hero_pos.x, hero_pos.y):
		return
	if not hero_animation_textures.has("nano"):
		push_warning("NANICOLINA: atlas aprovado indisponivel")
		return
	ability_animation_state = "nano"
	ability_animation_timer = AnimCatalog.NANO_DRINK_SECONDS
	current_animation = "nano"
	animation_time = 0.0
	horizontal_velocity = 0.0
	is_crouching = false
	_reset_crouch_visuals()
	running = false
	run_hold_time = 0.0
	run_start_timer = 0.0
	run_stop_timer = 0.0
	jump_requested = false
	jump_buffer_timer = 0.0
	combat_input_buffer = 0.0
	combat_combo_queue = 0
	queue_redraw()

func _activate_nanicolina() -> void:
	if nano_charges <= 0 or not nano_unlocked:
		return
	if stage_data.number==2:
		f02_active_tool="nano"
	nano_charges -= 1
	_mark_save_dirty()
	feedback.burst(hero_pos + Vector2(0.0, -39.0), "nano", "NANICOLINA")
	_play_sfx("nano")
	nano_remaining = nano_duration
	nano_grow_elapsed = -1.0
	nano_shrink_elapsed = 0.0
	nano_body_scale = 1.0
	horizontal_velocity = 0.0
	jump_requested = false
	jump_buffer_timer = 0.0

func _collect_nano_pickups() -> void:
	for i in range(nano_pickups.size()):
		if nano_pickup_collected[i] and (stage_data.number==2 or nano_charges > 0 or _nano_active()):
			continue
		var pickup: Vector2 = nano_pickups[i]
		if absf(hero_pos.x - pickup.x) <= 24.0 and pickup.y >= hero_pos.y - _hero_collision_height() - 10.0 and pickup.y <= hero_pos.y + 10.0:
			nano_pickup_collected[i] = true
			_mark_save_dirty()
			nano_unlocked = true
			nano_charges = nano_max_charges
			feedback.burst(pickup, "pickup", "NANICOLINA +3")
			_play_sfx("pickup")

func _enemy_take_hit(index: int, damage: int, knockback: float, stun_time: float, caption: String) -> bool:
	if index < 0 or index >= enemy_positions.size() or not enemy_active[index] or _f02_drop_pending(index):
		return false
	if _is_f08_boss(index) and (not f08_boss_awake or f08_boss_retreating or (enemy_health[index]<=3 and enemy_phase[index]==1)):
		return false
	_cancel_tripa_volley(index)
	enemy_health[index] = maxi(0, enemy_health[index] - damage)
	enemy_stun[index] = maxf(enemy_stun[index], stun_time)
	enemy_hit_flash[index] = 0.12
	enemy_attack_windup[index] = 0.0
	enemy_knockback[index] = float(combat_facing if hammer_swing_time > 0.0 else facing) * knockback * 8.0
	_set_enemy_state(index, "hurt")
	var enemy_pos: Vector2 = enemy_positions[index]
	feedback.burst(enemy_pos + Vector2(0.0, -32.0), "enemy")
	feedback.show_combat_caption(caption)
	if enemy_health[index] <= 0:
		enemy_active[index] = false
		if _is_f08_boss(index):
			f08_boss_awake=false
			f08_boss_captured=true
			enemy_stun[index]=0.0
			enemy_knockback[index]=0.0
			enemy_death_timer[index]=0.0
			_set_enemy_state(index,"idle")
			tripa_projectiles.clear()
			feedback.burst(enemy_pos-Vector2(0,90),"checkpoint","TRIPA SECA SE RENDEU!")
			feedback.show_combat_caption("RENDIDO!")
			_play_sfx("checkpoint")
			return true
		if _is_demo_villain(index):
			tripa_projectiles.clear()
		enemy_stun[index] = 0.0
		enemy_knockback[index] = 0.0
		_set_enemy_state(index, "death")
		var kind: String = enemy_types[index] if index < enemy_types.size() else "capanga"
		var profile: Dictionary = CombatProfiles.enemy(kind)
		enemy_death_timer[index] = float(profile.get("death_duration", ENEMY_DEATH_DURATION))
		feedback.burst(enemy_pos + Vector2(0.0, -48.0), "enemy")
		feedback.show_combat_caption("DERROTADO!")
		hitstop_time = maxf(hitstop_time, HITSTOP_HEAVY)
		_add_camera_shake(5.2 if _is_demo_villain(index) else 3.2, 0.22)
		_play_sfx("enemy")
		_mark_save_dirty()
		return true
	hitstop_time = maxf(hitstop_time, HITSTOP_LIGHT if damage <= 1 else HITSTOP_HEAVY)
	_add_camera_shake(2.6 if damage <= 1 else 4.0, 0.12)
	_play_sfx("enemy")
	return false

func _resolve_combo_hit() -> void:
	if not combat_hit_pending:
		return
	combat_hit_pending = false
	combo_last_hit = false
	var attack_step: int = clampi(combat_attack_step, 1, COMBO_MAX)
	var attack_state: String = combat_attack_state if not combat_attack_state.is_empty() else "attack_%d" % attack_step
	var attack_profile: Dictionary = CombatProfiles.hero_attack(attack_state)
	var attack_reach: float = float(attack_profile.get("reach", COMBO_REACH))
	var attack_height: float = float(attack_profile.get("hit_height", 56.0))
	var bottom_offset: float = float(attack_profile.get("hit_bottom_offset", 8.0))
	var attack_box: Rect2 = CombatGeometry.melee_hitbox(
		hero_pos,
		combat_facing,
		attack_reach,
		attack_height,
		4.0,
		bottom_offset
	)
	for i in range(enemy_positions.size()):
		if not enemy_active[i]:
			continue
		var enemy_box: Rect2 = CombatGeometry.hurtbox(
			enemy_positions[i],
			_enemy_collision_half_width(i),
			_enemy_collision_height(i),
			2.0,
			2.0
		)
		if not CombatGeometry.overlaps(attack_box, enemy_box):
			continue
		combo_last_hit = true
		_enemy_take_hit(
			i,
			int(attack_profile.get("damage", 1)),
			float(attack_profile.get("knockback", COMBO_KNOCKBACK)),
			float(attack_profile.get("stun", COMBO_HIT_STUN)),
			String(attack_profile.get("caption", "HIT!"))
		)
		break

	if stage_data.number==2:
		if _break_f02_barrels(attack_box):
			combo_last_hit=true
		if _hit_f02_stunts(attack_box):
			combo_last_hit=true
		if _break_f02_cardboard(attack_box):
			combo_last_hit=true
	if stage_data.number in [8,9]:
		for i in range(fragile_walls.size()):
			if fragile_broken[i] or not attack_box.intersects(fragile_walls[i]):
				continue
			fragile_broken[i]=true
			break_effects[i]=BREAK_EFFECT_SECONDS
			feedback.burst(fragile_walls[i].get_center(),"wood","VENEZIANA SECRETA!")
			_play_sfx("f02_wood_break")
			combo_last_hit=true
			break
	if not combo_last_hit:
		# A miss does not erase the next physical attack press.
		feedback.burst(hero_pos + Vector2(float(combat_facing) * 34.0, -38.0), "jump")
	_add_camera_shake(1.0 if attack_step < 3 else 2.0, 0.10)
	if attack_state == "air_attack" and combo_last_hit:
		vertical_speed = minf(vertical_speed, -145.0)
		air_time = 0.0
	queue_redraw()

# Input advances a three-strike chain regardless of contact. Queued commands
# are actual presses, never generated by the animation or by button hold.
func _can_accept_combat() -> bool:
	return not (swimming or _hammer_special_active() or _ability_pose_locked() or pause_menu_open or title_active or story_active or stage_complete or game_over or stage_loading or swinging or climbing or ledge_hanging or ledge_climbing or hurt_animation_timer > 0.0 or _defeat_active() or _get_up_active())

func _combat_busy() -> bool:
	return combat_input_lock > 0.0 or hammer_swing_time > 0.0 or combat_hit_pending or hammer_tool_swinging

func _tick_combat(delta: float) -> void:
	var hit_remaining := AnimCatalog.combo_hit_remaining(combat_attack_state, HAMMER_SWING_DURATION)
	var previous_swing_time := hammer_swing_time
	hammer_swing_time = maxf(0.0, hammer_swing_time - delta)
	combat_input_lock = maxf(0.0, combat_input_lock - delta)
	combat_input_buffer = maxf(0.0, combat_input_buffer - delta)
	combo_timer = maxf(0.0, combo_timer - delta)
	combo_display_timer = maxf(0.0, combo_display_timer - delta)
	# Leaving the ground breaks a standing combo, without changing the
	# existing aerial attack or the contact of an already launched punch.
	if not grounded:
		combat_combo_queue = 0
		combo_timer = 0.0
	# Resolve contact once, even if a slow frame crosses the impact threshold.
	if combat_hit_pending and previous_swing_time > hit_remaining and hammer_swing_time <= hit_remaining:
		_resolve_combo_hit()
	if previous_swing_time > 0.0 and hammer_swing_time <= 0.0:
		hammer_tool_swinging = false
		if combat_attack_state == "attack_3":
			# Finisher ends this chain. Extra presses during the kick do not
			# create a hidden fourth strike or restart the combo.
			combo_timer = 0.0
			combat_combo_queue = 0
	if combat_combo_queue > 0:
		if not grounded or not _can_accept_combat():
			combat_combo_queue = 0
		elif not _combat_busy():
			if AnimCatalog.is_ground_combo(combat_attack_state) and combat_attack_step < COMBO_MAX:
				combat_combo_queue -= 1
				_start_ground_combo(combat_attack_step + 1)
			else:
				combat_combo_queue = 0
	# Retain the pre-existing one-shot buffer for air attacks and compatibility.
	elif combat_input_buffer > 0.0 and not _combat_busy():
		combat_input_buffer = 0.0
		_perform_combo_attack()
	if combo_timer <= 0.0 and hammer_swing_time <= 0.0:
		combo_step = 0

func _perform_combo_attack() -> void:
	if not _can_accept_combat():
		return
	if not grounded:
		combat_combo_queue = 0
		_perform_air_attack()
		return
	if _combat_busy():
		if AnimCatalog.is_ground_combo(combat_attack_state) and not hammer_tool_swinging and hammer_swing_time > 0.0:
			# Two rapid taps during the first punch reserve precisely punch 2
			# and kick 3; one rapid tap reserves only punch 2.
			var slots := maxi(0, COMBO_MAX - combat_attack_step)
			combat_combo_queue = mini(slots, combat_combo_queue + 1)
		else:
			combat_input_buffer = COMBAT_INPUT_BUFFER
		return
	combat_combo_queue = 0
	var next_step := 1 if combo_timer <= 0.0 or combo_step >= COMBO_MAX else combo_step + 1
	_start_ground_combo(next_step)

func _start_ground_combo(step: int) -> void:
	combo_step = clampi(step, 1, COMBO_MAX)
	combat_attack_step = combo_step
	combat_attack_state = "attack_%d" % combo_step
	combat_facing = facing
	combo_timer = COMBO_WINDOW
	combo_display_timer = COMBO_WINDOW
	combo_last_hit = false
	hammer_tool_swinging = false
	combat_hit_pending = true
	combat_input_buffer = 0.0
	combat_input_lock = COMBAT_INPUT_LOCK
	hammer_swing_time = AnimCatalog.combo_duration(combat_attack_state, HAMMER_SWING_DURATION)
	queue_redraw()

func _perform_air_attack() -> void:
	if _hammer_special_active() or _ability_pose_locked() or hurt_animation_timer > 0.0:
		return
	if grounded or air_attack_used or stage_complete or game_over:
		return
	if combat_input_lock > 0.0 or hammer_swing_time > 0.0 or combat_hit_pending or hammer_tool_swinging:
		combat_input_buffer = COMBAT_INPUT_BUFFER
		return
	air_attack_used = true
	combat_attack_step = 1
	combat_attack_state = "air_attack"
	combat_facing = facing
	combo_step = 0
	combo_timer = 0.0
	combo_display_timer = 0.0
	combat_hit_pending = true
	combat_input_lock = COMBAT_INPUT_LOCK
	hammer_tool_swinging = false
	hammer_swing_time = HAMMER_SWING_DURATION
	current_animation = "air_attack"
	animation_time = 0.0
	queue_redraw()

func _hammer_special_active() -> bool:
	return hammer_special_elapsed >= 0.0

func _hammer_special_assets_ready() -> bool:
	return hammer_flight_texture != null and hero_animation_textures.has("hammer_call") and hero_animation_textures.has("hammer_attack") and hero_animation_textures.has("hammer_release")

func _use_hammer() -> void:
	if swimming:return
	if _hammer_special_active() or _ability_pose_locked() or pause_menu_open or title_active or story_active or stage_complete or game_over or not hammer_unlocked or hammer_cooldown > 0.0 or combat_hit_pending or hammer_swing_time > 0.0 or swinging or climbing or ledge_hanging or ledge_climbing or hurt_animation_timer > 0.0:
		return
	# O golpe cinematografico precisa de apoio e espaco para o arco da marreta.
	if not grounded or _nano_active() or _under_low_beam(hero_pos.x, hero_pos.y):
		return
	if not _hammer_special_assets_ready():
		push_warning("MARRETA: atlas especial indisponivel")
		return
	if stage_data.number==2:
		f02_active_tool="hammer"
	hammer_cooldown = HAMMER_COOLDOWN
	hammer_special_elapsed = 0.0
	hammer_swing_time = 0.0
	hammer_tool_swinging = false
	combat_attack_step = 0
	combat_attack_state = ""
	combat_facing = facing
	combat_hit_pending = false
	combat_input_lock = 0.0
	combat_input_buffer = 0.0
	combat_combo_queue = 0
	combo_step = 0
	combo_timer = 0.0
	combo_display_timer = 0.0
	horizontal_velocity = 0.0
	vertical_speed = 0.0
	damage_knockback_vx = 0.0
	running = false
	is_crouching = false
	_reset_crouch_visuals()
	run_hold_time = 0.0
	run_start_timer = 0.0
	run_stop_timer = 0.0
	was_running_last_frame = false
	hitstop_time = 0.0
	current_animation = "hammer_call"
	animation_time = 0.0
	_clear_gameplay_input()
	queue_redraw()

func _update_hammer_special(delta: float) -> void:
	var previous := hammer_special_elapsed
	hammer_special_elapsed = minf(AnimCatalog.HAMMER_SPECIAL_SECONDS, previous + delta)
	# Somente efeitos do especial e tremor continuam; os inimigos, plataformas,
	# perigos, cronometro e todos os demais sistemas ficam congelados.
	feedback.tick(delta)
	camera_shake_time = maxf(0.0, camera_shake_time - delta)
	camera_shake_strength = move_toward(camera_shake_strength, 0.0, CAMERA_SHAKE_DECAY * delta)
	if AnimCatalog.hammer_crossed(previous, hammer_special_elapsed, AnimCatalog.HAMMER_WHISTLE_AT):
		_play_sfx("hammer_whistle")
	if AnimCatalog.hammer_crossed(previous, hammer_special_elapsed, AnimCatalog.HAMMER_IMPACT_AT):
		_resolve_hammer_special_impact()
	current_animation = AnimCatalog.hammer_special_state(hammer_special_elapsed)
	if hammer_special_elapsed >= AnimCatalog.HAMMER_SPECIAL_SECONDS:
		hammer_special_elapsed = -1.0
		hammer_cooldown = HAMMER_COOLDOWN
		hitstop_time = 0.0
		current_animation = "idle"
		animation_time = 0.0
		_clear_gameplay_input()
	queue_redraw()

func _resolve_hammer_special_impact() -> void:
	_play_sfx("hammer")
	var hammer_profile: Dictionary = CombatProfiles.hero_attack("hammer")
	var hammer_box: Rect2 = CombatGeometry.melee_hitbox(
		hero_pos,
		combat_facing,
		float(hammer_profile.get("reach", HAMMER_REACH)),
		float(hammer_profile.get("hit_height", 70.0)),
		4.0,
		float(hammer_profile.get("hit_bottom_offset", 4.0))
	)
	for i in range(enemy_positions.size()):
		if not enemy_active[i]:
			continue
		var enemy_box: Rect2 = CombatGeometry.hurtbox(
			enemy_positions[i],
			_enemy_collision_half_width(i),
			_enemy_collision_height(i),
			2.0,
			2.0
		)
		if not CombatGeometry.overlaps(hammer_box, enemy_box):
			continue
		_enemy_take_hit(
			i,
			int(hammer_profile.get("damage", 2)),
			float(hammer_profile.get("knockback", COMBO_FINISH_KNOCKBACK)),
			float(hammer_profile.get("stun", COMBO_FINISH_STUN)),
			String(hammer_profile.get("caption", "MARRETA!"))
		)
		# Impacto confirmado: tremor forte e curto, inclusive contra o chefe.
		_add_camera_shake(7.5, 0.28)
		break
	if stage_data.number==2:
		_break_f02_barrels(hammer_box)
		_hit_f02_stunts(hammer_box)
		_break_f02_cardboard(hammer_box)
	for i in range(fragile_walls.size()):
		if fragile_broken[i]:
			continue
		var wall: Rect2 = fragile_walls[i]
		var near_edge: float = wall.position.x if combat_facing > 0 else wall.end.x
		var forward: float = float(combat_facing) * (near_edge - hero_pos.x)
		var vertical_overlap: bool = hero_pos.y - _hero_collision_height() <= wall.end.y and hero_pos.y >= wall.position.y - 12.0
		if forward >= -5.0 and forward <= HAMMER_REACH and vertical_overlap:
			fragile_broken[i] = true
			break_effects[i] = BREAK_EFFECT_SECONDS
			_mark_save_dirty()
			feedback.burst(wall.get_center(), "wood", "SEGREDO!")
			_add_camera_shake(6.0, 0.24)
			break
	queue_redraw()

func _horn_animating() -> bool:
	return ability_animation_state == "horn" and ability_animation_timer > 0.0

func _use_horn() -> void:
	if swimming:return
	if _hammer_special_active() or ability_animation_timer > 0.0:
		return
	if pause_menu_open or title_active or story_active or stage_complete or game_over or not horn_unlocked or horn_charges <= 0 or horn_cooldown > 0.0 or swinging or climbing or ledge_hanging or ledge_climbing or combat_hit_pending or hammer_swing_time > 0.0 or hurt_animation_timer > 0.0:
		return
	if not grounded or _nano_active() or _under_low_beam(hero_pos.x, hero_pos.y):
		return
	if not hero_animation_textures.has("horn"):
		push_warning("CORNETA: atlas aprovado indisponivel")
		return
	horn_cooldown = HORN_COOLDOWN
	horn_blast_facing = facing
	ability_animation_state = "horn"
	ability_animation_timer = AnimCatalog.HORN_SECONDS
	current_animation = "horn"
	animation_time = 0.0
	horizontal_velocity = 0.0
	running = false
	is_crouching = false
	_reset_crouch_visuals()
	run_hold_time = 0.0
	run_start_timer = 0.0
	run_stop_timer = 0.0
	jump_requested = false
	jump_buffer_timer = 0.0
	combat_input_buffer = 0.0
	combat_combo_queue = 0
	queue_redraw()

func _resolve_horn_press() -> void:
	# A carga, o som, a onda e a paralisia acontecem no mesmo quadro.
	if horn_charges <= 0 or not horn_unlocked:
		return
	if stage_data.number==2:
		f02_active_tool="horn"
	horn_charges -= 1
	_mark_save_dirty()
	horn_blast_origin = AnimCatalog.horn_bell_position(hero_pos, horn_blast_facing)
	feedback.burst(horn_blast_origin, "horn")
	_play_sfx("horn")
	horn_effect_time = HORN_EFFECT_DURATION
	# Corneta nao elimina inimigos: paralisa os que estiverem na frente.
	for i in range(enemy_positions.size()):
		if not enemy_active[i]:
			continue
		var enemy_pos: Vector2 = enemy_positions[i]
		var forward: float = float(horn_blast_facing) * (enemy_pos.x - hero_pos.x)
		if forward >= -8.0 and forward <= HORN_RANGE and absf(enemy_pos.y - hero_pos.y) <= 68.0:
			var kind: String = enemy_types[i] if i < enemy_types.size() else "capanga"
			var profile: Dictionary = CombatProfiles.enemy(kind)
			var resistance: float = clampf(float(profile.get("horn_resistance", 1.0)), 0.15, 1.0)
			enemy_stun[i] = maxf(enemy_stun[i], horn_stun_seconds * resistance)
			enemy_attack_windup[i] = 0.0
	queue_redraw()

func _reset_f02_items() -> void:
	f02_barrels_broken.resize(F02Items.BARRELS.size())
	f02_barrels_broken.fill(false)
	f02_stunts_done.resize(F02Stunts.PROPS.size())
	f02_stunts_done.fill(false)
	_reset_f02_decks()
	_reset_f02_falls()
	f02_active_tool=""
	f02_dropped_hammer=Vector2(-1,-1)
	f02_hammer_recover_after=0.0
	var rng := RandomNumberGenerator.new()
	rng.randomize()
	for i in range(F02Items.RANDOM_FIRST,combat_pickups.size()):
		var p: Vector3 = combat_pickups[i]
		combat_pickups[i]=Vector3(p.x,p.y,F02Items.random_kind(rng))

func _reset_f02_decks() -> void:
	f02_deck_age.resize(F02Scenery.DECKS.size())
	f02_deck_recovery.resize(F02Scenery.DECKS.size())
	f02_deck_age.fill(0.0)
	f02_deck_recovery.fill(0.0)

func _f02_live_decks() -> Array[Rect2]:
	var result: Array[Rect2]=[]
	if stage_data.number==2:
		for i in range(f02_deck_recovery.size()):
			if f02_deck_recovery[i]<=0.0:
				result.append(F02Scenery.DECKS[i])
	return result

func _tick_f02_decks(delta: float) -> void:
	for i in range(f02_deck_age.size()):
		var surface: Rect2=F02Scenery.DECKS[i]
		if f02_deck_recovery[i]>0.0:
			f02_deck_recovery[i]=maxf(0.0,f02_deck_recovery[i]-delta)
			if f02_deck_recovery[i]<=0.0:
				var body:=Rect2(hero_pos.x-_hero_collision_half_width(),hero_pos.y-_hero_collision_height(),_hero_collision_half_width()*2.0,_hero_collision_height())
				if body.intersects(surface.grow(5.0)):
					f02_deck_recovery[i]=0.2
			continue
		if f02_deck_age[i]>0.0 or (grounded and _on_surface(hero_pos.x,hero_pos.y,surface)):
			f02_deck_age[i]+=delta
			if f02_deck_age[i]>=F02Scenery.WARNING_TIME:
				f02_deck_age[i]=0.0
				f02_deck_recovery[i]=F02Scenery.RECOVERY_TIME
				feedback.burst(surface.get_center(),"wood","CRAC!")
				feedback.scenery_fragments(surface.get_center(),false)
				_play_sfx("f02_crack")
				# Remove support immediately, including while standing still.
				if grounded and _on_surface(hero_pos.x,hero_pos.y,surface) and not _has_support(hero_pos.x,hero_pos.y):
					grounded=false
					vertical_speed=0.0

func _hit_f02_stunts(hit: Rect2) -> bool:
	if stage_data.number!=2:
		return false
	var changed:=false
	for i in range(F02Stunts.PROPS.size()):
		if F02Stunts.active(f02_stunts_done,i) or not hit.intersects(F02Stunts.bounds(i)):
			continue
		f02_stunts_done[i]=true
		changed=true
		feedback.burst(F02Stunts.bounds(i).get_center(),"pickup",F02Stunts.caption(i))
		_play_sfx("f02_clapper" if i==0 else "studio_dock")
		_mark_save_dirty()
	return changed

func _break_f02_cardboard(hit: Rect2) -> bool:
	if stage_data.number!=2:
		return false
	var changed:=false
	for i in range(fragile_walls.size()):
		if fragile_broken[i] or not hit.intersects(fragile_walls[i]):
			continue
		fragile_broken[i]=true
		break_effects[i]=BREAK_EFFECT_SECONDS
		feedback.burst(fragile_walls[i].get_center(),"wood","CORTINA SECRETA!" if i==F02Scenery.CURTAIN_PANEL else "CENÁRIO FALSO!")
		feedback.scenery_fragments(fragile_walls[i].get_center(),i==F02Scenery.CURTAIN_PANEL)
		_play_sfx("f02_cloth" if i==F02Scenery.CURTAIN_PANEL else "f02_wood_break")
		_mark_save_dirty()
		changed=true
	return changed

func _f02_medal_available(index: int) -> bool:
	return F02.medal_available(index,puzzle_gate_open) and F02Stunts.medal_available(f02_stunts_done,index)

func _f02_solid_barrels() -> Array[Rect2]:
	var solids: Array[Rect2]=[]
	if stage_data.number==2:
		for i in range(f02_barrels_broken.size()):
			if not f02_barrels_broken[i]:
				solids.append(F02Items.bounds(i))
	return solids

func _break_f02_barrels(hit: Rect2) -> bool:
	if stage_data.number!=2:
		return false
	var broke := false
	for i in range(f02_barrels_broken.size()):
		if f02_barrels_broken[i] or not hit.intersects(F02Items.bounds(i)):
			continue
		f02_barrels_broken[i]=true
		broke=true
		feedback.burst(F02Items.bounds(i).get_center(),"wood","ITEM REVELADO!")
		feedback.scenery_fragments(F02Items.bounds(i).get_center(),false)
		_add_camera_shake(2.2,0.12)
		_play_sfx("f02_wood_break")
		_mark_save_dirty()
	return broke

func _draw_f02_barrels() -> void:
	for i in range(f02_barrels_broken.size()):
		var rect: Rect2 = F02Items.bounds(i)
		if f02_barrels_broken[i] or not _studio_visible(rect.position.x,rect.size.x):
			continue
		var feet:=Vector2(rect.get_center().x,rect.end.y)
		F02Details.contact(self,feet,F02Details.shadow_surface(feet,[ground_segments,raised_platforms]),rect.size.x+12.0)
		if not art_reference_mode and f02_master.ready:
			f02_master.piece(self,"barrel",rect)
		elif not f02_art.piece(self,"cin_barrel",rect):
			F02Items.draw_barrel(self,rect)

func _award_f02_coins(amount: int,pos: Vector2) -> void:
	var before := lives
	golden_heart_bank+=maxi(0,amount)
	while golden_heart_bank>=golden_hearts_per_life and lives<MAX_STORED_LIVES:
		golden_heart_bank-=golden_hearts_per_life
		lives+=1
	golden_heart_bank=mini(golden_heart_bank,golden_hearts_per_life-1)
	feedback.burst(pos,"pickup","VIDA EXTRA!" if lives>before else "+%d CH" % amount)

func _f02_damage_active_tool() -> bool:
	var active := f02_active_tool
	f02_active_tool=""
	if active=="hammer" and hammer_unlocked:
		hammer_unlocked=false
		hammer_cooldown=0.0
		var feet: Vector2 = hero_pos if grounded and _has_support(hero_pos.x,hero_pos.y) else respawn_point
		f02_dropped_hammer=feet-Vector2(0,18)
		f02_hammer_recover_after=scene_ambience_clock+1.5
		return true
	if active=="horn":
		horn_unlocked=false
		horn_charges=0
	elif active=="nano":
		# Existing safe growth logic handles the current dose; no abrupt expansion.
		nano_unlocked=false
		nano_charges=0
	return false

func _collect_dropped_hammer() -> void:
	if f02_dropped_hammer.x<0.0 or scene_ambience_clock<f02_hammer_recover_after:
		return
	if absf(hero_pos.x-f02_dropped_hammer.x)<=23.0 and f02_dropped_hammer.y>=hero_pos.y-_hero_collision_height()-9.0 and f02_dropped_hammer.y<=hero_pos.y+12.0:
		hammer_unlocked=true
		f02_dropped_hammer=Vector2(-1,-1)
		if f02_active_tool.is_empty(): f02_active_tool="hammer"
		feedback.burst(hero_pos-Vector2(0,45),"pickup","MARRETA RECUPERADA")
		_play_sfx("pickup")
		_mark_save_dirty()

func _collect_golden_hearts() -> void:
	var indices: Array=f02_coin_index.within(hero_pos.x-18.0,hero_pos.x+18.0) if stage_data.number==2 else range(golden_hearts.size())
	for i in indices:
		if golden_heart_collected[i]:
			continue
		var heart: Vector2 = golden_hearts[i]
		if absf(hero_pos.x - heart.x) > 18.0:
			continue
		if heart.y < hero_pos.y - _hero_collision_height() - 8.0 or heart.y > hero_pos.y + 10.0:
			continue
		golden_heart_collected[i] = true
		if stage_data.number==2:
			_award_f02_coins(1,heart)
			_play_sfx("pickup")
			_mark_save_dirty()
			continue
		golden_heart_bank += 1
		var extra_life := false
		if golden_heart_bank >= golden_hearts_per_life and lives < MAX_STORED_LIVES:
			golden_heart_bank -= golden_hearts_per_life
			lives += 1
			extra_life = true
		feedback.burst(heart, "pickup", "VIDA EXTRA!" if extra_life else "+1 CORACAO")
		_play_sfx("pickup")
		_mark_save_dirty()

func _collect_combat_pickups() -> void:
	# Inventario acompanha o Chapolin entre danos e retornos ao checkpoint.
	for i in range(combat_pickups.size()):
		if pickup_collected[i] or (stage_data.number==2 and not F02Items.reward_available(f02_barrels_broken,"pickup",i)):
			continue
		var pickup: Vector3 = combat_pickups[i]
		if absf(hero_pos.x - pickup.x) > 23.0:
			continue
		if pickup.y < hero_pos.y - _hero_collision_height() - 9.0 or pickup.y > hero_pos.y + 12.0:
			continue
		var kind: int = int(pickup.z)
		# Tipos reservados para comida nas proximas fases, sem alterar as flags antigas.
		if kind == 4 or kind == 5:
			_begin_sandwich(i, false, "sandwich_rare" if kind == 5 else "sandwich_common")
			continue
		pickup_collected[i] = true
		_mark_save_dirty()
		if stage_data.number==2 and kind>=6:
			if kind==6:
				lives=mini(MAX_STORED_LIVES,lives+1)
				feedback.burst(Vector2(pickup.x,pickup.y),"pickup","VIDA EXTRA!")
			elif kind==7:
				nano_unlocked=true
				nano_charges=nano_max_charges
				feedback.burst(Vector2(pickup.x,pickup.y),"pickup","NANICOLINA +3")
			else:
				_award_f02_coins(10,Vector2(pickup.x,pickup.y))
			_play_sfx("pickup")
			continue
		if kind == 1:
			hammer_unlocked = true
			if stage_data.number==2:
				f02_dropped_hammer=Vector2(-1,-1)
				if f02_active_tool.is_empty(): f02_active_tool="hammer"
		elif kind == 2:
			horn_unlocked = true
			horn_charges = horn_max_charges
		elif kind == 3:
			horn_unlocked = true
			horn_charges = horn_max_charges
		var caption: String = "MARRETA" if kind == 1 else ("CORNETA" if kind == 2 else "CARGAS +3")
		feedback.burst(Vector2(pickup.x, pickup.y), "pickup", caption)
		_play_sfx("pickup")

func _collect_secret_rewards() -> void:
	for i in range(secret_rewards.size()):
		# Nao entrega o premio sem ter quebrado o painel correspondente.
		if i >= fragile_broken.size() or not fragile_broken[i] or secret_collected[i]:
			continue
		var reward: Vector2 = secret_rewards[i]
		if absf(hero_pos.x - reward.x) > 19.0:
			continue
		if reward.y < hero_pos.y - _hero_collision_height() - 10.0 or reward.y > hero_pos.y + 10.0:
			continue
		if i == 0:
			_begin_sandwich(i, true, "sandwich_common")
			continue
		secret_collected[i] = true
		secret_count += 1
		lives = mini(MAX_STORED_LIVES, lives + 1)
		feedback.burst(reward, "secret", "VIDA EXTRA")
		_play_sfx("f02_discovery" if stage_data.number==2 else "pickup")
		_mark_save_dirty()

# A coleta fica reservada ate a mordida: a cura e a flag sao gravadas juntas.
func _begin_sandwich(index: int, secret: bool, kind: String) -> void:
	if stage_data.number==2 and health>=MAX_HEALTH:
		return
	if sandwich_pending_index >= 0 or _ability_pose_locked() or _hammer_special_active() or hammer_swing_time > 0.0 or combat_hit_pending or hurt_animation_timer > 0.0 or absf(damage_knockback_vx) > 0.1:
		return
	if not grounded or swinging or climbing or ledge_hanging or ledge_climbing or _nano_active() or _under_low_beam(hero_pos.x, hero_pos.y):
		return
	sandwich_pending_index = index
	sandwich_pending_secret = secret
	sandwich_pending_kind = kind
	# Fallback preserva a cura caso o atlas nao tenha sido importado.
	if not hero_animation_textures.has("eat_sandwich"):
		_resolve_sandwich_bite()
		return
	ability_animation_state = "eat_sandwich"
	ability_animation_timer = AnimCatalog.SANDWICH_SECONDS
	current_animation = "eat_sandwich"
	animation_time = 0.0
	horizontal_velocity = 0.0
	running = false
	is_crouching = false
	_reset_crouch_visuals()
	run_hold_time = 0.0
	run_start_timer = 0.0
	run_stop_timer = 0.0
	was_running_last_frame = false
	jump_requested = false
	jump_buffer_timer = 0.0
	combat_input_buffer = 0.0
	combat_combo_queue = 0
	queue_redraw()

func _cancel_pending_sandwich() -> void:
	sandwich_pending_index = -1
	sandwich_pending_secret = false
	sandwich_pending_kind = ""

func _resolve_sandwich_bite() -> void:
	var index := sandwich_pending_index
	var secret := sandwich_pending_secret
	var kind := sandwich_pending_kind
	_cancel_pending_sandwich()
	if index < 0:
		return
	var reward := hero_pos + Vector2(0.0, -60.0)
	if secret:
		if index >= secret_collected.size() or secret_collected[index]:
			return
		secret_collected[index] = true
		secret_count += 1
	else:
		if index >= pickup_collected.size() or pickup_collected[index]:
			return
		pickup_collected[index] = true
	var previous := health
	health = ItemProfiles.heal_amount(kind, health, MAX_HEALTH)
	var caption := "ENERGIA COMPLETA" if kind == "sandwich_rare" else ("+%d CORACAO" % (health - previous) if health > previous else "ENERGIA CHEIA")
	feedback.burst(reward, "secret" if secret else "pickup", caption)
	_play_sfx("pickup")
	_mark_save_dirty()
	queue_redraw()

func _mark_save_dirty() -> void:
	if test_run:
		return
	if not save_dirty:
		save_delay = AUTOSAVE_INTERVAL
	save_dirty = true

func _pack_flags(flags: Array[bool]) -> Array:
	var packed: Array = []
	for flag in flags:
		packed.append(flag)
	return packed

func _pack_crates() -> Array:
	var positions: Array = []
	for block in crates:
		positions.append([block.position.x, block.position.y])
	return positions

func _current_stage_result() -> Dictionary:
	return Progression.evaluate({
		"medals": finish_medals if stage_complete else medal_count,
		"medals_total": medals.size(),
		"enemies": enemy_active.count(false),
		"enemies_total": enemy_active.size(),
		"secrets": secret_count,
		"secrets_total": secret_rewards.size(),
		"perfect_health": health == MAX_HEALTH and damage_taken_count == 0,
		"time_seconds": stage_elapsed,
		"damage_taken": damage_taken_count,
		"lives_lost": lives_lost_count
	})

func _record_stage_result() -> void:
	if stage_result_recorded:
		return
	var stage_id: String = String(stage_metadata.get("id", "prologo_cidade_papelao"))
	var result: Dictionary = _current_stage_result()
	var previous: Dictionary = {}
	if stage_records.has(stage_id) and stage_records[stage_id] is Dictionary:
		var stored_record: Dictionary = stage_records[stage_id]
		previous = stored_record.duplicate(true)
	stage_records[stage_id] = Progression.merge_record(previous, result)
	stage_result_recorded = true

func _format_stage_time(seconds: float) -> String:
	var total := maxi(0, int(round(seconds)))
	var minutes: int = total / 60
	var secs := total % 60
	return "%02d:%02d" % [minutes, secs]

func _save_game() -> void:
	# Test sessions never write campaign primary, backup or temporary files.
	if test_run:
		save_dirty = false
		save_delay = 0.0
		return
	# Salvamento local no aparelho. Mantem sprites e arquivos do projeto intactos.
	var data: Dictionary = {
		"version": SAVE_VERSION,
		"stage_number": stage_data.number,
		"checkpoint_active": checkpoint_active,
		"tutorial_checkpoint_index": tutorial_checkpoint_index,
		"checkpoint_layout_version": stage_data.CHECKPOINT_LAYOUT_VERSION,
		"puzzle_gate_open": puzzle_gate_open,
		"crates": _pack_crates(),
		"medals": _pack_flags(medal_collected),
		"golden_hearts": _pack_flags(golden_heart_collected),
		"golden_heart_bank": golden_heart_bank,
		"combat_pickups": _pack_flags(pickup_collected),
		"nano_pickups": _pack_flags(nano_pickup_collected),
		"enemy_active": _pack_flags(enemy_active),
		"lever_states": _pack_flags(lever_states),
		"fragile_broken": _pack_flags(fragile_broken),
		"secret_collected": _pack_flags(secret_collected),
		"health": MAX_HEALTH if _defeat_active() and lives > 0 else health,
		"lives": lives,
		"hammer_unlocked": hammer_unlocked,
		"horn_unlocked": horn_unlocked,
		"horn_charges": horn_charges,
		"nano_unlocked": nano_unlocked,
		"nano_charges": nano_charges,
		"stage_complete": stage_complete,
		"game_over": game_over,
		"intro_seen": intro_seen,
		"checkpoint_story_seen": checkpoint_story_seen,
		"rescue_complete": rescue_complete,
		"sound_enabled": sound_enabled,
		"stage_elapsed": stage_elapsed,
		"damage_taken_count": damage_taken_count,
		"lives_lost_count": lives_lost_count,
		"stage_result_recorded": stage_result_recorded,
		"stage_records": stage_records
	}
	if stage_data.number==2:
		data["film_reels"]=_pack_flags(film_reels)
		data["f02_barrels"]=_pack_flags(f02_barrels_broken)
		data["f02_stunts"]=_pack_flags(f02_stunts_done)
		var kinds: Array[int]=[]
		for i in range(F02Items.RANDOM_FIRST,combat_pickups.size()):
			kinds.append(int(combat_pickups[i].z))
		data["f02_random_kinds"]=kinds
		data["f02_active_tool"]=f02_active_tool
		data["f02_dropped_hammer"]=[f02_dropped_hammer.x,f02_dropped_hammer.y]
	if not SaveGuard.write(SAVE_PATH,data,SAVE_VERSION):
		# Retry with bounded frequency, never every frame after a failed write.
		save_dirty = true
		save_delay = 2.0
		return
	title_has_save = true
	save_dirty = false
	save_delay = 0.0
	save_notice_time = 1.8

func _load_flags(data: Dictionary, key: String, flags: Array[bool]) -> void:
	var serialized: Variant = data.get(key, [])
	if not serialized is Array:
		return
	var entries: Array = serialized
	if entries.size() != flags.size():
		return
	for i in range(flags.size()):
		flags[i] = bool(entries[i])

func _load_game() -> void:
	var data: Dictionary=SaveGuard.read(SAVE_PATH,SAVE_VERSION)
	title_has_save = not data.is_empty()
	if not title_has_save:
		return

	tutorial_checkpoint_index = stage_data.checkpoint_index_from_save(data)
	checkpoint_active = tutorial_checkpoint_index >= 0
	respawn_point = stage_data.checkpoints()[tutorial_checkpoint_index] if checkpoint_active else stage_data.RESPAWN
	puzzle_gate_open = bool(data.get("puzzle_gate_open", false))

	var saved_crates: Variant = data.get("crates", [])
	if saved_crates is Array:
		var entries: Array = saved_crates
		if entries.size() == crates.size():
			for i in range(crates.size()):
				var location: Variant = entries[i]
				if not location is Array:
					continue
				var xy: Array = location
				if xy.size() != 2:
					continue
				var block: Rect2 = crates[i]
				var next_x: float = float(xy[0])
				var next_y: float = float(xy[1])
				# Ignora coordenadas invalidas em um arquivo danificado.
				if next_x >= 0.0 and next_x + block.size.x <= stage_data.WORLD_WIDTH and absf(next_y - block.position.y) <= 1.0:
					crates[i] = Rect2(next_x, next_y, block.size.x, block.size.y)

	_load_flags(data, "medals", medal_collected)
	_load_flags(data, "golden_hearts", golden_heart_collected)
	golden_heart_bank = clampi(int(data.get("golden_heart_bank", 0)), 0, maxi(0, golden_hearts_per_life - 1))
	_load_flags(data, "combat_pickups", pickup_collected)
	_load_flags(data, "nano_pickups", nano_pickup_collected)
	_load_flags(data, "enemy_active", enemy_active)
	_load_flags(data, "lever_states", lever_states)
	_load_flags(data, "fragile_broken", fragile_broken)
	_load_flags(data, "secret_collected", secret_collected)
	secret_count = secret_collected.count(true)

	medal_count = medal_collected.count(true)
	health = clampi(int(data.get("health", MAX_HEALTH)), 1, MAX_HEALTH)
	lives = clampi(int(data.get("lives", MAX_LIVES)), 0, MAX_STORED_LIVES)
	hammer_unlocked = bool(data.get("hammer_unlocked", false))
	horn_unlocked = bool(data.get("horn_unlocked", false))
	horn_charges = clampi(int(data.get("horn_charges", 0)), 0, horn_max_charges)
	nano_unlocked = bool(data.get("nano_unlocked", false))
	nano_charges = clampi(int(data.get("nano_charges", 0)), 0, nano_max_charges)
	if stage_data.number==2:
		_load_flags(data,"film_reels",film_reels)
		_load_flags(data,"f02_barrels",f02_barrels_broken)
		_load_flags(data,"f02_stunts",f02_stunts_done)
		# Legacy players who already collected the gated medal keep their progress.
		for i in range(F02Stunts.PROPS.size()):
			if medal_collected[int(F02Stunts.PROPS[i][4])]:
				f02_stunts_done[i]=true
		var saved_kinds: Variant=data.get("f02_random_kinds",[])
		if saved_kinds is Array and saved_kinds.size()==combat_pickups.size()-F02Items.RANDOM_FIRST:
			for i in range(saved_kinds.size()):
				var kind: int=int(saved_kinds[i])
				if kind in [1,2,4,5,6,7,8]:
					var slot: int=i+F02Items.RANDOM_FIRST
					var p: Vector3=combat_pickups[slot]
					combat_pickups[slot]=Vector3(p.x,p.y,kind)
		# Reconcile already claimed rewards, never re-lock them on migration.
		for i in range(F02Items.BARRELS.size()):
			var spec: Array=F02Items.BARRELS[i]
			var idx: int=int(spec[3])
			if (String(spec[2])=="film" and film_reels[idx]) or (String(spec[2])=="pickup" and pickup_collected[idx]):
				f02_barrels_broken[i]=true
		var active: String=String(data.get("f02_active_tool",""))
		if (active=="hammer" and hammer_unlocked) or (active=="horn" and horn_unlocked) or (active=="nano" and nano_unlocked):
			f02_active_tool=active
		var drop: Variant=data.get("f02_dropped_hammer",[])
		if not hammer_unlocked and drop is Array and drop.size()==2:
			var pos:=Vector2(float(drop[0]),float(drop[1]))
			if pos.x>=0.0 and pos.x<=stage_data.WORLD_WIDTH and pos.y>=-360.0 and pos.y<=735.0:
				f02_dropped_hammer=pos
	stage_complete = bool(data.get("stage_complete", false))
	game_over = bool(data.get("game_over", false)) or lives == 0
	# Saves antigos nao devem interromper o jogador com cenas inesperadas.
	sound_enabled = bool(data.get("sound_enabled", true))
	intro_seen = bool(data.get("intro_seen", true))
	checkpoint_story_seen = bool(data.get("checkpoint_story_seen", int(data.get("tutorial_checkpoint_index", -1)) >= 3 and int(data.get("checkpoint_layout_version", 1)) < stage_data.CHECKPOINT_LAYOUT_VERSION))
	rescue_complete = bool(data.get("rescue_complete", stage_complete))
	stage_elapsed = maxf(0.0, float(data.get("stage_elapsed", 0.0)))
	damage_taken_count = maxi(0, int(data.get("damage_taken_count", 0)))
	lives_lost_count = maxi(0, int(data.get("lives_lost_count", 0)))
	stage_result_recorded = bool(data.get("stage_result_recorded", stage_complete))
	var saved_records: Variant = data.get("stage_records", {})
	if saved_records is Dictionary:
		var records_dict: Dictionary = saved_records
		stage_records = records_dict.duplicate(true)
	if stage_complete:
		game_over = false
		finish_medals = medal_count
	hero_pos = respawn_point
	hero_gait_phase=0.0
	hero_gait_travel=0.0
	camera_x = AnimCatalog.centered_camera_x(hero_pos.x, SCREEN_WIDTH, stage_data.WORLD_WIDTH)
	camera_y = AnimCatalog.vertical_camera_y(hero_pos.y, 360.0)
	if stage_data.number==2:
		camera_y=F02Vertical.camera_offset(hero_pos.x,hero_pos.y,camera_y)
	elif stage_data.number in [3,4,5,6,7,8,9]:
		camera_y=_test_layout().camera_y(hero_pos.y)
	hurt_grace = DAMAGE_GRACE

func _exit_tree() -> void:
	# Desligar a cena grava mudancas ainda pendentes.
	if save_dirty:
		_save_game()

func _start_story(scene_id: String) -> void:
	var pages: Array[Dictionary] = stage_data.story_dialogue(scene_id)
	if pages.is_empty():
		return
	story_scene_id = scene_id
	story_pages = pages
	story_step = 0
	story_age = 0.0
	story_page_age = 0.0
	story_reveal_all = false
	story_input_guard = StoryDirector.INPUT_GUARD
	story_active = true
	pause_menu_open = false
	audio_settings_open = false
	_clear_gameplay_input()
	queue_redraw()

func _advance_story() -> void:
	if not story_active or story_input_guard > 0.0:
		return
	story_input_guard = StoryDirector.INPUT_GUARD
	if not story_reveal_all and story_page_age < StoryDirector.reveal_seconds(story_pages[story_step]):
		story_reveal_all = true
		queue_redraw()
		return
	story_step += 1
	if story_step >= story_pages.size():
		_finish_story()
	else:
		story_page_age = 0.0
		story_reveal_all = false
		queue_redraw()


func _finish_story() -> void:
	if not story_active:
		return
	if story_scene_id == "intro":
		intro_seen = true
		stage_banner_timer = STAGE_BANNER_DURATION
	elif story_scene_id == "checkpoint":
		checkpoint_story_seen = true
	elif story_scene_id == "rescue":
		finish_clock = 0.0
	story_active = false
	story_scene_id = ""
	story_step = 0
	story_pages.clear()
	_clear_gameplay_input()
	_mark_save_dirty()
	queue_redraw()

func _tutorial_exit_ready() -> bool:
	if stage_data.number==9:
		return puzzle_gate_open and lever_states.size()==3 and lever_states.count(true)==3
	if stage_data.number==8:
		return lever_states.size()==3 and lever_states.count(true)==3 and f08_boss_captured
	if stage_data.number==7:
		return lever_states.size()==3 and lever_states.count(true)==3 and f07_chase_clock>=F07.CHASE_DURATION
	if stage_data.number==6:
		return _lever_gate_open()
	if stage_data.number in [3,4,5,6,7,8,9]:
		return true
	if stage_data.number==2:
		return F02Mission.exit_ready(film_reels,lever_states)
	return puzzle_gate_open and _lever_gate_open() and lever_states.size() >= 2 and lever_states[1]

func _checkpoint_love_nearby() -> int:
	var checkpoints := stage_data.checkpoints()
	var nearest := -1
	var best_distance := CheckpointLove.RADIUS_X + 1.0
	for index in range(mini(tutorial_checkpoint_index + 1, checkpoints.size())):
		var mark: Vector2 = checkpoints[index]
		var distance: float = absf(hero_pos.x - mark.x)
		if distance <= CheckpointLove.RADIUS_X and absf(hero_pos.y - mark.y) <= CheckpointLove.RADIUS_Y and distance < best_distance:
			nearest = index
			best_distance = distance
	return nearest

func _checkpoint_love_safe() -> bool:
	return grounded and not running and not is_crouching and not crawling and not climbing and not swinging and not ledge_hanging and not ledge_climbing and not _nano_active() and not _ability_pose_locked() and not _hammer_special_active() and not _defeat_active() and not _get_up_active() and hurt_animation_timer <= 0.0 and hammer_swing_time <= 0.0 and not story_active and not game_over and not stage_complete and absf(horizontal_velocity) < CheckpointLove.STILL_SPEED

func _update_checkpoint_love(delta: float, direction: int, desired: String) -> void:
	if checkpoint_auto_remaining>0.0:
		if not grounded or hurt_animation_timer>0.0 or hammer_swing_time>0.0 or stage_complete or game_over:
			checkpoint_auto_remaining=0.0
		else:
			checkpoint_auto_remaining=maxf(0.0,checkpoint_auto_remaining-delta)
		checkpoint_love_state["remaining"]=checkpoint_auto_remaining
		return
	if stage_data.number in [3,4,5,6,7,8,9]:
		return
	if stage_data.number==2 and f02_cast.ready and not art_reference_mode:
		var marks := stage_data.checkpoints()
		for i in range(marks.size()):
			var point: Vector2 = marks[i]
			var close: bool = absf(hero_pos.x-point.x)<48.0 and absf(hero_pos.y-point.y)<12.0
			f02_cast_react[i]=minf(0.55,f02_cast_react[i]+delta) if close else 0.0
	var nearby: int = _checkpoint_love_nearby()
	var eligible: bool = direction == 0 and desired == "idle" and _checkpoint_love_safe() and hero_animation_textures.has("love")
	var was_playing: bool = float(checkpoint_love_state.get("remaining", 0.0)) > 0.0
	checkpoint_love_state = CheckpointLove.advance(checkpoint_love_state, nearby, eligible, delta)
	if not was_playing and float(checkpoint_love_state["remaining"]) > 0.0 and nearby >= 0:
		var mark: Vector2 = stage_data.checkpoints()[nearby]
		checkpoint_love_facing = facing if absf(mark.x - hero_pos.x) < 1.0 else (1 if mark.x > hero_pos.x else -1)

func _checkpoint_love_visible() -> bool:
	if checkpoint_auto_remaining>0.0 and checkpoint_auto_index==tutorial_checkpoint_index and grounded and hurt_animation_timer<=0.0 and not stage_complete and not game_over:
		return true
	return float(checkpoint_love_state.get("remaining", 0.0)) > 0.0 and current_animation == "idle" and _checkpoint_love_safe() and _checkpoint_love_nearby() == int(checkpoint_love_state.get("visit", -1)) and hero_animation_textures.has("love")

func _update_comic_cues() -> void:
	if not grounded or story_active or stage_complete or game_over or _ability_pose_locked() or hurt_animation_timer > 0.0:
		return
	for i in range(comic_cues.size()):
		if comic_seen[i]:
			continue
		var cue: Dictionary = comic_cues[i]
		var x: float = float(cue["x"])
		if absf(hero_pos.x - x) <= 22.0 and absf(hero_pos.y - stage_data.FLOOR_Y) < 5.0:
			comic_seen[i] = true
			feedback.burst(Vector2(x, stage_data.FLOOR_Y - 115.0), "land", String(cue["text"]))
			break

func _update_level_progress() -> void:
	if stage_data.number==8 and not stage_complete and not game_over:
		f08_street_furthest=maxf(f08_street_furthest,hero_pos.x)
	if stage_data.number==8 and grounded and not _ability_pose_locked() and not story_active and not f08_boss_awake and not f08_boss_captured and hero_pos.x>=F08.BOSS_TRIGGER_X and hero_pos.x<F08.ARENA_RIGHT.position.x and absf(hero_pos.y-F08.FLOOR_Y)<5.0 and lever_states.size()==3 and lever_states[2]:
		f08_boss_awake=true
		if not f08_boss_intro_seen:
			f08_boss_intro_seen=true
			_start_story("cantina")
			return
	if stage_data.number==7 and not f07_has_key and lever_states.size()==3:
		var key := F07.RESCUE_KEY
		var touch := Rect2(key-Vector2(12,9),Vector2(24,18))
		var hero := CombatGeometry.hurtbox(hero_pos,_hero_collision_half_width(),_hero_collision_height())
		if touch.intersects(hero):
			f07_has_key=true
			lever_states[0]=true
			feedback.burst(key,"pickup","CHAVE DO QUARTO • SAÍDA À DIREITA")
			_play_sfx("pickup")
	if stage_data.number==2:
		f02_env.update(hero_pos.x,scene_ambience_clock)
		for key_index in range(2,5):
			var point: Vector3 = lever_points[key_index]
			if not lever_states[key_index] and grounded and absf(hero_pos.x-point.x)<=25.0 and absf(hero_pos.y-point.y)<=4.0:
				lever_states[key_index]=true
				_mark_save_dirty()
				feedback.burst(Vector2(point.x,point.y-32.0),"pickup","LUZ %d/3" % (int(lever_states[2])+int(lever_states[3])+int(lever_states[4])))
				_play_sfx("lever")
		for i in range(F02.REELS.size()):
			var reel: Vector2 = F02.REELS[i]
			if not film_reels[i] and F02Items.reward_available(f02_barrels_broken,"film",i) and absf(hero_pos.x-reel.x)<=23.0 and reel.y>=hero_pos.y-_hero_collision_height()-5.0 and reel.y<=hero_pos.y+9.0:
				film_reels[i]=true
				_mark_save_dirty()
				if i==0:
					feedback.burst(Vector2(1357,180),"checkpoint","ACESSO LIBERADO")
				feedback.burst(reel,"pickup","LATA DE FILME %d/2" % film_reels.count(true))
				_play_sfx("f02_discovery")
	_update_comic_cues()
	if stage_data.number==2:
		_collect_dropped_hammer()
	_collect_golden_hearts()
	_collect_combat_pickups()
	_collect_nano_pickups()
	_collect_secret_rewards()
	# As medalhas sao opcionais, coletadas ao tocar no corpo do heroi.
	# O progresso permanece quando ele cai e retorna ao checkpoint.
	for i in range(medals.size()):
		if medal_collected[i] or (stage_data.number==2 and not _f02_medal_available(i)):
			continue
		var medal: Vector2 = medals[i]
		if absf(hero_pos.x - medal.x) <= 19.0 and medal.y >= hero_pos.y - _hero_collision_height() - 5.0 and medal.y <= hero_pos.y + 9.0:
			medal_collected[i] = true
			medal_count += 1
			_mark_save_dirty()
			feedback.burst(medal, "medal", "+ MEDALHA")
			_play_sfx("f02_discovery" if stage_data.number==2 else "pickup")

	var can_activate_checkpoint := (stage_data.number!=7 or (lever_states.size()==3 and lever_states[1])) and (stage_data.number!=8 or (lever_states.size()==3 and lever_states[0])) and (stage_data.number!=9 or (lever_states.size()==3 and lever_states[0]))
	if grounded and not _ability_pose_locked() and can_activate_checkpoint:
		var checkpoints := stage_data.checkpoints()
		for index in range(tutorial_checkpoint_index + 1, checkpoints.size()):
			var mark: Vector2 = checkpoints[index]
			if absf(hero_pos.x - mark.x) > 31.0 or absf(hero_pos.y - mark.y) > 7.0:
				continue
			tutorial_checkpoint_index = index
			checkpoint_active = true
			respawn_point = mark
			_mark_save_dirty()
			feedback.burst(mark + Vector2(0.0, -52.0), "checkpoint", "CHECKPOINT!")
			_play_sfx("checkpoint")
			if hero_animation_textures.has("checkpoint_recovered") and not _ability_pose_locked() and hurt_animation_timer<=0.0 and hammer_swing_time<=0.0 and not _nano_active():
				checkpoint_auto_index=index
				checkpoint_auto_remaining=0.8
				checkpoint_love_facing=facing if absf(mark.x-hero_pos.x)<1.0 else (1 if mark.x>hero_pos.x else -1)
				checkpoint_love_state={"visit":index,"hold":0.0,"played":true,"remaining":CheckpointLove.HERO_DURATION}
				horizontal_velocity=0.0
				running=false
			break

	# Evento narrativo independente: nao salva nem altera o respawn.
	# Mantido no trecho das alavancas, onde acontecia no layout anterior.
	if not checkpoint_story_seen and grounded and not _ability_pose_locked() and not story_active:
		if absf(hero_pos.x - stage_data.STORY_EVENT.x) <= 31.0 and absf(hero_pos.y - stage_data.STORY_EVENT.y) <= 7.0:
			checkpoint_story_seen = true
			_mark_save_dirty()
			_start_story("checkpoint")

	var door: Rect2 = stage_data.exit_door()
	if not stage_complete and _tutorial_exit_ready() and grounded and not _ability_pose_locked():
		if hero_pos.x >= door.position.x - 4.0 and hero_pos.x <= door.end.x + 4.0:
			if absf(hero_pos.y - door.end.y) < 8.0:
				finish_medals = medal_count
				stage_complete = true
				rescue_complete = true
				# Approved idle art is used for the celebration until the victory atlas is approved.
				current_animation = "idle"
				animation_time = 0.0
				finish_clock = 0.0
				_record_stage_result()
				_mark_save_dirty()
				move_axis = 0.0
				running = false
				jump_requested = false
				_start_story("rescue")

func _restart_stage() -> void:
	swimming=false
	swim_phase=0.0
	swim_reentry=0.0
	checkpoint_auto_remaining=0.0
	checkpoint_auto_index=-1
	f08_street_furthest=F08.RESPAWN.x
	f08_boss_intro_seen=false
	f08_boss_captured=false
	f07_chase_clock=0.0
	f07_has_key=false
	if stage_data.number==7:
		f07_tile_elapsed.resize(F07Setpieces.TILES.size())
		f07_tile_elapsed.fill(-1.0)
	else:
		f07_tile_elapsed.clear()
	f06_test_elapsed=0.0
	_cancel_pending_sandwich()
	hammer_special_elapsed = -1.0
	# Recomeca a fase inteira; cair ou levar dano nao apaga o progresso.
	_clear_gameplay_input()
	feedback.reset()
	if stage_data.number==2:
		film_reels.fill(false)
		_reset_f02_items()
		f02_act_seen.clear()
		f02_structure_members.clear()
		f02_env.reset()
		f02_foley_after=0.0
	comic_seen.fill(false)
	title_active = false
	stage_banner_timer = 0.0
	pause_menu_open = false
	story_active = false
	intro_seen = false
	checkpoint_story_seen = false
	checkpoint_love_state.clear()
	rescue_complete = false
	story_step = 0
	story_scene_id = ""
	story_pages.clear()
	health = MAX_HEALTH
	lives = MAX_LIVES
	game_over = false
	damage_knockback_vx = 0.0
	nano_unlocked = false
	nano_charges = 0
	nano_remaining = 0.0
	for i in range(nano_pickup_collected.size()):
		nano_pickup_collected[i] = false
	hammer_unlocked = false
	horn_unlocked = false
	horn_charges = 0
	hammer_cooldown = 0.0
	hammer_swing_time = 0.0
	combo_step = 0
	combo_timer = 0.0
	combo_display_timer = 0.0
	combat_attack_step = 0
	combat_attack_state = ""
	combat_facing = facing
	combat_hit_pending = false
	combat_input_lock = 0.0
	combat_input_buffer = 0.0
	combat_combo_queue = 0
	hitstop_time = 0.0
	hammer_tool_swinging = false
	horn_cooldown = 0.0
	horn_effect_time = 0.0
	for i in range(pickup_collected.size()):
		pickup_collected[i] = false
	puzzle_gate_open = false
	secret_count = 0
	for i in range(fragile_broken.size()):
		fragile_broken[i] = false
		break_effects[i] = 0.0
	for i in range(secret_collected.size()):
		secret_collected[i] = false
	for i in range(lever_states.size()):
		lever_states[i] = false
	crates = stage_data.crates()
	checkpoint_active = false
	tutorial_checkpoint_index = -1
	respawn_point = stage_data.RESPAWN
	stage_complete = false
	finish_clock = 0.0
	finish_medals = 0
	stage_elapsed = 0.0
	damage_taken_count = 0
	lives_lost_count = 0
	stage_result_recorded = false
	medal_count = 0
	hazard_clock = 0.0
	active_act_index = -1
	act_banner_timer = 0.0
	camera_shake_strength = 0.0
	camera_shake_time = 0.0
	_setup_moving_platforms()
	_reset_enemies()
	for i in range(medal_collected.size()):
		medal_collected[i] = false
	for i in range(golden_heart_collected.size()):
		golden_heart_collected[i] = false
	_release_joystick()
	_respawn()
	camera_x = AnimCatalog.centered_camera_x(hero_pos.x, SCREEN_WIDTH, stage_data.WORLD_WIDTH)
	current_animation = "idle"
	animation_time = 0.0
	_save_game()
	_start_story("intro")
	queue_redraw()

func _respawn() -> void:
	swimming=false
	swim_phase=0.0
	swim_reentry=0.0
	checkpoint_auto_remaining=0.0
	checkpoint_auto_index=-1
	pending_lever_index=-1
	valve_turn_index=-1
	_f08_reset_duel()
	if stage_data.number==2:
		_reset_f02_decks()
		_reset_f02_falls()
	impulse_protect_time = 0.0
	impulse_visual_time = 0.0
	impulse_visual_index = -1
	checkpoint_love_state.clear()
	tripa_projectiles.clear()
	for key in tripa_volleys.keys():
		var index: int = int(key)
		if index < enemy_active.size() and enemy_active[index]:
			_set_enemy_state(index, "idle")
			enemy_attack_cooldown[index] = 1.0
	tripa_volleys.clear()
	defeat_elapsed = -1.0
	get_up_elapsed = -1.0
	strong_knockback_active = false
	_cancel_pending_sandwich()
	hammer_special_elapsed = -1.0
	run_touch_id = -1
	desktop_run_held = false
	gamepad_run_held = false
	hero_pos = respawn_point
	hero_gait_phase=0.0
	hero_gait_travel=0.0
	camera_x = AnimCatalog.centered_camera_x(hero_pos.x, SCREEN_WIDTH, stage_data.WORLD_WIDTH)
	camera_y = AnimCatalog.vertical_camera_y(hero_pos.y, 360.0)
	if stage_data.number==2:
		camera_y=F02Vertical.camera_offset(hero_pos.x,hero_pos.y,camera_y)
	elif stage_data.number in [3,4,5,6,7,8,9]:
		camera_y=_test_layout().camera_y(hero_pos.y)
	feedback.clear_combat_caption()
	nano_remaining = 0.0
	nano_body_scale = 1.0
	nano_shrink_elapsed = -1.0
	nano_grow_elapsed = -1.0
	hammer_swing_time = 0.0
	combo_step = 0
	combo_timer = 0.0
	combo_display_timer = 0.0
	combat_attack_step = 0
	combat_attack_state = ""
	combat_facing = facing
	combat_hit_pending = false
	combat_input_lock = 0.0
	combat_input_buffer = 0.0
	combat_combo_queue = 0
	hitstop_time = 0.0
	hammer_tool_swinging = false
	horn_effect_time = 0.0
	hurt_grace = DAMAGE_GRACE
	damage_knockback_vx = 0.0
	vertical_speed = 0.0
	horizontal_velocity = 0.0
	grounded = true
	move_axis = 0.0
	running = false
	swinging = false
	rope_anchor = Vector2.ZERO
	rope_length = 0.0
	rope_grip_distance = 0.0
	rope_blocked_anchor_x = -1.0
	rope_angle = 0.0
	rope_angular_velocity = 0.0
	rope_release_vx = 0.0
	rope_regrab_delay = 0.0
	climbing = false
	climb_ladder = Rect2()
	ladder_cycle_phase = 0.25
	ladder_enter_elapsed = -1.0
	ladder_exit_elapsed = -1.0
	ledge_hanging = false
	ledge_climbing = false
	ledge_edge = Vector2.ZERO
	f02_ledge_machine=-1
	ledge_side = 1
	ledge_cooldown = 0.0
	ledge_blocked_edge = Vector2(-1000.0, -1000.0)
	ledge_climb_elapsed = 0.0
	climb_up_held = false
	climb_down_held = false
	is_crouching = false
	_reset_crouch_visuals()
	run_hold_time = 0.0
	run_direction = 0
	jump_requested = false
	jump_cut_requested = false
	jump_touch_id = -1
	air_attack_used = false
	air_time = 0.0
	landing_timer = 0.0
	push_animation_timer = 0.0
	hurt_animation_timer = 0.0
	ability_animation_timer = 0.0
	ability_animation_state = ""
	run_start_timer = 0.0
	run_stop_timer = 0.0
	was_running_last_frame = false
	coyote_timer = 0.0
	jump_buffer_timer = 0.0

# Aplica zoom ao mundo, incluindo os sprites e os efeitos, sem tocar na HUD.
func _world_draw_transform(position: Vector2, angle: float, scale: Vector2, vertical_parallax: float = 1.0) -> void:
	var zoom := AnimCatalog.nano_zoom(nano_body_scale, nano_scale)
	var pivot := Vector2(hero_pos.x - camera_x, hero_pos.y - camera_y - STAND_HEIGHT * nano_body_scale * 0.5)
	var offset := AnimCatalog.nano_camera_offset(zoom, pivot, camera_x, stage_data.WORLD_WIDTH, Vector2(SCREEN_WIDTH, 360.0))
	draw_set_transform((position - Vector2(0.0, camera_y * vertical_parallax)) * zoom + offset, angle, scale * zoom)

# CA-NANO-HD-001: a escala fisica e o zoom do heroi continuam intactos.
# Somente fundos recebem uma fracao do zoom. O offset usa a mesma origem
# do plano principal para evitar saltos de camera ao encolher e crescer.
func _nano_background_transform(position: Vector2, vertical_parallax: float, depth: float) -> void:
	var world_zoom := AnimCatalog.nano_zoom(nano_body_scale, nano_scale)
	var pivot := Vector2(hero_pos.x - camera_x, hero_pos.y - camera_y - STAND_HEIGHT * nano_body_scale * 0.5)
	var world_offset := AnimCatalog.nano_camera_offset(world_zoom, pivot, camera_x, stage_data.WORLD_WIDTH, Vector2(SCREEN_WIDTH, 360.0))
	var weight := clampf(depth, 0.0, 1.0)
	var layer_zoom := AnimCatalog.nano_parallax_zoom(world_zoom, weight)
	draw_set_transform((position - Vector2(0.0, camera_y * vertical_parallax)) * layer_zoom + world_offset * weight, 0.0, Vector2.ONE * layer_zoom)

func _f02_bundled_active() -> bool:
	return stage_data.number==2 and f02_bundled.active(f02_master.ready,art_reference_mode,f02_art.ready or f02_art.cinematic_ready or f02_art.scenic_ready or f02_art.depth_ready)

func _draw() -> void:
	if stage_loading:
		draw_set_transform(Vector2.ZERO,0.0,Vector2.ONE)
		draw_rect(Rect2(0,0,640,360),Color("#1b1927"))
		draw_string(ThemeDB.fallback_font,Vector2(40,118),"O SHOW DEVE CONTINUAR",HORIZONTAL_ALIGNMENT_CENTER,560,24,Color("#f4d2a2"))
		draw_string(ThemeDB.fallback_font,Vector2(40,151),stage_loading_text,HORIZONTAL_ALIGNMENT_CENTER,560,14,Color("#ddbea2"))
		draw_rect(Rect2(90,190,460,12),Color("#423a46"))
		draw_rect(Rect2(90,190,460*stage_loading_progress,12),Color("#d3a064"))
		draw_string(ThemeDB.fallback_font,Vector2(40,230),"%d%%" % roundi(stage_loading_progress*100),HORIZONTAL_ALIGNMENT_CENTER,560,15,Color.WHITE)
		return
	if title_active and animation_lab_open:
		animation_lab.draw_on(self)
		return
	if title_active and phase_selector_open and not cast_preview_open:
		draw_set_transform(Vector2.ZERO,0.0,Vector2.ONE)
		var record: Dictionary = stage_records.get(String(stage_metadata.get("id","prologo_cidade_papelao")),{})
		phase_selector.draw_on(self,record)
		return
	if title_active and cast_preview_open:
		draw_set_transform(Vector2.ZERO,0.0,Vector2.ONE)
		cast_preview.draw_on(self,title_clock,idle_texture)
		return
	if story_active and not title_active:
		draw_set_transform(Vector2.ZERO,0.0,Vector2.ONE)
		_draw_story_scene()
		return
	# Sincroniza ambos os eixos com a pose desenhada, inclusive nos retornos
	# antecipados da fisica, sem alterar a posicao real do heroi.
	_update_camera(0.0)
	# Noite azul-violeta como na arte aprovada. Nenhuma arte do heroi e alterada.
	draw_rect(Rect2(0.0, 0.0, 640.0, 360.0), Color("#11172d"))
	if sky_panorama == null and city_bg_art == null:
		draw_rect(Rect2(0.0, 25.0, 640.0, 274.0), Color("#35406a"))
		draw_rect(Rect2(0.0, 156.0, 640.0, 144.0), Color("#5d547b"))

	var shake_offset := _camera_shake_offset()
	if stage_data.number==2:
		_world_draw_transform(Vector2(-camera_x,0)+shake_offset,0.0,Vector2.ONE)
		if art_reference_mode and art_reference.ready:
			art_reference.background(self,camera_x,camera_y)
		elif not art_reference_mode and f02_master.ready:
			f02_master.far(self,camera_x,camera_y)
			_world_draw_transform(Vector2(-camera_x,0)+shake_offset,0.0,Vector2.ONE)
			f02_master.architecture(self,camera_x,camera_y,scene_ambience_clock,lever_states.size()>1 and lever_states[1],raised_platforms,ground_segments)
		elif _f02_bundled_active():
			f02_bundled.draw_far(self,camera_x,camera_y)
			_world_draw_transform(Vector2(-camera_x,0)+shake_offset,0.0,Vector2.ONE)
			f02_bundled.draw_architecture(self,Vector2(camera_x,camera_y),scene_ambience_clock,f02_art,lever_states.size()>1 and lever_states[1])
		else:
			F02Env.background(self,premium_rebuild,camera_x,scene_ambience_clock,f02_art,lever_states.size()>1 and lever_states[1])
			# Preserve the previous compositor outside the visual laboratory.
			if not f02_art.depth_ready and not f02_art.scenic_ready:
				F02Vertical.draw_depth(self,f02_art,camera_x)
				F02AAA.draw_architecture(self,f02_art,camera_x,scene_ambience_clock)
				if f02_art.cinematic_ready:
					f02_art.draw_cinematic_depth(self,camera_x)
				F02Details.draw_portals(self,f02_art,camera_x,camera_y)
				F02Details.draw_depth(self,f02_art,camera_x,camera_y,scene_ambience_clock)
			F02Living.draw_background(self,f02_art,camera_x,camera_y,scene_ambience_clock,lever_states,art_reference_mode or not f02_art.has("cin_spotlight"))
		if not art_reference_mode:
			draw_set_transform(Vector2.ZERO,0.0,Vector2.ONE)
			F02ArtMaster2.draw_grade(self,camera_x+SCREEN_WIDTH*0.5)
			_world_draw_transform(Vector2(-camera_x,0)+shake_offset,0.0,Vector2.ONE)
			F02ArtMaster2.draw_lights(self,Vector2(camera_x,camera_y),scene_ambience_clock,lever_states,f02_master,f02_art)
			F02LiveArt.draw_meters(self,Vector2(camera_x,camera_y),scene_ambience_clock,lever_states)
			# Scenic/depth renderer does not supply structural members; older fallback does.
			if f02_master.ready or f02_art.scenic_ready or _f02_bundled_active():
				if f02_structure_members.is_empty():
					var mounted: Array[Rect2]=[]
					mounted.assign(raised_platforms.filter(func(deck: Rect2) -> bool: return not F02Routes.is_prop(deck)))
					f02_structure_members=F02Structure.build(mounted,ground_segments)
				F02Structure.draw_members(self,f02_structure_members,Vector2(camera_x,camera_y),f02_master,f02_art)
	elif stage_data.number in [3,4,5,6,7,8,9]:
		_theatre_art().background(self,Vector2(camera_x,camera_y))
	else:
		_draw_world01_background(shake_offset)

	# Decoracao em coordenadas do mundo: respeita a camera e o zoom nano.
	_world_draw_transform(Vector2(-camera_x, 0.0) + shake_offset, 0.0, Vector2.ONE)
	if stage_data.number==1:
		_draw_studio_ceiling()
		_draw_studio_wings()
		_draw_studio_pit_depth()
		if premium_rebuild.ready:
			premium_rebuild.draw_set(self, camera_x, SCREEN_WIDTH, scene_ambience_clock, hero_pos.x)
			_draw_studio_extras()
		else:
			_draw_studio_sets()
			PremiumTiles.draw_set(self, camera_x, SCREEN_WIDTH)
		if premium_rebuild.ready:
			for x in Cinematic.LIGHTS:
				if _studio_visible(float(x)-100.0,200.0):
					Cinematic.beam(self,float(x),scene_ambience_clock,float(x)>=2040.0 and float(x)<3320.0)
		else:
			FinalEnvironment.draw_lighting(self, camera_x, SCREEN_WIDTH, scene_ambience_clock)
		if ca_env_003_ready:
			_draw_ca_env_003_rig()

	elif stage_data.number in [4,5,6,7,8,9]:
		_theatre_art().architecture(self,Vector2(camera_x,camera_y),hero_pos)
	elif stage_data.number==3:
		f03_art.architecture(self,Vector2(camera_x,camera_y))
	elif stage_data.number==2:
		F02Vertical.draw_pits(self,ground_segments,camera_x)
		f02_env.draw_guests(self,cast_preview,camera_x,scene_ambience_clock,STAND_HEIGHT)
		F02Env.draw_route_signs(self,camera_x)

	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	if stage_data.number==1 and city_lights_art == null and not ca_env_003_ready:
		_draw_stage_lighting()

	_world_draw_transform(Vector2(-camera_x, 0.0) + shake_offset, 0.0, Vector2.ONE)
	# Elementos funcionais por cima da cenografia, sempre legiveis.
	if stage_data.number==1:
		_draw_studio_direction_markers()
	for surface in ground_segments:
		_draw_stone(surface, true)
		if stage_data.number==2 and not (art_reference_mode and art_reference.ready) and not (not art_reference_mode and f02_master.ready):
			F02Details.trim(self,surface,true,camera_x,camera_y,scene_ambience_clock)
	if stage_data.number==1 and hero_animation_textures.has("swim"):
		_draw_swim_pool()
	for surface in raised_platforms:
		_draw_stone(surface, false)
		if stage_data.number==2 and not F02Routes.is_prop(surface) and not (art_reference_mode and art_reference.ready) and not (not art_reference_mode and f02_master.ready):
			F02Details.trim(self,surface,false,camera_x,camera_y,scene_ambience_clock)
	if stage_data.number==2:
		for i in range(f02_deck_recovery.size()):
			var surface: Rect2=F02Scenery.DECKS[i]
			if f02_deck_recovery[i]<=0.0 and _studio_visible(surface.position.x,surface.size.x):
				F02Scenery.draw_deck(self,surface,f02_deck_age[i],f02_master if not art_reference_mode else null,f02_art)
	if stage_data.number==6:
		F06Hazards.draw(self,Vector2(camera_x,camera_y),hazard_clock)
	if stage_data.number==9:
		f09_art.leaks(self,Vector2(camera_x,camera_y),hazard_clock,lever_states)
		f09_art.foliage_rain(self,Vector2(camera_x,camera_y),scene_ambience_clock)
	if stage_data.number==8:
		F08Hazards.draw(self,Vector2(camera_x,camera_y),hazard_clock,lever_states)
		f08_art.fountain(self,Vector2(camera_x,camera_y),lever_states.size()==3 and lever_states[2],scene_ambience_clock)
		f08_art.arena_shutter(self,F08.ARENA_LEFT,Vector2(camera_x,camera_y),f08_boss_awake)
		f08_art.arena_shutter(self,F08.ARENA_RIGHT,Vector2(camera_x,camera_y),not f08_boss_captured)
	if stage_data.number==7:
		F07Setpieces.draw(self,f07_art,Vector2(camera_x,camera_y),hazard_clock,f07_tile_elapsed)
	if stage_data.number==7:
		f07_art._service_hatch(self,Rect2(camera_x,camera_y,640,360),hero_pos)
	for i in range(impulse_pads.size()):
		_draw_impulse_pad(i)
	_draw_bonus_route_markers()
	# Edge markings belong to solid floor, not the chasm.
	for i in range(ground_segments.size() - 1):
		if stage_data.number in [3,4,5,6,7,8,9]:
			break
		if stage_data.number==2 and (ground_segments[i].position.y!=300.0 or ground_segments[i+1].position.y!=300.0):
			continue
		var left_edge: float = ground_segments[i].end.x
		var right_edge: float = ground_segments[i + 1].position.x
		if _studio_visible(left_edge, right_edge - left_edge):
			FinalEnvironment.draw_edge_warning(self, left_edge, false, stage_data.FLOOR_Y)
			FinalEnvironment.draw_edge_warning(self, right_edge, true, stage_data.FLOOR_Y)
	# CA-FINAL-ENV: o filete de contato ja esta no atlas novo.
	for ladder in ladders:
		_draw_ladder(ladder)
	for i in range(moving_platform_rects.size()):
		var powered: bool = stage_data.number in [3,4,5,6,7,8,9] or i == 0 or (lever_states.size() > 1 and lever_states[1])
		_draw_moving_platform(moving_platform_rects[i], moving_platform_specs[i], powered, i)
	for plate in pressure_plates:
		_draw_pressure_plate(plate)
	for gate in puzzle_gates:
		_draw_puzzle_gate(gate)
	if stage_data.number!=3:
		_draw_lever_gate()
	if stage_data.number==2:
		for route_gate in f02_route_gates:
			if _studio_visible(float(route_gate["x"])-65,90):
				var opened: bool = F02Premium.unlocked(route_gate,film_reels,lever_states)
				F02Premium.draw_gate(self,route_gate,opened,scene_ambience_clock)
				if String(route_gate["id"])=="film":
					var lower_gate: Dictionary = route_gate.duplicate()
					lower_gate["top"]=230.0
					lower_gate["floor"]=540.0
					F02Premium.draw_gate(self,lower_gate,opened,scene_ambience_clock)
	for lever_index in range(lever_points.size()):
		_draw_lever(lever_index)
	for i in range(fragile_walls.size()):
		if stage_data.number==2 and i==F02Scenery.CURTAIN_PANEL:
			if _studio_visible(F02Scenery.CURTAIN.position.x,F02Scenery.CURTAIN.size.x):
				if not art_reference_mode and f02_master.ready and not fragile_broken[i]:
					f02_master.piece(self,"curtain_left",F02Scenery.CURTAIN)
				else:
					F02Scenery.draw_curtain(self,fragile_broken[i])
		elif not fragile_broken[i]:
			if stage_data.number==9:
				f09_art.piece(self,"shutter",fragile_walls[i])
			elif stage_data.number==8:
				f08_art.shutter(self,fragile_walls[i],Vector2(camera_x,camera_y))
			else:
				_draw_fragile_wall(fragile_walls[i])
		elif break_effects[i] > 0.0:
			_draw_paper_debris(fragile_walls[i], break_effects[i])
	for block in crates:
		if _studio_visible(block.position.x, block.size.x):
			if stage_data.number==2:
				var feet := Vector2(block.get_center().x,block.end.y)
				F02Details.contact(self,feet,F02Details.shadow_surface(feet,[ground_segments,raised_platforms,moving_platform_rects]),block.size.x+14.0)
			else:
				FinalEnvironment.draw_contact(self, Vector2(block.get_center().x, block.end.y), block.size.x + 12.0)
			_draw_crate(block)
	for beam in low_beams:
		_draw_low_beam(beam)
	for tunnel in nano_tunnels:
		_draw_nano_tunnel(tunnel)
	for rope in ropes:
		_draw_rope(rope)
	if stage_data.number==1 and not premium_rebuild.ready:
		_draw_studio_extras()
	if stage_data.number==2:
		for i in range(F02.REELS.size()):
			if not film_reels[i] and F02Items.reward_available(f02_barrels_broken,"film",i) and _studio_visible(F02.REELS[i].x-25,50):
				if not art_reference_mode and f02_master.ready:
					f02_master.film(self,F02.REELS[i],scene_ambience_clock)
				else:
					F02Env.draw_reel(self,F02.REELS[i],scene_ambience_clock,f02_art)
	if stage_data.number==2:
		_draw_f02_barrels()
		if not stage_complete:
			var target: Vector2=F02Mission.target(film_reels,lever_states,hero_pos)
			if absf(hero_pos.x-target.x)<155.0 and absf(hero_pos.y-target.y)<120.0 and _studio_visible(target.x-12,24):
				F02Mission.draw_target(self,target,scene_ambience_clock)
		for i in range(F02Stunts.PROPS.size()):
			var target: Rect2=F02Stunts.bounds(i)
			if _studio_visible(target.position.x-15,target.size.x+30):
				F02Stunts.draw_prop(self,i,F02Stunts.active(f02_stunts_done,i),scene_ambience_clock,f02_master if not art_reference_mode else null,f02_art)
	_draw_checkpoint()
	if stage_data.number not in [3,4,5,6,7,8,9]:
		_draw_rescue_npc()
	_draw_exit_door()
	var visible_coins: Array=f02_coin_index.within(camera_x-264.0,camera_x+SCREEN_WIDTH+264.0) if stage_data.number==2 else range(golden_hearts.size())
	for i in visible_coins:
		if not golden_heart_collected[i]:
			var point: Vector2=golden_hearts[i]
			if stage_data.number!=2 or F02Details.visible(Rect2(point-Vector2(18,18),Vector2(36,36)),camera_x,camera_y):
				_draw_golden_heart(point)
	for i in range(medals.size()):
		if not medal_collected[i] and (stage_data.number!=2 or _f02_medal_available(i)):
			_draw_medal(medals[i])
	for i in range(secret_rewards.size()):
		if i < fragile_broken.size() and fragile_broken[i] and not secret_collected[i]:
			if not (sandwich_pending_secret and sandwich_pending_index == i):
				if i == 0:
					_draw_sandwich_pickup(secret_rewards[i], false)
				else:
					_draw_secret_medal(secret_rewards[i])
	for i in range(combat_pickups.size()):
		if not pickup_collected[i] and (stage_data.number!=2 or F02Items.reward_available(f02_barrels_broken,"pickup",i)):
			if not (not sandwich_pending_secret and sandwich_pending_index == i):
				_draw_combat_pickup(combat_pickups[i])
	for i in range(nano_pickups.size()):
		if not nano_pickup_collected[i] or (stage_data.number!=2 and nano_charges == 0 and not _nano_active()):
			_draw_nano_pickup(nano_pickups[i])
	if stage_data.number==2 and f02_dropped_hammer.x>=0.0:
		_draw_combat_pickup(Vector3(f02_dropped_hammer.x,f02_dropped_hammer.y,1))
	if horn_effect_time > 0.0:
		_draw_horn_wave()
	if stage_data.number==8:
		_draw_f08_cast(Vector2(camera_x,camera_y))
	for i in range(enemy_positions.size()):
		if _is_f08_boss(i) and not f08_boss_awake:
			continue
		if stage_data.number==2 and i in F02.drop_enemy_indices() and _studio_visible(enemy_patrols[i].x-40,80):
			F02AAA.draw_hatch(self,enemy_patrols[i],f02_drop_elapsed[i])
		if _f02_drop_pending(i) and f02_drop_elapsed[i]<F02AAA.DROP_WARNING:
			continue
		if enemy_active[i] or (i < enemy_death_timer.size() and enemy_death_timer[i] > 0.0):
			if stage_data.number==2 and F02Details.visible(Rect2(enemy_positions[i]-Vector2(35,120),Vector2(70,125)),camera_x,camera_y):
				F02Details.contact(self,enemy_positions[i],F02Details.shadow_surface(enemy_positions[i],[ground_segments,raised_platforms,moving_platform_rects]),44.0)
			_draw_paper_enemy(enemy_positions[i], enemy_directions[i], enemy_stun[i] > 0.0, i)
	_draw_tripa_projectiles()
	for i in range(moving_obstacles.size()):
		if stage_data.number==2 and not F02Stunts.hazard_enabled(f02_stunts_done,"roll",i):
			continue
		var rolling_center: Vector2 = _obstacle_position(moving_obstacles[i], i)
		if stage_data.number==2:
			if _studio_visible(rolling_center.x-28.0,56.0):
				var feet := rolling_center+Vector2(0,OBSTACLE_RADIUS)
				F02Details.contact(self,feet,F02Details.shadow_surface(feet,[ground_segments,raised_platforms]),32.0)
				if not art_reference_mode and f02_master.ready and i!=0:
					f02_master.rolling(self,rolling_center,OBSTACLE_RADIUS)
				elif i==0 or not f02_art.cinematic_ready or not f02_art.draw_rotating(self,"cin_reel",rolling_center,Vector2.ONE*OBSTACLE_RADIUS*2.0,rolling_center.x/OBSTACLE_RADIUS):
					F02Env.draw_rolling_reel(self,rolling_center,rolling_center.x/OBSTACLE_RADIUS,i)
		else:
			_draw_rolling_obstacle(rolling_center)
	if stage_data.number==2:
		for i in range(f02_falling_props.size()):
			if not F02Stunts.hazard_enabled(f02_stunts_done,"fall",i):
				continue
			var spec: Vector4=f02_falling_props[i]
			if i<f02_fall_age.size() and f02_fall_age[i]>=0.0 and _studio_visible(spec.x-30.0,60.0):
				F02Hazard.draw_prop(self,spec,F02Hazard.local_clock(spec,f02_fall_age[i]),f02_art)
	if hurt_grace > 0.0 and not _hammer_special_active():
		_draw_respawn_shield()
	if hammer_tool_swinging and hammer_swing_time > 0.0 and combat_texture == null:
		_draw_hammer_swing()
	if ledge_hanging and not hero_animation_textures.has("ledge"):
		_draw_ledge_grip()

	if stage_data.number==2:
		if not swinging and not climbing and not ledge_hanging and not ledge_climbing:
			var support: Rect2=F02Details.shadow_with_pads(hero_pos,[ground_segments,raised_platforms,moving_platform_rects,crates,_f02_solid_barrels(),_f02_live_decks()],impulse_pads)
			F02Details.contact(self,hero_pos,support,48.0*nano_body_scale)
	elif stage_data.number in [3,4,5,6,7,8,9]:
		if not swinging and not climbing and not ledge_hanging and not ledge_climbing:
			var support: Rect2=F02Details.shadow_with_pads(hero_pos,[ground_segments,raised_platforms,moving_platform_rects,crates],impulse_pads)
			F02Details.contact(self,hero_pos,support,48.0*nano_body_scale)
	elif premium_rebuild.ready:
		_draw_cinematic_contact()
	# O Chapolin usa os sprites oficiais: nenhum pixel dele foi alterado.
	var hero_scale: float = nano_body_scale
	var visual_facing: int = 1 if climbing and hero_animation_textures.has("ladder") else (combat_facing if hammer_swing_time > 0.0 else facing)
	if (HeroMotion.enabled(stage_data.number,art_reference_mode) or (not art_reference_mode and (hero_walk.ready or hero_run_006.ready))) and HeroMotion.gait(current_animation) and hammer_swing_time<=0.0 and not climbing and not swinging and not ledge_hanging and not ledge_climbing:
		visual_facing=HeroMotion.travel_facing(hero_gait_travel,visual_facing)
	if hurt_animation_timer > 0.0:
		visual_facing = hurt_visual_facing
	if ledge_climbing and hero_animation_textures.has("ledge_climb"):
		# A borda permanece fixa durante todos os oito quadros.
		_world_draw_transform(ledge_edge - Vector2(camera_x, 0.0) + shake_offset, 0.0, Vector2(float(ledge_side), 1.0))
	elif ledge_hanging and hero_animation_textures.has("ledge"):
		# Origem no ponto de apoio: os pes podem balancar, a mao nao desliza.
		_world_draw_transform(ledge_edge - Vector2(camera_x, 0.0) + shake_offset, 0.0, Vector2(float(ledge_side), 1.0))
	elif stage_data.number in [3,4,5,6,7,8,9] and climbing and ((ladder_enter_elapsed>=0.0 and theatre_hero.has("ladder_enter")) or (ladder_exit_elapsed>=0.0 and theatre_hero.has("ladder_exit"))):
		var side: int=ladder_enter_side if ladder_enter_elapsed>=0.0 else ladder_exit_side
		_world_draw_transform(hero_pos.round()-Vector2(camera_x,0)+shake_offset,0.0,Vector2(float(side),1.0))
	elif climbing and ladder_enter_elapsed >= 0.0 and hero_animation_textures.has("ladder_enter"):
		# Origem na borda, com aproximacao suave pelo lado de chegada.
		var offset := AnimCatalog.ladder_enter_offset(ladder_enter_start_x + float(ladder_enter_side) * 8.0, ladder_enter_elapsed)
		var rim := Vector2(climb_ladder.get_center().x + offset - camera_x, climb_ladder.position.y)
		_world_draw_transform(rim + shake_offset, 0.0, Vector2(float(ladder_enter_side), 1.0))
	elif climbing and ladder_exit_elapsed >= 0.0 and hero_animation_textures.has("ladder_exit"):
		var rim := Vector2(climb_ladder.position.x + climb_ladder.size.x * 0.5 - camera_x, climb_ladder.position.y)
		_world_draw_transform(rim + shake_offset, 0.0, Vector2(float(ladder_exit_side), 1.0))
	elif swinging and hero_animation_textures.has("rope"):
		var grip := rope_anchor + Vector2(sin(rope_angle), cos(rope_angle)) * rope_grip_distance
		_world_draw_transform(grip - Vector2(camera_x, 0.0) + shake_offset, -rope_angle, Vector2(float(facing) * hero_scale, hero_scale))
	else:
		if _checkpoint_love_visible():
			visual_facing = checkpoint_love_facing
		_world_draw_transform(Vector2(hero_pos.x - camera_x, roundf(hero_pos.y)) + shake_offset, 0.0, Vector2(float(visual_facing) * hero_scale, hero_scale))
	# Pisca durante a invulnerabilidade sem alterar os sprites oficiais.
	if _get_up_active() or _defeat_active() or _hammer_special_active() or hurt_animation_timer > 0.0 or hurt_grace <= 0.0 or int(hurt_grace * 14.0) % 2 == 0:
		_draw_chapolin()
	_world_draw_transform(Vector2(-camera_x, 0.0) + shake_offset, 0.0, Vector2.ONE)
	if stage_data.number==8:
		f08_art.arena_cover(self,Vector2(camera_x,camera_y))
	if _hammer_special_active():
		_draw_hammer_special_flight()
	if premium_rebuild.ready and (_nano_shrinking() or _nano_growing()):
		var resize_elapsed: float = nano_shrink_elapsed if _nano_shrinking() else nano_grow_elapsed
		Cinematic.resize_aura(self,hero_pos,STAND_HEIGHT*nano_body_scale,resize_elapsed/AnimCatalog.NANO_RESIZE_SECONDS)
	feedback.draw_on(self)
	if stage_data.number==1 and ca_env_003_ready:
		if not premium_rebuild.ready:
			_draw_ca_env_003_foreground(shake_offset)
	if stage_data.number==1 and premium_rebuild.ready:
		_world_draw_transform(Vector2(-camera_x, 0.0) + shake_offset, 0.0, Vector2.ONE)
		premium_rebuild.draw_curtains(self, camera_x, SCREEN_WIDTH, stage_data.WORLD_WIDTH, scene_ambience_clock)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	if stage_data.number==1 and city_lights_art != null and not ca_env_003_ready:
		# O pano dos refletores vem depois dos personagens mas antes do HUD:
		# feixes e cortinas se sobrepoem a cena, nunca aos controles.
		draw_texture_rect(city_lights_art, Rect2(0.0, 0.0, SCREEN_WIDTH, 360.0), false, Color(1.0, 1.0, 1.0, 0.30))
	_draw_cinematic_atmosphere()
	_draw_act_banner()
	_draw_controls()
	_draw_tutorial_hint()
	if stage_data.number==2 and not story_active and not pause_menu_open and not stage_complete and not game_over:
		F02Mission.draw_panel(self,film_reels,lever_states,hero_pos)
	_draw_combat_notice()
	# A cartela antiga de prologo foi aposentada: a HUD v3 ja mostra
	# titulo e objetivo. Nao desenhar nenhum segundo banner durante a fase.
	if pause_menu_open:
		_draw_pause_inventory()
	if stage_complete:
		_draw_finish_screen()
	elif game_over:
		_draw_game_over()
	if title_active:
		_draw_title_screen()
		draw_string(ThemeDB.fallback_font, Vector2(15.0, 354.0), "F02 MASTER 001 | "+installed_build, HORIZONTAL_ALIGNMENT_LEFT, -1, 9, Color("#e0c18d"))
	elif art_reference_mode and not stage_complete and not game_over and not pause_menu_open:
		draw_string(ThemeDB.fallback_font,Vector2(4,354),"ART REFERENCE 001 | "+("13 PNGs REAIS" if art_reference.ready else "ASSETS AUSENTES"),HORIZONTAL_ALIGNMENT_LEFT,-1,9,Color("#e8c38c"))
	elif test_run and stage_data.number in [3,4,5,6,7,8,9] and not stage_complete and not game_over and not pause_menu_open:
		var status := _theatre_status()
		draw_string(ThemeDB.fallback_font,Vector2(5,353),status,HORIZONTAL_ALIGNMENT_LEFT,625,10,Color("#efc482"))
	elif test_run and not stage_complete and not game_over and not pause_menu_open:
		draw_string(ThemeDB.fallback_font,Vector2(4,354),(("F02 MASTER HD" if f02_master.ready else ("F02 DEPTH HD" if f02_art.depth_ready else ("F02 POLISH HD" if f02_art.scenic_ready else ("F02 DETAILS HD" if f02_art.cinematic_ready else ("F02 AAA HD" if f02_art.ready else ("F02 BUNDLED" if _f02_bundled_active() else "F02 BASE"))))))+ ((" | WALK 004" if hero_walk.ready else (" | RUN 003" if hero_run.ready else (" | IDLE 001" if hero_idle.ready else " | HERO 002"))) if not art_reference_mode else " | TESTE") if stage_data.number==2 else "TESTE • SEM SALVAR"),HORIZONTAL_ALIGNMENT_LEFT,-1,9,Color("#e8c38c"))
	if not art_reference_mode and (title_active or stage_data.number==2 or (hero_refined.exclusive and stage_data.number not in [3,4,5,6,7,8,9])) and not stage_complete and not game_over and not pause_menu_open:
		var ref_label := "REF 001 %d/3" % hero_refined.textures.size()
		if hero_refined.exclusive:
			var action := _refined_only_action()
			if title_active:
				ref_label="REF PRIORITY 9/9 | MENU"
			elif not action.is_empty() and hero_refined.has(action):
				ref_label="REF "+action.to_upper()+" %02d/%02d" % [_refined_frame(action)+1,int(HeroRefined.spec(action)["frames"])]
			else:
				var source := "CA16" if not _approved_motion_state(current_animation).is_empty() else "ANTERIOR"
				ref_label=source+" | "+current_animation.to_upper()
		elif FileAccess.file_exists(HeroRefined.ONLY_FLAG):
			ref_label="REF PRIORITY INCOMPLETO %d/9" % hero_refined.textures.size()
		draw_string(ThemeDB.fallback_font,Vector2(350,343),ref_label,HORIZONTAL_ALIGNMENT_LEFT,-1,9,Color("#a6ceb4") if hero_refined.exclusive or hero_refined.textures.size()==3 else Color("#e7a18d"))

# CA-F02-FINAL-001: show the next required action, including after both reels.
func _f02_next_objective() -> String:
	return F02Mission.next_label(film_reels,lever_states,stage_complete)

func _tutorial_objective() -> String:
	if stage_data.number==9:
		if stage_complete:
			return "A CASA PAROU DE PINGAR"
		if not puzzle_gate_open:
			return "CHEGUE À GALERIA E ACIONE A PLACA"
		for i in range(lever_states.size()):
			if not lever_states[i]:
				return ["FECHE A VÁLVULA","REFAÇA AS TELHAS","MOSTRE O CONSERTO AO SENHORIO"][i]
		return "SAIA PELA PORTA DO PÁTIO"
	if stage_data.number==8:
		if stage_complete or f08_boss_captured:
			return "TRIPA SECA CAPTURADO"
		for i in range(lever_states.size()):
			if not lever_states[i]:
				return ["TRIPA SECA FUGIU PARA O BAIRRO • ABRA O BECO","AVISE OS MORADORES NO MERCADO","RELIGUE A FONTE PARA PASSAR PELA PRAÇA"][i]
		if f08_boss_awake:
			return "DUELO NA RUA • TRIPA SECA" if enemy_phase[F08.BOSS_SLOT]>1 else "DUELO NA CANTINA • TRIPA SECA"
		return "ENCONTRE TRIPA SECA NA CANTINA"
	if stage_data.number==7:
		if stage_complete:
			return "BEBÊ ENCONTRADO"
		if not f07_has_key:
			return "PEGUE A CHAVE NO PORÃO"
		if not lever_states[1]:
			return "ABRA O QUARTO E PROCURE BEBÊ"
		if not lever_states[2]:
			return "PASSE PELO PONTO SEGURO" if not checkpoint_active else "SIGA TRIPA SECA ATÉ O TELHADO"
		return "ACHE BEBÊ NO BEIRAL" if _tutorial_exit_ready() else "PERSIGA TRIPA SECA"
	if stage_data.number==6:
		if stage_complete:
			return "AUTOMÓVEL CONSERTADO"
		if not lever_states[0]:
			return "RESTABELEÇA A PRESSÃO NO FOSSO"
		if not lever_states[1]:
			return "REGULE O MOTOR NA PASSARELA"
		if not lever_states[3]:
			return "ALINHE AS RODAS NA PASSARELA SUPERIOR"
		if not lever_states[2]:
			return "ACIONE A IGNIÇÃO NA ÁREA DE TESTES"
		return "SIGA ATÉ A SAÍDA" if _lever_gate_open() else "AGUARDE O TESTE DO AUTOMÓVEL"
	if stage_data.number in [3,4,5,6,7,8,9]:
		if stage_data.number==5 and not stage_complete:
			return "CHEGUE À PORTA DA CASA"
		if stage_data.number==4 and not stage_complete:
			return "ENCONTRE O CAMARIM DA LUA"
		return "EXPLORE O TEATRO" if not stage_complete else "PERCURSO CONCLUÍDO"
	if stage_data.number==2:
		return _f02_next_objective()
	if stage_complete:
		return "RESGATE CONCLUIDO"
	if hero_pos.x > 4150.0:
		if _tutorial_exit_ready():
			return "RESGATE A MORADORA"
		return "TERMINE OS MECANISMOS"
	if hero_pos.x >= 2880.0 and not _lever_gate_open():
		return "ABRA A GRADE"
	if hero_pos.x >= 3020.0 and not lever_states[1]:
		return "LIGUE A PLATAFORMA"
	return String(stage_data.lesson_at(hero_pos.x)["title"])

func _tutorial_hint() -> String:
	if title_active or story_active or pause_menu_open or stage_complete or game_over or _defeat_active() or _get_up_active() or _hammer_special_active():
		return ""
	if act_banner_timer > 0.0:
		return ""
	if ledge_hanging:
		return "CIMA ou PULO: subir. BAIXO: soltar."
	if ledge_climbing:
		return "Subindo a borda..."
	if swinging:
		return "Balance; BAIXO alonga a corda; PULO solta."
	if climbing:
		return "CIMA ou BAIXO; PULO para soltar."
	if _context_action_available():
		return "AÇÃO aciona o painel." if stage_data.number==6 else "AÇÃO interage com o mecanismo (E)."
	for route in bonus_routes:
		var spring: Rect2 = impulse_pads[int(route["pad"])]["rect"]
		if absf(hero_pos.x - spring.get_center().x) < 65.0 and absf(hero_pos.y - spring.position.y) < 90.0:
			return String(route["hint"])
	for pad in impulse_pads:
		var spring: Rect2 = pad["rect"]
		if absf(hero_pos.x - spring.get_center().x) < 65.0 and absf(hero_pos.y - spring.position.y) < 90.0:
			if stage_data.number==6 and pad.get("car_hood",false):
				return "Pouse no capô aberto para ganhar altura!"
			return "Pule sobre o trampolim para ganhar altura!" if stage_data.number in [3,4,5,6,7,8,9] else "Segure PULO e caia no toldo para quicar!"
	for i in range(enemy_positions.size()):
		if not enemy_active[i] or absf(hero_pos.x - enemy_positions[i].x) > 135.0 or absf(hero_pos.y - enemy_positions[i].y) > 55.0:
			continue
		if enemy_stun[i] > 0.0:
			return "Inimigo paralisado! Aproveite para atacar."
		if enemy_attack_windup[i] > 0.0:
			return "Vai atacar! Recue ou pule."
		if enemy_recovery[i] > 0.0:
			return "Agora! Contra-ataque."
	if stage_data.number==9:
		if lever_states.size()==3 and lever_states[2]:
			return "Casa seca. Saída pelo pátio à direita."
		if hero_pos.y>400.0 and puzzle_gate_open:
			return "Passe a grade, suba pelo armário até a válvula e volte pela escada."
		return String(F09.lesson_at(hero_pos.x)["touch"])
	if stage_data.number==8:
		var lane:=F08.lesson_at(hero_pos.x)
		if hero_pos.x>4790.0 and not _lever_gate_open():
			return "O portão depende do comando do beco e do alarme do mercado."
		if f08_boss_captured:
			return "Tripa Seca se rendeu. Siga à saída."
		if f08_boss_awake:
			if f08_boss_retreating:
				return "Ele recuou para a rua. Siga-o!"
			return "Agache no disparo alto; pule no baixo."
		if lever_states.size()==3 and lever_states[2]:
			return "Fonte ligada: siga para a cantina."
		if hero_pos.y>380.0 and lever_states.size()==3 and lever_states[0]:
			return "Beco aberto. Suba pela escada à direita."
		return String(lane["touch"])
	if stage_data.number==6:
		if hero_pos.y>381.0:
			return "Use a escada para voltar à oficina."
		if hero_pos.x>=5190.0 and hero_pos.x<6090.0 and not lever_states[3]:
			return "Suba pelo capô ou elevador e alinhe as rodas."
		if hero_pos.x>6120.0:
			return "Teste o carro depois de concluir os três reparos."
		return "Luz âmbar avisa quando óleo, portas e faíscas vão ativar."
	if stage_data.number==5:
		if hero_pos.y>390.0:
			if hero_pos.x>1030 and hero_pos.x<1390 and not puzzle_gate_open:
				return "Empurre a caixa azul até a placa amarela."
			if hero_pos.x>2780 and hero_pos.x<3210 and not _lever_gate_open():
				return "Acione a alavanca junto à bomba para abrir o portão."
			return "FUNDAÇÕES • Suba pelas escadas ou pelo elevador."
		if hero_pos.y<=180:
			return "ANDAIMES • Use o carro para cruzar o vão do guincho."
		return "Siga para a direita até a porta azul da fachada."
	if stage_data.number==4:
		if hero_pos.y>390.0:
			if hero_pos.x>1180 and hero_pos.x<1550 and not puzzle_gate_open:
				return "Empurre a caixa até a estrela para abrir a grade."
			if hero_pos.x>2610 and hero_pos.x<3150 and not _lever_gate_open():
				return "Use a alavanca para deslocar a estante."
			return "OFICINA • Volte ao palco pela escada ou pelo elevador."
		if hero_pos.y<=180:
			return "PASSARELAS • Desça perto do camarim da lua."
		return "Siga até a saída à direita do camarim da lua."
	if stage_data.number==3:
		if hero_pos.y>390.0:
			return "SUBSOLO: use as escadas ou os montacargas."
		if hero_pos.y<=180.0:
			return "PASSARELAS: atravesse as pontes e os vãos."
		return "PALCO: explore acima e abaixo; saída à direita."
	if stage_data.number==2:
		if not fragile_broken[F02Scenery.CURTAIN_PANEL] and absf(hero_pos.x-F02Scenery.CURTAIN.position.x)<75.0 and absf(hero_pos.y-F02Scenery.CURTAIN.end.y)<15.0:
			return "Uma cortina suspeita... tente atacar!"
		for i in range(f02_deck_age.size()):
			if f02_deck_age[i]>0.0 and _on_surface(hero_pos.x,hero_pos.y,F02Scenery.DECKS[i]):
				return "A madeira está cedendo! Pule!"
		for i in range(F02Stunts.PROPS.size()):
			var target: Rect2=F02Stunts.bounds(i)
			if not F02Stunts.active(f02_stunts_done,i) and absf(hero_pos.x-target.get_center().x)<72.0 and absf(hero_pos.y-float(F02Stunts.PROPS[i][1]))<15.0:
				return F02Stunts.hint(i)
		for i in range(f02_barrels_broken.size()):
			var barrel: Rect2 = F02Items.bounds(i)
			if not f02_barrels_broken[i] and absf(hero_pos.x-barrel.get_center().x)<85.0 and absf(hero_pos.y-barrel.end.y)<55.0:
				return "Ataque ou marreta: quebre o barril; pule para subir."
		if hero_pos.y>330.0 and hero_pos.x>=1248.0 and hero_pos.x<=1642.0:
			if not film_reels[0] and hero_pos.x<1350.0:
				return "Escada de retorno à esquerda: volte ao filme."
			return "Caixa sobre a placa: libera medalha. Elevador à direita: saída."
		if hero_pos.y>385.0 and F02Vertical.in_lower_bay(hero_pos.x):
			return "Acione o acesso; suba no elevador à direita." if not lever_states[0] else "Acesso aberto! Elevador à direita."
		if hero_pos.y<=62.0 and hero_pos.x>=1700.0 and hero_pos.x<=2220.0 and not (lever_states[2] and lever_states[3] and lever_states[4]):
			return "Acenda os refletores da cabine; desça pelo outro lado."
		if hero_pos.x>=2700.0 and hero_pos.x<3290.0 and not lever_states[0]:
			return "Desça ao subsolo. O acesso está no andar inferior."
		var gate_hint: String = F02Premium.near_locked(f02_route_gates,film_reels,lever_states,hero_pos.x)
		if not gate_hint.is_empty():
			return gate_hint
		if absf(hero_pos.x-4680.0)<120.0 and hero_pos.y>268.0:
			return "Nanicolina: passagem baixa. Ou siga pelo alto."
		if hero_pos.x>5100.0 and not _tutorial_exit_ready():
			return F02Mission.route_hint(film_reels,lever_states,hero_pos)
		return F02Mission.route_hint(film_reels,lever_states,hero_pos)
	if hero_pos.x > stage_data.exit_door().position.x - 120.0 and not _tutorial_exit_ready():
		return "Ative a placa e as duas alavancas restantes."
	if hero_pos.x >= 2680.0 and hero_pos.x < 2815.0 and not _nano_active() and nano_charges == 0:
		return "Volte a capsula para recarregar a Nanicolina."
	var lesson := stage_data.lesson_at(hero_pos.x)
	return String(lesson["touch"] if OS.has_feature("mobile") or joystick_touch_id != -1 else lesson["keys"])

func _draw_tutorial_hint() -> void:
	var hint := _tutorial_hint()
	if hint.is_empty():
		return
	var lesson := stage_data.lesson_at(hero_pos.x)
	var heading := "TRECHO %02d/%02d  %s" % [int(lesson["number"]), int(lesson["total"]), String(lesson["title"])]
	if stage_data.number==2:
		heading=F02Vertical.band(hero_pos.y)+"  •  "+String(lesson["title"])
	elif stage_data.number in [3,4,5,6,7,8,9]:
		heading=_test_layout().band(hero_pos.y)+"  •  "+String(lesson["title"])
	var font := ThemeDB.fallback_font
	var width := maxf(font.get_string_size(hint, HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x, font.get_string_size(heading, HORIZONTAL_ALIGNMENT_LEFT, -1, 10).x) + 24.0
	var left := (SCREEN_WIDTH - width) * 0.5
	draw_rect(Rect2(left, 39.0, width, 34.0), Color(0.045, 0.04, 0.08, 0.90))
	draw_rect(Rect2(left, 39.0, 3.0, 34.0), Color("#e6b65f"))
	_draw_retro_text(Vector2(left + 12.0, 52.0), heading, 10, Color("#edbd68"))
	_draw_retro_text(Vector2(left + 12.0, 66.0), hint, 12, Color("#fff0cf"))
	var progress := clampf(hero_pos.x / stage_data.WORLD_WIDTH, 0.0, 1.0)
	if stage_data.number==2:
		progress=float(F02Mission.completed(film_reels,lever_states))/float(F02Mission.TOTAL)
	draw_rect(Rect2(left + 3.0, 71.0, width - 3.0, 2.0), Color("#3f3746"))
	draw_rect(Rect2(left + 3.0, 71.0, (width - 3.0) * progress, 2.0), Color("#cda36e"))


func _begin_from_title(new_game: bool) -> void:
	if not title_active:
		return
	run_touch_id = -1
	title_active = false
	_release_joystick()
	jump_requested = false
	if new_game:
		# Novo jogo limpa a moeda de vidas da aventura, mas preserva recordes
		# de desempenho do perfil.
		golden_heart_bank = 0
		if stage_data.number!=1:
			stage_data.select_stage(1)
			art_reference_mode=false
			_configure_stage_geometry()
		_restart_stage()
	else:
		# Continua do ultimo checkpoint, inclusive se o prologo foi interrompido.
		if not intro_seen and not stage_complete and not game_over:
			_start_story("intro")
		else:
			stage_banner_timer = STAGE_BANNER_DURATION
	queue_redraw()

func _draw_cinematic_atmosphere() -> void:
	# Camada barata para mobile: vinheta suave e poeira cenografica.
	draw_rect(Rect2(0.0, 0.0, 7.0, 360.0), Color(0.03, 0.03, 0.07, 0.26))
	draw_rect(Rect2(633.0, 0.0, 7.0, 360.0), Color(0.03, 0.03, 0.07, 0.26))
	draw_rect(Rect2(0.0, 345.0, 640.0, 15.0), Color(0.03, 0.03, 0.07, 0.23))
	for i in range(16):
		var drift: float = scene_ambience_clock * (4.0 + float(i % 4))
		var x: float = fposmod(35.0 + float(i * 71) + drift - camera_x * 0.07, 640.0)
		var y: float = 85.0 + float((i * 41) % 192) + sin(scene_ambience_clock * 0.6 + float(i)) * 7.0
		draw_circle(Vector2(x, y), 1.3 if i % 3 == 0 else 0.8, Color(0.98, 0.84, 0.63, 0.24))


func _draw_title_screen() -> void:
	# Abertura com tipografia, escudo e o sprite oficial do personagem.
	# A cidade aparece ao fundo; nenhum arquivo de arte e substituido.
	draw_rect(Rect2(0.0, 0.0, 640.0, 360.0), Color(0.03, 0.04, 0.08, 0.93))
	draw_rect(Rect2(0.0, 0.0, 640.0, 28.0), Color("#171522"))
	draw_rect(Rect2(0.0, 336.0, 640.0, 24.0), Color("#171522"))
	for i in range(20):
		var frame_x: float = 12.0 + float(i) * 32.0
		draw_rect(Rect2(frame_x, 8.0, 14.0, 10.0), Color("#51434b"))
		draw_rect(Rect2(frame_x, 343.0, 14.0, 10.0), Color("#51434b"))
	var glow: float = 0.06 + sin(title_clock * 1.2) * 0.02
	draw_circle(Vector2(490.0, 157.0), 114.0, Color(0.88, 0.43, 0.20, glow))
	draw_circle(Vector2(490.0, 157.0), 85.0, Color(0.85, 0.48, 0.24, 0.10))
	# Moldura vertical de poster televisivo.
	draw_rect(Rect2(425.0, 55.0, 126.0, 219.0), Color("#48363d"))
	draw_rect(Rect2(429.0, 59.0, 118.0, 211.0), Color("#7e5145"))
	if hero_refined.exclusive:
		var portrait_cell := Vector2(192,192)
		var portrait_frame := HeroRefined.idle_frame(title_clock)
		var portrait_dest := Rect2(Vector2(488,263)-HeroRefined.contact_pivot("idle",portrait_frame)*1.35,portrait_cell*1.35)
		draw_texture_rect_region(hero_refined.textures["idle"] as Texture2D,portrait_dest,Rect2(Vector2(float(portrait_frame)*192,0),portrait_cell),Color.WHITE,false,true)
	elif hero_alert_011.ready:
		# The title portrait is a separate composition, with uniform aspect ratio.
		var portrait_factor := 1.35
		var portrait_size := Vector2(HeroAlert011.CELL,HeroAlert011.CELL)
		var portrait_dest := Rect2(Vector2(488,263)-HeroAlert011.PIVOT*portrait_factor,portrait_size*portrait_factor)
		var portrait_frame := HeroAlert011.frame_at(title_clock)
		draw_texture_rect_region(hero_alert_011.texture,portrait_dest,Rect2(Vector2(float(portrait_frame)*HeroAlert011.CELL,0),portrait_size),Color.WHITE,false,true)
	elif idle_texture != null:
		var frame_width: float = float(idle_texture.get_width()) / 8.0
		var frame_height: float = float(idle_texture.get_height())
		draw_texture_rect_region(idle_texture, Rect2(437.0, 74.0, 104.0, 190.0), Rect2(0.0, 0.0, frame_width, frame_height), Color.WHITE, false, true)
	draw_rect(Rect2(45.0, 76.0, 344.0, 3.0), Color("#d69a4e"))
	draw_string(ThemeDB.fallback_font, Vector2(44.0, 123.0), "CHAPOLIN", HORIZONTAL_ALIGNMENT_LEFT, -1, 48, Color("#f8e2b4"))
	draw_string(ThemeDB.fallback_font, Vector2(48.0, 162.0), "ADVENTURES", HORIZONTAL_ALIGNMENT_LEFT, -1, 31, Color("#db8650"))
	draw_rect(Rect2(47.0, 177.0, 275.0, 1.0), Color("#6f5550"))
	draw_string(ThemeDB.fallback_font, Vector2(48.0, 199.0), "UMA AVENTURA EM ESTILO RETRO", HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color("#e0c9ac"))
	draw_string(ThemeDB.fallback_font, Vector2(48.0, 220.0), "NO UNIVERSO DO HEROI COLORADO", HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color("#bca797"))
	draw_rect(TITLE_PLAY_RECT, Color("#b86d37"))
	draw_rect(Rect2(64.0, 249.0, 203.0, 46.0), Color("#754735"))
	draw_rect(TITLE_NEW_RECT, Color("#554551"))
	draw_rect(Rect2(290.0, 249.0, 203.0, 46.0), Color("#302f40"))
	draw_rect(CAST_PREVIEW_RECT,Color("#a47b4b"))
	draw_string(ThemeDB.fallback_font,Vector2(505,321),"FASES",HORIZONTAL_ALIGNMENT_CENTER,126,14,Color("#fff0ce"))
	var main_label := "CONTINUAR" if title_has_save else "JOGAR"
	draw_string(ThemeDB.fallback_font, Vector2(100.0, 280.0), main_label, HORIZONTAL_ALIGNMENT_LEFT, -1, 21, Color("#fff2dc"))
	draw_string(ThemeDB.fallback_font, Vector2(314.0, 280.0), "NOVO JOGO", HORIZONTAL_ALIGNMENT_LEFT, -1, 19, Color("#f0d7bb"))
	draw_string(ThemeDB.fallback_font, Vector2(68.0, 324.0), "AVENTURA 01  |  %s" % String(stage_metadata.get("stage_title", "CIDADE DE PAPELAO")), HORIZONTAL_ALIGNMENT_LEFT, -1, 13, Color("#c4aa94"))
	draw_string(ThemeDB.fallback_font,Vector2(355,354),_hero_pack_status(),HORIZONTAL_ALIGNMENT_RIGHT,275,10,Color("#e0c18d"))
	var stage_id: String = String(stage_metadata.get("id", "prologo_cidade_papelao"))
	if stage_records.has(stage_id) and stage_records[stage_id] is Dictionary:
		var record: Dictionary = stage_records[stage_id]
		var best_rank: String = String(record.get("best_rank", "--"))
		var best_time: float = float(record.get("best_time_seconds", 0.0))
		var record_text := "RECORDE  RANK %s" % best_rank
		if best_time > 0.0:
			record_text += "  |  %s" % _format_stage_time(best_time)
		draw_string(ThemeDB.fallback_font, Vector2(68.0, 343.0), record_text, HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color("#e0c18d"))
	if title_has_save:
		draw_string(ThemeDB.fallback_font, Vector2(318.0, 310.0), "REINICIA A AVENTURA", HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color("#b9a498"))

# Arte de palco: apenas decoracao. Nenhuma superficie entra na fisica.
func _studio_visible(x: float, width: float = 0.0) -> bool:
	return x + width >= camera_x - 240.0 and x <= camera_x + SCREEN_WIDTH + 240.0

func _draw_studio_sets() -> void:
	# A arquitetura premium e composta depois das coxias. Mantemos os letreiros e feixes.
	# Letreiros em texto real, pois o importador SVG nao depende de fontes.
	_studio_sign(Vector2(91.0, 82.0), "ESTUDIO  01", Color("#e0bc86"), 12)
	_studio_sign(Vector2(515.0, 86.0), "ENSAIO", Color("#c9bba7"), 11)
	_studio_sign(Vector2(893.0, 69.0), "CENOGRAFIA", Color("#ddba88"), 12)
	_studio_sign(Vector2(1360.0, 65.0), "PROPS", Color("#d4bd9b"), 11)
	_studio_sign(Vector2(2111.0, 83.0), "FIGURANTES", Color("#dfca9f"), 11)
	_studio_sign(Vector2(2604.0, 84.0), "CONTROLE", Color("#a5c7bf"), 11)
	_studio_sign(Vector2(4195.0, 69.0), "TAKE FINAL", Color("#e8b88a"), 13)
	var on_air := Color("#e2a29a") if sin(scene_ambience_clock * 2.0) > -0.85 else Color("#916263")
	_studio_sign(Vector2(4662.0, 85.0), "NO AR", on_air, 13)
	# Feixes discretos por tras dos atores. A cor varia conforme a ala.
	for i in range(0, 25):
		var x := 75.0 + float(i) * 196.0
		if not _studio_visible(x - 100.0, 200.0):
			continue
		var warmth := Color(1.0, 0.79, 0.53, 0.035)
		if x >= 2040.0 and x < 3320.0:
			warmth = Color(0.61, 0.83, 0.91, 0.040)
		draw_colored_polygon(PackedVector2Array([Vector2(x - 8.0, 58.0), Vector2(x + 8.0, 58.0), Vector2(x + 86.0, 290.0), Vector2(x - 86.0, 290.0)]), warmth)
		draw_colored_polygon(PackedVector2Array([Vector2(x - 4.0, 58.0), Vector2(x + 4.0, 58.0), Vector2(x + 42.0, 290.0), Vector2(x - 42.0, 290.0)]), warmth)
	# Marcas de emenda do set, nunca paredes ou plataformas falsas.
	for x in [860.0, 2040.0, 3320.0]:
		if _studio_visible(x - 12.0, 24.0):
			draw_rect(Rect2(x - 4.0, 58.0, 8.0, 226.0), Color(0.12, 0.10, 0.17, 0.47))
			draw_line(Vector2(x, 58.0), Vector2(x, 284.0), Color("#79646a"), 1.0)

func _studio_sign(pos: Vector2, value: String, tint: Color, size: int) -> void:
	if _studio_visible(pos.x, 160.0):
		_draw_retro_text(pos, value, size, tint)

func _draw_studio_ceiling() -> void:
	# Completa a cenografia que aparece acima do palco durante a subida.
	# Estruturas de teto puramente visuais, sem novas colisoes.
	if camera_y >= -0.01:
		return
	var left: float = floorf((camera_x - 360.0) / 64.0) * 64.0
	var right: float = camera_x + SCREEN_WIDTH + 360.0
	var height: float = maxf(220.0, -camera_y + 120.0)
	draw_rect(Rect2(left, -height, right - left, height), Color("#20212e"))
	draw_rect(Rect2(left, -height, right - left, 12.0), Color("#30303e"))
	for i in range(int(ceilf((right - left) / 64.0))):
		var x := left + float(i) * 64.0
		draw_line(Vector2(x, -height), Vector2(x, -12.0), Color("#302e3b"), 3.0)
		draw_line(Vector2(x, -29.0), Vector2(x + 32.0, -8.0), Color("#4b4351"), 2.0)
		draw_line(Vector2(x + 32.0, -8.0), Vector2(x + 64.0, -29.0), Color("#4b4351"), 2.0)
	draw_rect(Rect2(left, -31.0, right - left, 3.0), Color("#64515b"))
	draw_rect(Rect2(left, -8.0, right - left, 8.0), Color("#2b2735"))

func _draw_studio_wings() -> void:
	# Extensao puramente visual da coxia: nao acrescenta piso ou objetos
	# jogaveis. As cortinas marcam claramente o limite real do estúdio.
	var wing_width := SCREEN_WIDTH * 0.5 + 24.0
	for side in [-1, 1]:
		var edge := 0.0 if side < 0 else stage_data.WORLD_WIDTH
		var left := edge - wing_width if side < 0 else edge
		if not _studio_visible(left, wing_width):
			continue
		draw_rect(Rect2(left, 0.0, wing_width, 360.0), Color("#20202e"))
		draw_rect(Rect2(left, 38.0, wing_width, 262.0), Color("#302735"))
		for i in range(int(ceilf(wing_width / 18.0))):
			var x := left + float(i) * 18.0
			draw_rect(Rect2(x, 42.0, 8.0, 244.0), Color("#211e2a"))
			draw_rect(Rect2(x + 9.0, 42.0, 3.0, 244.0), Color("#55404e"))
		draw_rect(Rect2(left, 25.0, wing_width, 12.0), Color("#45404c"))
		draw_rect(Rect2(left, 300.0, wing_width, 60.0), Color("#211e28"))
		draw_line(Vector2(edge, 40.0), Vector2(edge, 300.0), Color("#a08062"), 3.0)
		var sign_x := edge - 125.0 if side < 0 else edge + 36.0
		_draw_retro_text(Vector2(sign_x, 115.0), "BASTIDORES", 11, Color("#a58e80"))

func _draw_swim_pool() -> void:
	if not _studio_visible(Recovered.SWIM_LEFT,Recovered.POOL.size.x):return
	draw_rect(Recovered.POOL,Color("#21434d"))
	if swim_water_texture!=null:
		var tile:=Vector2(64,32)
		for row in range(4):
			for col in range(4):
				var origin:=Recovered.POOL.position+Vector2(col*tile.x,row*tile.y)
				var size:=Vector2(minf(tile.x,Recovered.POOL.end.x-origin.x),minf(tile.y,Recovered.POOL.end.y-origin.y))
				if size.x>0 and size.y>0:
					draw_texture_rect_region(swim_water_texture,Rect2(origin,size),Rect2(Vector2.ZERO,size))
	draw_line(Recovered.POOL.position,Vector2(Recovered.POOL.end.x,Recovered.SWIM_SURFACE),Color("#7cc4c7"),2.0)
	draw_rect(Rect2(Recovered.SWIM_LEFT,Recovered.SWIM_BOTTOM-5,Recovered.POOL.size.x,5),Color("#192b33"))

func _draw_studio_pit_depth() -> void:
	# Os vaos tem sombra e estrutura abaixo do piso, sem falsa travessia.
	for i in range(ground_segments.size() - 1):
		var left: float = ground_segments[i].end.x
		var right: float = ground_segments[i + 1].position.x
		if not _studio_visible(left, right - left):
			continue
		draw_rect(Rect2(left, 300.0, right - left, 60.0), Color("#161622"))
		draw_rect(Rect2(left, 300.0, 7.0, 60.0), Color("#49383a"))
		draw_rect(Rect2(right - 7.0, 300.0, 7.0, 60.0), Color("#49383a"))
		draw_line(Vector2(left + 7.0, 307.0), Vector2(right - 7.0, 352.0), Color("#302735"), 3.0)
		draw_line(Vector2(left + 7.0, 352.0), Vector2(right - 7.0, 307.0), Color("#302735"), 3.0)
		PremiumTiles.draw_pit(self, left, right)

func _draw_studio_floor_trim() -> void:
	for surface in ground_segments + raised_platforms:
		if not _studio_visible(surface.position.x, surface.size.x):
			continue
		var left: float = maxf(surface.position.x, floorf((camera_x - 240.0) / 36.0) * 36.0)
		var right: float = minf(surface.end.x, camera_x + SCREEN_WIDTH + 240.0)
		if right <= left:
			continue
		# Filete de contato e sombra: a linha clara marca o topo colidivel.
		draw_line(Vector2(left, surface.position.y), Vector2(right, surface.position.y), Color("#d6b48b"), 1.0)
		draw_line(Vector2(left, surface.position.y + 4.0), Vector2(right, surface.position.y + 4.0), Color(0.16, 0.10, 0.12, 0.38), 1.0)
		var x := surface.position.x + floorf((left - surface.position.x) / 36.0) * 36.0 + 8.0
		while x < right - 2.0:
			if x >= left:
				draw_rect(Rect2(x, surface.position.y + 8.0, 2.0, 2.0), Color("#4a3536"))
				draw_rect(Rect2(x, surface.position.y + 7.0, 1.0, 1.0), Color("#e5c39a"))
			x += 36.0

func _draw_studio_direction_markers() -> void:
	# Somente marcas de aprendizado; sem texto flutuando sobre a HUD.
	for beam in low_beams:
		if _studio_visible(beam.position.x, beam.size.x):
			var p := beam.get_center() + Vector2(0.0, -beam.size.y * 0.5 - 12.0)
			draw_colored_polygon(PackedVector2Array([p + Vector2(-7.0, -4.0), p + Vector2(7.0, -4.0), p + Vector2(0.0, 4.0)]), Color("#e0b679"))
	for grip in ledge_grab_points:
		if _studio_visible(grip.x - 14.0, 28.0):
			var end := Vector2(grip.x, grip.y)
			draw_line(end + Vector2(0.0, -1.0), end + Vector2(grip.z * 14.0, -1.0), Color("#f1d09b"), 2.0)
	for plate in pressure_plates:
		if _studio_visible(plate.position.x, plate.size.x) and not puzzle_gate_open:
			var pulse := 0.46 + sin(scene_ambience_clock * 3.0) * 0.12
			draw_rect(Rect2(plate.position.x - 3.0, plate.position.y - 4.0, plate.size.x + 6.0, 4.0), Color(1.0, 0.71, 0.30, pulse))

# CA-ENV-003 — layers are purely visual. No geometry or input changes.
# Tile repetitions are anchored in world coordinates and culled with a margin
# for nano zoom, camera shake and the original camera's vertical movement.
func _draw_ca_env_003_repeat(texture: Texture2D, factor: float, y: float, art_scale: float, origin_x: float, tint: Color) -> void:
	var size: Vector2 = texture.get_size() * art_scale
	var view_x: float = camera_x * factor
	var first: int = floori((view_x - origin_x - SCREEN_WIDTH) / size.x)
	var last: int = ceili((view_x - origin_x + SCREEN_WIDTH * 2.0) / size.x)
	for panel in range(first, last + 1):
		var x: float = origin_x + float(panel) * size.x
		draw_texture_rect(texture, Rect2(Vector2(x, y), size), false, tint)

func _draw_world01_background(shake_offset: Vector2) -> void:
	if not premium_rebuild.ready:
		if ca_env_003_ready:
			_draw_ca_env_003_background(shake_offset)
		else:
			_world_draw_transform(Vector2(-camera_x * 0.15, 0.0) + shake_offset * 0.4, 0.0, Vector2.ONE, 0.15)
			_draw_far_buildings()
			_world_draw_transform(Vector2(-camera_x * 0.52, 0.0) + shake_offset * 0.7, 0.0, Vector2.ONE, 0.52)
			_draw_near_buildings()
		return
	_nano_background_transform(Vector2(-camera_x * 0.08, 0.0) + shake_offset * 0.15, 0.08, 0.08)
	draw_rect(Rect2(-2000.0,-360.0,stage_data.WORLD_WIDTH+4000.0,720.0), Color("#688ab8"))
	premium_rebuild.band(self,"sky",camera_x*0.08,SCREEN_WIDTH,-90.0,390.0,Color(0.94,0.95,1.0))
	_nano_background_transform(Vector2(-camera_x * 0.22, 0.0) + shake_offset * 0.30, 0.22, 0.22)
	premium_rebuild.band(self,"skyline",camera_x*0.22,SCREEN_WIDTH,86.0,170.0,Color(0.84,0.83,0.96))
	_nano_background_transform(Vector2(-camera_x * 0.40, 0.0) + shake_offset * 0.5, 0.40, 0.40)
	premium_rebuild.band(self,"trees",camera_x*0.40,SCREEN_WIDTH,150.0,132.0,Color(0.85,0.88,0.86))
	_nano_background_transform(Vector2(-camera_x * 0.57, 0.0) + shake_offset * 0.7, 0.57, 0.57)
	premium_rebuild.band(self,"houses",camera_x*0.57,SCREEN_WIDTH,203.0,97.0,Color(0.85,0.79,0.87))

func _draw_ca_env_003_background(shake_offset: Vector2) -> void:
	# Fundo aprovado: panorama composto, espelhado em segmentos adjacentes
	# para manter continuidade horizontal sem deslocamento abrupto.
	_world_draw_transform(Vector2(-camera_x * 0.08, 0.0) + shake_offset * 0.15, 0.0, Vector2.ONE, 0.08)
	draw_rect(Rect2(-2000.0, -360.0, stage_data.WORLD_WIDTH + 4000.0, 660.0), Color("#20294d"))
	_draw_ca_env_003_repeat(ca_env_003_sky, 0.08, -10.0, 5.0, -960.0, Color(0.80, 0.80, 0.95))
	var width: float = 1058.0
	var view: float = camera_x * 0.22
	var first: int = floori((view - SCREEN_WIDTH) / width)
	var last: int = ceili((view + SCREEN_WIDTH * 2.0) / width)
	for panel in range(first, last + 1):
		var x: float = float(panel) * width
		var flip: bool = posmod(panel, 2) == 1
		if flip:
			x += width
		_world_draw_transform(Vector2(x - view, 0.0) + shake_offset * 0.30, 0.0, Vector2(-1.0 if flip else 1.0, 1.0), 0.22)
		if ca_env_003_panorama != null:
			draw_texture_rect(ca_env_003_panorama, Rect2(0.0, -28.0, width, 328.0), false, Color.WHITE)
	# Fachadas distantes independentes: o recorte raster fica em profundidade
	# intermediaria, sem desenhar piso ou obstaculo novo.
	_world_draw_transform(Vector2(-camera_x * 0.52, 0.0) + shake_offset * 0.6, 0.0, Vector2.ONE, 0.52)
	var near_x: float = camera_x * 0.52
	var start: int = floori((near_x - SCREEN_WIDTH) / 310.0)
	var stop: int = ceili((near_x + SCREEN_WIDTH * 2.0) / 310.0)
	for i in range(start, stop + 1):
		var key: String = "facade_arch" if posmod(i, 3) == 0 else ("wall" if posmod(i, 3) == 1 else "facade_door")
		var src: Rect2 = PremiumTiles.region(key)
		var height: float = 125.0 + float(posmod(i, 3)) * 15.0
		var w: float = height * src.size.x / src.size.y
		PremiumTiles.draw_piece(self, key, Rect2(float(i) * 310.0, 300.0 - height, w, height), Color(0.55, 0.49, 0.72, 0.65))

func _draw_ca_env_003_rig() -> void:
	PremiumTiles.draw_rig(self, camera_x, SCREEN_WIDTH)

func _draw_ca_env_003_foreground(shake_offset: Vector2) -> void:
	# Curtains only frame the two ends, never the middle of the playable path.
	# Extra 12% movement is relative to each local edge, not the entire world.
	var size: Vector2 = ca_env_003_curtain.get_size() * 2.0
	var last_camera: float = maxf(0.0, stage_data.WORLD_WIDTH - SCREEN_WIDTH)
	var left_x: float = -120.0 - camera_x * 0.12
	var right_x: float = stage_data.WORLD_WIDTH - 48.0 + maxf(0.0, last_camera - camera_x) * 0.12
	if left_x + size.x >= camera_x - SCREEN_WIDTH:
		_world_draw_transform(Vector2(left_x - camera_x, 0.0) + shake_offset, 0.0, Vector2.ONE)
		draw_texture_rect(ca_env_003_curtain, Rect2(Vector2.ZERO, size), false)
	if right_x <= camera_x + SCREEN_WIDTH * 2.0:
		_world_draw_transform(Vector2(right_x + size.x - camera_x, 0.0) + shake_offset, 0.0, Vector2(-1.0, 1.0))
		draw_texture_rect(ca_env_003_curtain, Rect2(Vector2.ZERO, size), false)

func _draw_far_buildings() -> void:
	if city_bg_art != null:
		# Fundo distante e largo o suficiente para o deslocamento de camera
		# (max. 1760 * fator 0.15 = 264, largura 1024).
		for panel in range(-1, 3):
			draw_texture(city_bg_art, Vector2(float(panel * city_bg_art.get_width()), 0.0))
		return
	if sky_panorama != null:
		for panel in range(-1, 3):
			draw_texture(sky_panorama, Vector2(float(panel * sky_panorama.get_width()), 0.0))
		return
	# Fundo original de seguranca, quando o SVG nao for importado.
	draw_rect(Rect2(-120.0, 41.0, 3100.0, 253.0), Color("#777387"))
	for i in range(14):
		var x := float(i) * 230.0 - 105.0
		draw_rect(Rect2(x, 43.0, 224.0, 251.0), Color("#7b7a8c"))
		draw_rect(Rect2(x + 217.0, 43.0, 7.0, 251.0), Color("#56576b"))
		draw_line(Vector2(x, 43.0), Vector2(x + 217.0, 43.0), Color("#b7a5a0"), 3.0)
		draw_circle(Vector2(x + 8.0, 48.0), 2.0, Color("#4c414c"))
		draw_circle(Vector2(x + 210.0, 48.0), 2.0, Color("#4c414c"))
		var peaks := PackedVector2Array([
			Vector2(x - 5.0, 266.0),
			Vector2(x + 22.0, 201.0),
			Vector2(x + 47.0, 221.0),
			Vector2(x + 99.0, 141.0 + float(i % 3) * 13.0),
			Vector2(x + 141.0, 211.0),
			Vector2(x + 183.0, 180.0),
			Vector2(x + 224.0, 261.0)
		])
		draw_colored_polygon(peaks, Color("#4b536c"))
		draw_line(Vector2(x + 27.0, 206.0), Vector2(x + 99.0, 143.0 + float(i % 3) * 13.0), Color("#8d8c96"), 2.0)
		draw_rect(Rect2(x, 265.0, 224.0, 30.0), Color("#4a475a"))
		for j in range(5):
			var tree_x := x + float(j) * 47.0 + 10.0
			draw_colored_polygon(PackedVector2Array([
				Vector2(tree_x - 15.0, 267.0),
				Vector2(tree_x, 213.0 + float(j % 2) * 15.0),
				Vector2(tree_x + 15.0, 267.0)
			]), Color("#343e56"))
		# Cada emenda e um lembrete de que a paisagem e falsa.
		draw_line(Vector2(x + 217.0, 53.0), Vector2(x + 217.0, 288.0), Color("#c1ad9d"), 1.0)
	# Lua falsa pendurada por um fio de teatro.
	draw_line(Vector2(505.0, 0.0), Vector2(505.0, 81.0), Color("#24232c"), 2.0)
	draw_circle(Vector2(505.0, 96.0), 17.0, Color("#e2d0ab"))
	draw_circle(Vector2(500.0, 91.0), 3.0, Color("#b9a991"))
	draw_circle(Vector2(510.0, 103.0), 2.0, Color("#b9a991"))

func _draw_near_buildings() -> void:
	if city_mid_art != null:
		# Fachadas em 3 paineis para cobrir os 2400px de fase, sem alterar
		# plataformas nem criar paredes falsas no caminho do Chapolin.
		for panel in range(-1, int(ceil(stage_data.WORLD_WIDTH / 1024.0)) + 1):
			draw_texture(city_mid_art, Vector2(float(panel) * 1024.0, 0.0))
		return
	if city_facades != null:
		# Tres paineis em parallax; so cenografia, sem colisao nova.
		for i in range(-1, int(ceil(stage_data.WORLD_WIDTH / 1024.0)) + 1):
			draw_texture(city_facades, Vector2(float(i) * 1024.0, 0.0))
		return
	# Fachadas originais permanecem como fallback caso falte a textura.
	for i in range(16):
		var x := float(i) * 208.0 - 36.0
		var top := 112.0 + float(i % 3) * 10.0
		var wall_color := Color("#b8896d") if i % 2 == 0 else Color("#a18b79")
		draw_rect(Rect2(x + 6.0, top + 6.0, 196.0, 176.0 - top), Color("#292b3c"))
		draw_rect(Rect2(x, top, 194.0, 292.0 - top), wall_color)
		draw_rect(Rect2(x - 4.0, top - 8.0, 201.0, 10.0), Color("#664b51"))
		draw_rect(Rect2(x + 3.0, top - 6.0, 192.0, 3.0), Color("#d8b89b"))
		draw_rect(Rect2(x + 9.0, top + 3.0, 3.0, 174.0 - top), Color("#e1b393"))
		# Tijolos 'pintados': marcas planas, sem juntas reais.
		for j in range(4):
			var brick_x := x + 19.0 + float(j) * 38.0
			draw_line(Vector2(brick_x, top + 24.0 + float(j % 2) * 12.0), Vector2(brick_x + 19.0, top + 24.0 + float(j % 2) * 12.0), Color("#945e5d"), 2.0)
			draw_line(Vector2(brick_x + 9.0, top + 24.0 + float(j % 2) * 12.0), Vector2(brick_x + 9.0, top + 32.0 + float(j % 2) * 12.0), Color("#945e5d"), 1.0)

		# Janela opaca pintada sobre o painel.
		var win_x := x + 31.0
		var win_y := top + 51.0
		draw_rect(Rect2(win_x - 5.0, win_y - 6.0, 63.0, 62.0), Color("#615062"))
		draw_rect(Rect2(win_x, win_y, 52.0, 50.0), Color("#333b57"))
		draw_rect(Rect2(win_x + 2.0, win_y + 2.0, 20.0, 23.0), Color("#c08b67"))
		draw_rect(Rect2(win_x + 26.0, win_y + 2.0, 24.0, 23.0), Color("#d4a277"))
		draw_rect(Rect2(win_x + 24.0, win_y, 4.0, 50.0), Color("#57414d"))
		draw_rect(Rect2(win_x, win_y + 25.0, 52.0, 4.0), Color("#57414d"))
		draw_rect(Rect2(win_x - 8.0, win_y + 49.0, 68.0, 6.0), Color("#d9b49a"))

		# Porta sem profundidade; moldura com madeira aparente na lateral.
		var door_x := x + 125.0
		draw_rect(Rect2(door_x - 5.0, 205.0, 58.0, 87.0), Color("#493b45"))
		draw_rect(Rect2(door_x, 211.0, 48.0, 81.0), Color("#65464a"))
		draw_rect(Rect2(door_x + 7.0, 220.0, 34.0, 64.0), Color("#88604f"))
		draw_circle(Vector2(door_x + 36.0, 259.0), 2.0, Color("#f0d8a7"))
		draw_rect(Rect2(x + 4.0, 288.0, 186.0, 5.0), Color("#715057"))

		# Por tras do painel: escoras e parafusos da cenografia.
		draw_line(Vector2(x + 192.0, top + 18.0), Vector2(x + 220.0, 298.0), Color("#50362f"), 5.0)
		draw_line(Vector2(x + 192.0, top + 18.0), Vector2(x + 192.0, 298.0), Color("#6a4a38"), 3.0)
		for bolt_y in [top + 10.0, 183.0, 280.0]:
			draw_circle(Vector2(x + 189.0, bolt_y), 2.0, Color("#ddc69c"))
		# Barra superior presa por dois cabos.
		draw_line(Vector2(x + 26.0, 20.0), Vector2(x + 26.0, top - 8.0), Color("#48404a"), 1.5)
		draw_line(Vector2(x + 163.0, 20.0), Vector2(x + 163.0, top - 8.0), Color("#48404a"), 1.5)

func _draw_stage_lighting() -> void:
	# Refletores e trelicas de um estudio de 1975; luz quente contra a noite azul.
	for i in range(4):
		var lamp_x: float = 65.0 + float(i) * 169.0
		var beam_alpha: float = 0.052 + 0.009 * sin(scene_ambience_clock * 1.6 + float(i))
		draw_colored_polygon(PackedVector2Array([
			Vector2(lamp_x - 3.0, 41.0),
			Vector2(lamp_x + 5.0, 41.0),
			Vector2(lamp_x + 108.0, 300.0),
			Vector2(lamp_x - 112.0, 300.0)
		]), Color(1.0, 0.74, 0.45, beam_alpha))
	draw_rect(Rect2(0.0, 0.0, 640.0, 19.0), Color("#191a2b"))
	draw_rect(Rect2(0.0, 19.0, 640.0, 4.0), Color("#4a3856"))
	# Trelicas cruzadas e ganchos ao longo do teto.
	for i in range(11):
		var rig_x: float = float(i) * 65.0
		draw_line(Vector2(rig_x, 0.0), Vector2(rig_x + 32.0, 20.0), Color("#68506a"), 2.0)
		draw_line(Vector2(rig_x + 32.0, 0.0), Vector2(rig_x, 20.0), Color("#68506a"), 2.0)
	for x in [59.0, 230.0, 400.0, 564.0]:
		draw_line(Vector2(x, 22.0), Vector2(x, 38.0), Color("#3d3446"), 3.0)
		draw_rect(Rect2(x - 15.0, 38.0, 30.0, 17.0), Color("#262637"))
		draw_rect(Rect2(x - 11.0, 42.0, 22.0, 9.0), Color("#4b4353"))
		draw_rect(Rect2(x - 8.0, 51.0, 16.0, 3.0), Color("#efc189"))
		draw_circle(Vector2(x, 53.0), 15.0, Color(1.0, 0.78, 0.45, 0.12))

func _draw_ca_env_strip(surface: Rect2, texture: Texture2D, tile_width: float) -> bool:
	if texture == null:
		return false
	var offset: float = 0.0
	var source_size: Vector2 = texture.get_size()
	while offset < surface.size.x:
		var step: float = minf(tile_width, surface.size.x - offset)
		var dest := Rect2(surface.position.x + offset, surface.position.y, step, surface.size.y)
		var src := Rect2(0.0, 0.0, source_size.x * step / tile_width, source_size.y)
		draw_texture_rect_region(texture, dest, src)
		offset += step
	return true

func _draw_art_floor(surface: Rect2) -> void:
	if _draw_ca_env_strip(surface, ca_env_floor, 84.0):
		return
	# Faixa da madeira produzida na arte: acompanha o topo colidivel.
	# O original inteiro NAO e colado sobre a fase (evita pisos falsos).
	if city_set_art == null:
		return
	var offset: float = 0.0
	while offset < surface.size.x:
		var step: float = minf(125.0, surface.size.x - offset)
		var dest := Rect2(surface.position.x + offset, surface.position.y - 6.0, step, 68.0)
		var src := Rect2(423.0, 287.0, step, 68.0)
		draw_texture_rect_region(city_set_art, dest, src)
		offset += step

func _draw_art_platform_top(surface: Rect2) -> void:
	if _draw_ca_env_strip(surface, ca_env_platform, 100.0):
		return
	if city_set_art == null:
		return
	var offset: float = 0.0
	while offset < surface.size.x:
		var step: float = minf(112.0, surface.size.x - offset)
		var dest := Rect2(surface.position.x + offset, surface.position.y - 6.0, step, 20.0)
		var src := Rect2(517.0, 129.0, step, 22.0)
		draw_texture_rect_region(city_set_art, dest, src)
		offset += step

func _draw_stone(surface: Rect2, is_floor: bool) -> void:
	if stage_data.number in [3,4,5,6,7,8,9]:
		_theatre_art().surface(self,surface,is_floor,Vector2(camera_x,camera_y))
		return
	if not _studio_visible(surface.position.x, surface.size.x):
		return
	if stage_data.number==2:
		if art_reference_mode and art_reference.ready:
			art_reference.draw_surface(self,surface,is_floor,camera_x)
			return
		if not is_floor and F02Routes.draw_surface(self,surface):
			return
		if not art_reference_mode and f02_master.ready:
			f02_master.surface(self,surface,is_floor,camera_x,camera_y)
			return
		if is_floor and f02_art.draw_floor(self,surface,camera_x):
			return
		if not is_floor:
			var suspended := true
			var support_y: float = 300.0 if surface.position.y<=300.0 else 600.0
			for floor_surface in ground_segments:
				if surface.position.x>=floor_surface.position.x and surface.end.x<=floor_surface.end.x and floor_surface.position.y>=surface.end.y:
					suspended=surface.position.y<150.0
					support_y=floor_surface.position.y
					break
			if f02_art.draw_platform(self,surface,false,suspended,support_y):
				return
	if _f02_bundled_active():
		# Preserve the existing detailed playing-plane texture, but never draw old floating supports twice.
		if premium_rebuild.ready:
			premium_rebuild.draw_surface(self,surface,is_floor,camera_x,SCREEN_WIDTH)
		else:
			PremiumTiles.draw_surface(self,surface,is_floor,camera_x,SCREEN_WIDTH)
		return
	if premium_rebuild.ready:
		if not is_floor:
			premium_rebuild.draw_attached_platform(self, surface, stage_data.platform_kind(surface), camera_x, SCREEN_WIDTH)
		else:
			premium_rebuild.draw_surface(self, surface, true, camera_x, SCREEN_WIDTH)
	else:
		if not is_floor:
			PremiumTiles.draw_support(self, surface)
		PremiumTiles.draw_surface(self, surface, is_floor, camera_x, SCREEN_WIDTH)

func _draw_bonus_route_markers() -> void:
	for route in bonus_routes:
		var surface: Rect2 = raised_platforms[int(route["platform"])]
		if not _studio_visible(surface.position.x, surface.size.x):
			continue
		var p := Vector2(surface.get_center().x - 35.0, surface.position.y - 37.0)
		draw_rect(Rect2(p, Vector2(70, 13)), Color("#543d34"))
		draw_rect(Rect2(p + Vector2(1,1), Vector2(68,11)), Color("#a57449"))
		_draw_retro_text(p + Vector2(4,10), "FILME" if stage_data.number==2 and String(route.get("label",""))=="FILME" else "BONUS", 9, Color("#ffe3a0"))

func _draw_impulse_pad(index: int) -> void:
	var pad: Dictionary = impulse_pads[index]
	var surface: Rect2 = pad["rect"]
	if not _studio_visible(surface.position.x, surface.size.x):
		return
	var pulse: float = sin(clampf(impulse_visual_time / 0.24, 0.0, 1.0) * PI) if index == impulse_visual_index else 0.0
	if stage_data.number in [3,4,5,6,7,8,9]:
		_theatre_art().spring(self,surface,pulse)
		return
	if stage_data.number==2 and not art_reference_mode and f02_master.ready:
		f02_master.impulse(self,surface,String(pad["kind"]))
	elif stage_data.number==2 and f02_art.cinematic_ready:
		var h: float = maxf(18.0,300.0-surface.position.y)
		f02_art.piece(self,"cin_spring" if String(pad["kind"])=="seesaw" else "cin_awning",Rect2(surface.position,Vector2(surface.size.x,h)))
	elif premium_rebuild.ready:
		premium_rebuild.draw_impulse(self, surface, String(pad["kind"]), pulse, impulse_contact_side)
	else:
		draw_rect(Rect2(surface.get_center().x - 4.0, surface.end.y, 8.0, stage_data.FLOOR_Y - surface.end.y), Color("#79503d"))
		draw_rect(surface, Color("#c85243"))
		draw_line(surface.position, Vector2(surface.end.x, surface.position.y), Color("#ffe0a2"), 2.0)
	var c := Vector2(surface.get_center().x, surface.position.y - 12.0)
	draw_line(c + Vector2(-5,3), c + Vector2(0,-3), Color("#ffdf91"), 2.0)
	draw_line(c + Vector2(0,-3), c + Vector2(5,3), Color("#ffdf91"), 2.0)

func _draw_pressure_plate(plate: Rect2) -> void:
	if stage_data.number==9:
		f09_art.pressure(self,plate,_is_plate_pressed() or puzzle_gate_open,Vector2(camera_x,camera_y))
		return
	var pressed := _is_plate_pressed()
	if stage_data.number in [4,5,6]:
		_theatre_art().piece(self,"placa_baixa" if pressed or puzzle_gate_open else "placa_alta",Rect2(plate.position-Vector2(0,10),plate.size+Vector2(0,10)))
		return
	if stage_data.number==2 and f02_art.cinematic_ready and f02_art.piece(self,"cin_plate_down" if pressed else "cin_plate_up",Rect2(plate.position-Vector2(0,6),plate.size+Vector2(0,6))):
		return
	var plate_color := Color("#79bc83") if pressed else Color("#d8a75a")
	draw_rect(Rect2(plate.position.x - 3.0, plate.position.y + 1.0, plate.size.x + 6.0, 5.0), Color("#4b3940"))
	draw_rect(plate, plate_color)
	draw_line(Vector2(plate.position.x, plate.position.y), Vector2(plate.end.x, plate.position.y), Color("#f9e5b7"), 2.0)
	draw_circle(Vector2(plate.position.x + 5.0, plate.position.y), 2.0, plate_color)
	draw_circle(Vector2(plate.end.x - 5.0, plate.position.y), 2.0, plate_color)

func _draw_puzzle_gate(gate: Rect2) -> void:
	if stage_data.number==9:
		f09_art.gate(self,gate,puzzle_gate_open,Vector2(camera_x,camera_y),"ABERTA" if puzzle_gate_open else "PLACA ←")
		return
	if stage_data.number in [4,5,6]:
		_theatre_art().piece(self,"portao_aberto" if puzzle_gate_open else "portao_fechado",gate)
		return
	# Grade de bastidor: o arco fica visivel quando o mecanismo e liberado.
	draw_rect(Rect2(gate.position.x - 4.0, gate.position.y - 5.0, gate.size.x + 8.0, 8.0), Color("#4c3433"))
	draw_rect(Rect2(gate.position.x - 4.0, gate.position.y - 5.0, 5.0, gate.size.y + 5.0), Color("#856650"))
	draw_rect(Rect2(gate.end.x - 1.0, gate.position.y - 5.0, 5.0, gate.size.y + 5.0), Color("#856650"))
	if not puzzle_gate_open:
		draw_rect(Rect2(gate.position.x, gate.position.y, gate.size.x, gate.size.y), Color("#513a39"))
		for i in range(3):
			var bar_x := gate.position.x + 3.0 + float(i) * 6.0
			draw_line(Vector2(bar_x, gate.position.y + 2.0), Vector2(bar_x, gate.end.y), Color("#baa27e"), 3.0)
		draw_line(Vector2(gate.position.x, gate.position.y + 40.0), Vector2(gate.end.x, gate.position.y + 40.0), Color("#76564c"), 5.0)
	var light := Color("#7fca8b") if puzzle_gate_open else Color("#e2a26d")
	draw_circle(Vector2(gate.position.x + gate.size.x / 2.0, gate.position.y - 10.0), 5.0, light)

func _draw_nano_tunnel(tunnel: Rect2) -> void:
	if stage_data.number==9:
		f09_art.tiled(self,"iron",tunnel,Vector2(camera_x,camera_y),Color("#a9aab5"))
		f09_art.plaque_sign(self,Rect2(tunnel.position+Vector2(1,-19),Vector2(102,20)),Vector2(camera_x,camera_y),"NANICOLINA")
		return
	if not _studio_visible(tunnel.position.x,tunnel.size.x):
		return
	# Pequena passagem por baixo do painel, deixando apenas 36px de altura.
	draw_rect(tunnel, Color("#49363a"))
	draw_rect(Rect2(tunnel.position.x + 3.0, tunnel.position.y + 2.0, tunnel.size.x - 6.0, tunnel.size.y - 5.0), Color("#bd926d"))
	draw_line(Vector2(tunnel.position.x, tunnel.end.y - 2.0), Vector2(tunnel.end.x, tunnel.end.y - 2.0), Color("#f0c79d"), 3.0)
	draw_line(tunnel.position + Vector2(5.0, 2.0), tunnel.end - Vector2(5.0, 2.0), Color("#795356"), 2.0)
	FinalEnvironment.draw_metal_rim(self, tunnel)
	# Passagem sem etiqueta; colisao e dimensoes originais mantidas.

func _draw_nano_pickup(pos: Vector2) -> void:
	if not _studio_visible(pos.x-30.0,60.0):
		return
	if premium_rebuild.ready:
		premium_rebuild.piece(self,"glow",Rect2(pos-Vector2(23,23),Vector2(46,46)),Color(0.64,1.0,0.73,0.48+0.12*sin(scene_ambience_clock*3.0)))
	draw_circle(pos + Vector2(1.0, 2.0), 13.0, Color("#443841"))
	draw_circle(pos, 11.0, Color("#c6d99c"))
	draw_circle(pos, 8.0, Color("#547d5c"))
	draw_rect(Rect2(pos.x - 4.0, pos.y - 8.0, 8.0, 16.0), Color("#eee8b0"))
	draw_rect(Rect2(pos.x - 3.0, pos.y - 6.0, 6.0, 9.0), Color("#8ac3a0"))
	draw_line(pos + Vector2(-3.0, -2.0), pos + Vector2(3.0, -2.0), Color("#d7f2cc"), 2.0)

func _draw_fragile_wall(wall: Rect2) -> void:
	if not _studio_visible(wall.position.x,wall.size.x):
		return
	if stage_data.number==2 and not art_reference_mode and f02_master.ready:
		f02_master.secret(self,wall)
		return
	if stage_data.number==2 and f02_art.cinematic_ready and f02_art.piece(self,"cin_brick_break",wall):
		return
	PremiumTiles.draw_piece(self, "fragile", wall)

func _draw_paper_debris(wall: Rect2, time_left: float) -> void:
	if not _studio_visible(wall.position.x-70.0,wall.size.x+140.0):
		return
	var progress: float = clampf(1.0 - time_left / BREAK_EFFECT_SECONDS, 0.0, 1.0)
	var center: Vector2 = wall.get_center()
	var effect_size: float = 30.0 + progress * 28.0
	if premium_rebuild.ready:
		premium_rebuild.piece(self,"glow",Rect2(center-Vector2(effect_size,effect_size)*0.5,Vector2(effect_size,effect_size)),Color(1.0,0.83,0.60,(1.0-progress)*0.38))
	PremiumTiles.draw_piece(self, "dust", Rect2(center - Vector2(effect_size * 0.5, effect_size * 0.25), Vector2(effect_size, effect_size * 0.5)), Color(1.0, 0.94, 0.86, (1.0 - progress) * 0.45))
	for i in range(12):
		var angle: float = float(i) * TAU / 12.0
		var direction := Vector2(cos(angle), sin(angle))
		var piece: Vector2 = center + direction * (5.0 + (23.0 + float(i % 3) * 7.0) * progress) + Vector2(0.0, 18.0 * progress * progress)
		var size: float = 2.0 + float(i % 4)
		var color := Color(0.81, 0.67, 0.49, 1.0 - progress)
		if i % 3 == 0:
			color = Color(0.94, 0.79, 0.58, 1.0 - progress)
		draw_colored_polygon(PackedVector2Array([piece + Vector2(-size, 0.0), piece + Vector2(0.0, -size * 0.5), piece + Vector2(size, size * 0.5), piece + Vector2(0.0, size)]), color)
	for i in range(5):
		var dust := center + Vector2(float(i - 2) * (5.0 + progress * 11.0), progress * 10.0)
		draw_circle(dust, 3.0 + progress * 4.0, Color(0.86, 0.72, 0.57, 0.12 * (1.0 - progress)))

func _draw_secret_medal(pos: Vector2) -> void:
	if stage_data.number==2:
		F02Items.draw_spin(self,pos,scene_ambience_clock,true,28.0)
		return
	draw_circle(pos, 11.0, Color("#f6daa0"))
	draw_circle(pos, 8.0, Color("#9b687e"))
	draw_circle(pos, 5.0, Color("#f3de9e"))
	draw_string(ThemeDB.fallback_font, pos + Vector2(-4.0, 4.0), "S", HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color("#503746"))

# Icone pixelado provisório do item; atlas oficial de consumo e independente.
func _draw_sandwich_pickup(pos: Vector2, rare: bool) -> void:
	if stage_data.number==2 and f02_art.cinematic_ready:
		var c: Vector2 = pos+Vector2(0,sin(scene_ambience_clock*4.0)*2.0)
		if f02_art.piece(self,"cin_sandwich_rare" if rare else "cin_sandwich",Rect2(c-Vector2(15,12),Vector2(30,24))):
			return
	var x := roundf(pos.x)
	var y := roundf(pos.y + sin(scene_ambience_clock * 4.0) * 2.0)
	if rare:
		draw_circle(Vector2(x, y), 16.0, Color(1.0, 0.78, 0.24, 0.24))
	draw_rect(Rect2(x - 12, y - 8, 24, 17), Color("#57321e"))
	draw_rect(Rect2(x - 10, y - 9, 20, 7), Color("#e7ad64"))
	draw_rect(Rect2(x - 8, y - 10, 16, 3), Color("#ffe0a1"))
	draw_rect(Rect2(x - 11, y - 2, 22, 3), Color("#5d9e3f"))
	draw_rect(Rect2(x - 10, y + 1, 20, 2), Color("#d94b35"))
	draw_rect(Rect2(x - 9, y + 3, 18, 2), Color("#f5cc48"))
	draw_rect(Rect2(x - 10, y + 5, 20, 4), Color("#ce8d49"))
	if rare:
		draw_rect(Rect2(x + 10, y - 13, 2, 8), Color("#ffe48b"))
		draw_rect(Rect2(x + 7, y - 10, 8, 2), Color("#ffe48b"))

func _draw_combat_pickup(pickup: Vector3) -> void:
	if not _studio_visible(pickup.x-30.0,60.0):
		return
	var pos := Vector2(pickup.x, pickup.y)
	var kind: int = int(pickup.z)
	if kind == 4 or kind == 5:
		_draw_sandwich_pickup(pos, kind == 5)
		return
	if stage_data.number==2 and kind>=6:
		if kind==7:
			_draw_nano_pickup(pos)
		else:
			F02Items.draw_spin(self,pos,scene_ambience_clock,kind==6)
			if kind==8:
				draw_string(ThemeDB.fallback_font,pos+Vector2(-8,-15),"x10",HORIZONTAL_ALIGNMENT_LEFT,-1,10,Color("#ffe7a5"))
		return
	draw_circle(pos + Vector2(1.0, 2.0), 14.0, Color("#3a343a"))
	draw_circle(pos, 12.0, Color("#deb983"))
	draw_circle(pos, 9.0, Color("#4b3e46"))
	if kind == 1:
		# Marreta classica: cabo amarelo, cabeca vermelha sanfonada.
		draw_line(pos + Vector2(-3.0, 7.0), pos + Vector2(3.0, -4.0), Color("#f4ce44"), 3.0)
		draw_rect(Rect2(pos.x - 8.0, pos.y - 11.0, 21.0, 9.0), Color("#c82d2b"))
		for ridge in range(5):
			draw_rect(Rect2(pos.x - 7.0 + ridge * 4.0, pos.y - 12.0, 2.0, 11.0), Color("#ef4d3a"))
	elif kind == 2:
		# Cone de sopro da corneta.
		draw_line(pos + Vector2(-8.0, 4.0), pos + Vector2(2.0, 4.0), Color("#e5bc72"), 4.0)
		draw_colored_polygon(PackedVector2Array([
			pos + Vector2(1.0, 2.0), pos + Vector2(9.0, -4.0), pos + Vector2(9.0, 10.0)
		]), Color("#efce82"))
	else:
		draw_string(ThemeDB.fallback_font, pos + Vector2(-8.0, 5.0), "+3", HORIZONTAL_ALIGNMENT_LEFT, -1, 13, Color("#f4d585"))

func _draw_hammer_swing() -> void:
	var elapsed: float = 1.0 - hammer_swing_time / HAMMER_SWING_DURATION
	var start: Vector2 = hero_pos + Vector2(float(facing) * 12.0, -57.0)
	var reach: Vector2 = start + Vector2(float(facing) * (23.0 + elapsed * 37.0), -12.0 + elapsed * 16.0)
	draw_line(start, reach, Color("#e1b37c"), 5.0)
	draw_rect(Rect2(reach.x - 11.0, reach.y - 8.0, 22.0, 14.0), Color("#a6adb6"))
	draw_rect(Rect2(reach.x - 8.0, reach.y - 6.0, 16.0, 10.0), Color("#d0d7d9"))

func _draw_horn_wave() -> void:
	var progress: float = 1.0 - horn_effect_time / HORN_EFFECT_DURATION
	var angle := 0.0 if horn_blast_facing > 0 else PI
	for i in range(3):
		var radius := 8.0 + (HORN_RANGE - AnimCatalog.HORN_BELL_OFFSET.x) * progress - float(i) * 13.0
		if radius <= 2.0:
			continue
		var alpha := clampf((1.0 - progress) * (0.88 - float(i) * 0.13), 0.0, 1.0)
		draw_arc(horn_blast_origin, radius, angle - PI * 0.43, angle + PI * 0.43, 32, Color(0.48, 0.78, 1.0, alpha * 0.45), 5.0, true)
		draw_arc(horn_blast_origin, radius, angle - PI * 0.43, angle + PI * 0.43, 32, Color(0.83, 0.94, 1.0, alpha), 2.0, true)

func draw_ellipse_shadow(center: Vector2, radius_x: float, radius_y: float, color: Color) -> void:
	var points := PackedVector2Array()
	for k in range(24):
		var angle := TAU * float(k) / 24.0
		points.append(center + Vector2(cos(angle) * radius_x, sin(angle) * radius_y))
	draw_colored_polygon(points, color)

func _enemy_texture(kind: String, state: String) -> Texture2D:
	var key := "%s:%s" % [kind, state]
	if enemy_animation_textures.has(key):
		return enemy_animation_textures[key] as Texture2D
	return null

func _draw_enemy_state_sprite(pos: Vector2, direction: float, kind: String, state: String, enemy_index: int, hit_flash: float = 0.0) -> bool:
	if kind == "tripa_seca" and state in ["idle", "walk", "run", "draw", "aim", "attack", "holster"]:
		return _draw_tripa_frame(pos, direction, state, enemy_index, hit_flash)
	var tex: Texture2D = _enemy_texture(kind, state)
	if tex == null:
		return false
	var spec: Dictionary = AnimCatalog.enemy_spec(kind, state)
	var state_frames: int = maxi(1, int(spec.get("frames", 1)))
	var atlas_frames: int = maxi(state_frames, int(spec.get("atlas_frames", state_frames)))
	var state_time: float = enemy_state_time[enemy_index] if enemy_index >= 0 and enemy_index < enemy_state_time.size() else 0.0
	var frame: int = AnimCatalog.frame_at(spec, state_time)
	var frame_size := Vector2(float(tex.get_width()) / float(atlas_frames), float(tex.get_height()))
	var region := Rect2(float(frame) * frame_size.x, 0.0, frame_size.x, frame_size.y)
	var actor_id: String = String(CombatProfiles.enemy(kind).get("actor_id", ""))
	var drawn_height: float = CharacterScale.calibrated_pixels_for_actor(actor_id, STAND_HEIGHT) if not actor_id.is_empty() else _enemy_collision_height(enemy_index)
	var drawn_width: float = frame_size.x * drawn_height / maxf(1.0, frame_size.y)
	var dest := Rect2(pos.x - drawn_width * 0.5, pos.y - drawn_height, drawn_width, drawn_height)
	# Regiao de origem sempre positiva. Para outros atlas, inverter o
	# destino em vez de enviar uma largura de origem negativa ao renderer.
	if direction < 0.0:
		dest.position.x += dest.size.x
		dest.size.x = -dest.size.x
	var modulate := Color(1.0, 0.58, 0.58, 1.0) if hit_flash > 0.0 else Color.WHITE
	draw_texture_rect_region(tex, dest, region, modulate, false)
	return true

func _draw_tripa_frame(pos: Vector2, direction: float, state: String, enemy_index: int, hit_flash: float, sequence_time: float=-1.0) -> bool:
	var atlas_state: String = "attack" if state == "aim" else ("draw" if state == "holster" else state)
	if not tripa_frame_textures.has(atlas_state):
		return false
	var frames: Dictionary = tripa_frame_textures[atlas_state]
	var side: String = "left" if direction < 0.0 else "right"
	var poses: Array = frames[side]
	var spec: Dictionary = AnimCatalog.enemy_spec("tripa_seca", atlas_state)
	var elapsed: float = sequence_time if sequence_time>=0.0 else (enemy_state_time[enemy_index] if enemy_index >= 0 and enemy_index < enemy_state_time.size() else 0.0)
	var frame: int = clampi(AnimCatalog.frame_at(spec, elapsed), 0, poses.size() - 1)
	var volley: Dictionary = tripa_volleys.get(enemy_index, {})
	var bank: int = int(volley.get("bank", 0)) * 3
	if state == "aim":
		frame = bank
	elif state == "attack":
		frame = bank + (1 if elapsed < 0.09 else (2 if elapsed < 0.22 else 0))
	elif state == "holster":
		frame = poses.size() - 1 - frame
	frame = clampi(frame, 0, poses.size() - 1)
	var tex: Texture2D = poses[frame] as Texture2D
	if tex == null:
		return false
	var scale_factor: float = _tripa_scale_factor()
	var size := Vector2(TripaFrames.CELL, TripaFrames.CELL) * scale_factor
	var dest := Rect2(pos.x - size.x * 0.5, pos.y - TripaFrames.FOOT_Y * scale_factor, size.x, size.y)
	var tint := Color(1.0, 0.58, 0.58, 1.0) if hit_flash > 0.0 else Color.WHITE
	# Textura de uma unica pose com destino positivo em ambas as direcoes.
	draw_texture_rect(tex, dest, false, tint)
	if state == "attack" and elapsed < 0.09:
		var muzzle: Vector2 = TripaShots.muzzle(pos, direction, scale_factor)
		draw_circle(muzzle, 6.0, Color(1.0, 0.63, 0.13, 0.68))
		draw_circle(muzzle, 3.0, Color("#fff7bc"))
		draw_line(muzzle, muzzle + Vector2(direction * 10.0, 0.0), Color("#ffce52"), 2.0, true)
	if state == "aim":
		var low: bool = bool(volley.get("low", false))
		var notice: String = "TIRO BAIXO: PULE!" if low else "TIRO ALTO: ABAIXE!"
		var label_color: Color = Color("#ffdc86") if low else Color("#b9edff")
		var notice_pos := pos + Vector2(-52.0, -_enemy_collision_height(enemy_index) - 52.0)
		draw_rect(Rect2(notice_pos + Vector2(-3.0, -11.0), Vector2(110.0, 15.0)), Color(0.05, 0.03, 0.08, 0.86))
		_draw_retro_text(notice_pos, notice, 9, label_color)
	return true

func _draw_tripa_seca_enemy(pos: Vector2, direction: float, stunned: bool, hit_flash: float = 0.0) -> void:
	# Um quadro oficial enquanto hurt/stun/death aguardam os assets.
	var drawn_height: float = CharacterScale.calibrated_pixels_for_actor("ramon_valdes", STAND_HEIGHT)
	if not _draw_tripa_frame(pos, direction, "idle", -1, hit_flash):
		# Se apenas um dos atlas foi importado, ainda preservar a arte oficial.
		if not _draw_tripa_frame(pos, direction, "walk", -1, hit_flash):
			if not _draw_tripa_frame(pos, direction, "run", -1, hit_flash):
				# Falha de importacao nunca deve parecer um inimigo invisivel.
				# A mensagem diagnostica diferencia asset ausente de IA.
				_draw_retro_text(pos + Vector2(-49.0, -63.0), "TRIPA: ATLAS AUSENTE", 9, Color("#ffb970"))
	if stunned:
		draw_arc(pos + Vector2(0.0, -drawn_height * 0.72), 30.0, 0.0, TAU, 28, Color("#86d7e9"), 2.0)
		draw_string(ThemeDB.fallback_font, pos + Vector2(-10.0, -drawn_height - 14.0), "ZZ", HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color("#d1f7ff"))


func _draw_paper_enemy(pos: Vector2, direction: float, stunned: bool, enemy_index: int = -1) -> void:
	if not _studio_visible(pos.x-100.0,200.0):
		return
	var kind: String = enemy_types[enemy_index] if enemy_index >= 0 and enemy_index < enemy_types.size() else "capanga"
	var profile: Dictionary = CombatProfiles.enemy(kind)
	if stage_data.number==2:
		profile=F02Polish.profile(profile,kind,enemy_index)
	var alert_range: float = float(profile.get("alert_range", ENEMY_ALERT_RANGE))
	var alerting: bool = absf(hero_pos.x - pos.x) <= alert_range and absf(hero_pos.y - pos.y) <= 54.0 and not stunned
	if stage_data.number==2:
		alerting=alerting and enemy_index>=0 and enemy_index<enemy_active.size() and enemy_active[enemy_index] and F02Polish.same_lane(hero_pos,pos) and F02Polish.lane_clear(pos,hero_pos,_f02_enemy_barriers())
		# The warning is a reliable attack telegraph, not a permanent HUD icon.
		if enemy_index>=0 and enemy_index<enemy_attack_windup.size():
			if alerting and enemy_recovery[enemy_index]>0.0:
				var c:=pos+Vector2(0,-_enemy_collision_height(enemy_index)-15.0)
				draw_rect(Rect2(c-Vector2(9,2),Vector2(18,4)),Color("#302d39"))
				var ratio: float=clampf(enemy_recovery[enemy_index]/maxf(0.01,float(profile["post_attack_recovery"])),0.0,1.0)
				draw_rect(Rect2(c-Vector2(8,1),Vector2(16*ratio,2)),Color("#91bba0"))
			alerting=alerting and enemy_attack_windup[enemy_index]>0.0
	if alerting:
		var alert_y: float = -_enemy_collision_height(enemy_index) - (21.0 if _is_demo_villain(enemy_index) else 16.0)
		var pulse := 1.0 + sin(scene_ambience_clock * 10.0) * 0.08
		draw_circle(pos + Vector2(0.0, alert_y), 9.0 * pulse, Color(0.55, 0.12, 0.12, 0.78))
		draw_string(ThemeDB.fallback_font, pos + Vector2(-3.0, alert_y + 4.0), "!", HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color("#fff2d7"))

	if _is_demo_villain(enemy_index):
		draw_ellipse_shadow(pos, 20.0, 4.5, Color(0.02, 0.02, 0.04, 0.34))
		var tripa_state: String = _enemy_state(enemy_index)
		var hit_flash: float = enemy_hit_flash[enemy_index] if enemy_index >= 0 and enemy_index < enemy_hit_flash.size() else 0.0
		var drew_state: bool = _draw_enemy_state_sprite(pos, direction, "tripa_seca", tripa_state, enemy_index, hit_flash)
		if not drew_state:
			_draw_tripa_seca_enemy(pos, direction, stunned, hit_flash)
		if enemy_index >= 0 and enemy_index < enemy_health.size():
			var hp_ratio: float = float(enemy_health[enemy_index]) / maxf(1.0, float(enemy_max_health[enemy_index]))
			var same_floor: bool = absf(hero_pos.y - pos.y) <= 62.0
			var duel_visible: bool = same_floor and (
				absf(hero_pos.x - pos.x) <= alert_range * 1.18
				or (enemy_health[enemy_index] < enemy_max_health[enemy_index] and absf(hero_pos.x - pos.x) <= 240.0)
				or enemy_attack_windup[enemy_index] > 0.0
				or enemy_stun[enemy_index] > 0.0
			)
			if duel_visible:
				var bar_pos := pos + Vector2(-31.0, -_enemy_collision_height(enemy_index) - 36.0)
				draw_rect(Rect2(bar_pos, Vector2(62.0, 7.0)), Color(0.04, 0.03, 0.06, 0.86))
				draw_rect(Rect2(bar_pos + Vector2(2.0, 2.0), Vector2(58.0 * hp_ratio, 3.0)), Color("#d75b4f"))
				draw_string(ThemeDB.fallback_font, bar_pos + Vector2(0.0, -7.0), "TRIPA SECA", HORIZONTAL_ALIGNMENT_LEFT, -1, 9, Color("#ffe0b5"))
			if enemy_attack_windup[enemy_index] > 0.0:
				var windup: float = maxf(0.01, float(profile.get("attack_windup", TRIPA_ATTACK_WINDUP)))
				var attack_ratio: float = 1.0 - enemy_attack_windup[enemy_index] / windup
				draw_arc(pos + Vector2(float(direction) * 25.0, -72.0), 16.0, -PI * 0.5, -PI * 0.5 + TAU * attack_ratio, 20, Color("#ffcf73"), 3.0)
		return
	# Figurante adulto em escala coerente, com poses de patrulha, alerta,
	# soco, atordoamento e queda. Um atlas futuro substitui este fallback.
	var state := _enemy_state(enemy_index)
	var age: float = enemy_state_time[enemy_index]
	var flash: float = enemy_hit_flash[enemy_index]
	if stage_data.number==2 and not art_reference_mode and f02_cast.ready and kind in ["capanga","capanga_leve"]:
		var visual_state: String = state
		if state=="walk" and f02_cast_running[enemy_index]:
			visual_state="run"
		f02_cast.enemy(self,enemy_index,kind,visual_state,pos,_enemy_collision_height(enemy_index),direction,age,enemy_attack_windup[enemy_index],float(profile["attack_windup"]),enemy_recovery[enemy_index],float(profile["post_attack_recovery"]),enemy_death_timer[enemy_index],float(profile["death_duration"]),f02_drop_elapsed[enemy_index],F02AAA.DROP_WARNING,F02AAA.DROP_DURATION,flash,f02_cast_stride[enemy_index],f02_cast_landing[enemy_index])
		if stunned:
			_draw_retro_text(pos+Vector2(-8,-_enemy_collision_height(enemy_index)-8),"ZZ",10,Color("#d1f7ff"))
		if enemy_attack_windup[enemy_index]>0.0:
			var progress: float = 1.0-enemy_attack_windup[enemy_index]/maxf(0.01,float(profile["attack_windup"]))
			draw_arc(pos+Vector2(direction*27.0,-_enemy_collision_height(enemy_index)*0.64),12.0,-PI*0.5,-PI*0.5+TAU*clampf(progress,0.0,1.0),16,Color("#ffca72"),2.0)
		return
	if _draw_enemy_state_sprite(pos, direction, kind, state, enemy_index, flash):
		if stage_data.number==2 and enemy_attack_windup[enemy_index]>0.0:
			var progress: float = 1.0-enemy_attack_windup[enemy_index]/maxf(0.01,float(profile["attack_windup"]))
			draw_arc(pos+Vector2(direction*27.0,-_enemy_collision_height(enemy_index)*0.64),12.0,-PI*0.5,-PI*0.5+TAU*clampf(progress,0.0,1.0),16,Color("#ffca72"),2.0)
		return
	if kind in ["capanga", "capanga_leve", "capanga_forte"]:
		_draw_ca16_capanga(pos, direction, stunned, enemy_index, kind, state, age, flash, alerting)
		return
	var look := 1.0 if direction >= 0.0 else -1.0
	var stride := sin(age * 12.0) * 9.0 if state == "walk" else 0.0
	var bob := absf(sin(age * 12.0)) * 2.0 if state == "walk" else 0.0
	var lean := -6.0 * look if state == "hurt" else (4.0 * look if state == "attack" else 0.0)
	var skin := Color("#d5a17c") if flash <= 0.0 else Color("#f6a197")
	var dark := Color("#262637")
	var cloth := Color("#4d5965")
	var shirt := Color("#c3b4a1")
	draw_ellipse_shadow(pos, 23.0, 4.0, Color(0.02, 0.02, 0.04, 0.40))
	if state == "death":
		draw_rect(Rect2(pos.x - 32.0, pos.y - 17.0, 52.0, 15.0), dark)
		draw_circle(pos + Vector2(29.0 * look, -10.0), 10.0, skin)
		return
	# Pes ficam na mesma linha de contato do retangulo de colisao.
	var hip := pos + Vector2(lean, -39.0 + bob)
	var shoulder := pos + Vector2(lean, -69.0 + bob)
	var foot_a := pos + Vector2(-9.0 + stride, -5.0)
	var foot_b := pos + Vector2(9.0 - stride, -5.0)
	for foot in [foot_b, foot_a]:
		draw_line(hip, hip.lerp(foot, 0.5) + Vector2(-3.0 * look, 0.0), dark, 13.0)
		draw_line(hip.lerp(foot, 0.5), foot, cloth, 11.0)
		draw_rect(Rect2(foot.x - 8.0, foot.y - 1.0, 16.0, 6.0), dark)
	draw_rect(Rect2(shoulder.x - 15.0, shoulder.y - 4.0, 30.0, 35.0), dark)
	draw_rect(Rect2(shoulder.x - 7.0, shoulder.y - 1.0, 14.0, 29.0), shirt)
	for j in range(4):
		draw_line(shoulder + Vector2(-6.0, float(j * 6)), shoulder + Vector2(6.0, float(j * 6)), Color("#71645d"), 2.0)
	draw_line(shoulder + Vector2(-12.0, 0.0), hip + Vector2(-10.0, -5.0), cloth, 6.0)
	draw_line(shoulder + Vector2(12.0, 0.0), hip + Vector2(10.0, -5.0), cloth, 6.0)
	var reach := 33.0 if state == "attack" else (13.0 if state == "alert" else 15.0 + stride * 0.4)
	var hand := shoulder + Vector2(reach * look, 4.0 if state in ["alert", "attack"] else 23.0)
	draw_line(shoulder + Vector2(-10.0 * look, 3.0), shoulder + Vector2(-17.0 * look, 19.0), cloth, 8.0)
	draw_circle(shoulder + Vector2(-17.0 * look, 19.0), 5.0, skin)
	draw_line(shoulder + Vector2(12.0 * look, 2.0), hand, cloth, 9.0)
	draw_circle(hand, 6.0, skin)
	var head := shoulder + Vector2(4.0 * look, -15.0)
	draw_circle(head, 13.0, dark)
	draw_circle(head + Vector2(look * 2.0, 1.0), 11.0, skin)
	draw_rect(Rect2(head.x - 13.0, head.y - 15.0, 25.0, 7.0), dark)
	draw_rect(Rect2(head.x - 15.0, head.y - 10.0, 30.0, 4.0), cloth)
	draw_circle(head + Vector2(10.0 * look, 2.0), 3.5, skin.lightened(0.15))
	draw_rect(Rect2(head.x - 5.0 + look * 4.0, head.y + 5.0, 10.0, 3.0), dark)
	draw_circle(head + Vector2(5.0 * look, -2.0), 1.6, dark)
	if stunned:
		draw_arc(head, 19.0, 0.0, TAU, 24, Color("#86d7e9"), 2.0)
		_draw_retro_text(head + Vector2(-8.0, -18.0), "ZZ", 10, Color("#d1f7ff"))
	if enemy_attack_windup[enemy_index] > 0.0:
		var ratio := 1.0 - enemy_attack_windup[enemy_index] / maxf(0.01, float(profile["attack_windup"]))
		draw_arc(hand, 13.0, -PI * 0.5, -PI * 0.5 + TAU * ratio, 18, Color("#ffca72"), 3.0)
	if alerting:
		var hp := float(enemy_health[enemy_index]) / maxf(1.0, float(enemy_max_health[enemy_index]))
		draw_rect(Rect2(pos.x - 18.0, pos.y - 124.0, 36.0, 5.0), dark)
		draw_rect(Rect2(pos.x - 17.0, pos.y - 123.0, 34.0 * hp, 3.0), Color("#d75b4f"))


func _draw_rolling_obstacle(center: Vector2) -> void:
	if not _studio_visible(center.x-40.0,80.0):
		return
	# Rolo giratorio de cenografia, sem violencia grafica.
	draw_circle(center + Vector2(1.0, 2.0), OBSTACLE_RADIUS + 1.0, Color("#352f3a"))
	draw_circle(center, OBSTACLE_RADIUS, Color("#bb6d52"))
	draw_circle(center, OBSTACLE_RADIUS - 2.0, Color("#68454a"))
	draw_circle(center, OBSTACLE_RADIUS - 4.0, Color("#dca475"))
	draw_arc(center, OBSTACLE_RADIUS - 5.0, PI, TAU, 16, Color("#edc49a"), 1.0)
	draw_circle(center, 5.0, Color("#66505a"))
	for i in range(4):
		var angle: float = hazard_clock * 3.0 + float(i) * PI * 0.5
		var spoke_end := center + Vector2(cos(angle), sin(angle)) * 10.0
		draw_line(center, spoke_end, Color("#6d4541"), 2.0)
	draw_circle(center, 2.0, Color("#efcb9b"))

func _draw_cinematic_contact() -> void:
	if swinging or climbing or ledge_hanging or ledge_climbing:
		return
	var nearest := Rect2()
	var nearest_y := INF
	# Include spring surfaces, while retaining the exact collision top.
	for pad in impulse_pads:
		var spring: Rect2 = pad["rect"]
		if hero_pos.x>=spring.position.x and hero_pos.x<=spring.end.x and spring.position.y>=hero_pos.y-1.0 and spring.position.y<nearest_y:
			nearest = spring
			nearest_y = spring.position.y
	# Only physical surfaces below the feet; the shadow never bridges a pit.
	for surface in ground_segments + raised_platforms + moving_platform_rects + crates + _f02_live_decks():
		if hero_pos.x >= surface.position.x and hero_pos.x <= surface.end.x and surface.position.y >= hero_pos.y-1.0 and surface.position.y < nearest_y:
			nearest = surface
			nearest_y = surface.position.y
	if nearest_y < INF:
		Cinematic.contact(self,hero_pos,nearest,58.0*nano_body_scale)

func _draw_respawn_shield() -> void:
	# Escudo temporario apos dano ou retorno ao checkpoint.
	draw_arc(hero_pos + Vector2(0.0, -48.0), 31.0, 0.0, TAU, 32, Color(0.95, 0.84, 0.59, 0.42), 2.0)

func _draw_golden_heart(world_pos: Vector2) -> void:
	if not _studio_visible(world_pos.x - 24.0, 48.0):
		return
	if stage_data.number==2:
		F02Items.draw_spin(self,world_pos+Vector2(0,sin(scene_ambience_clock*3.2+world_pos.x*0.015)*2.0),scene_ambience_clock)
		return
	# Reutiliza o icone pixel-art oficial de vida em escala de colecionavel.
	if hud_v4_status_icons == null:
		return
	var bob := sin(scene_ambience_clock * 3.2 + world_pos.x * 0.015) * 2.0
	var region := Rect2(0.0, 0.0, 96.0, 96.0)
	var dest := Rect2(world_pos + Vector2(-9.0, -9.0 + bob), Vector2(18.0, 18.0))
	if premium_rebuild.ready:
		var pulse: float = 0.65 + 0.16 * sin(scene_ambience_clock * 3.2 + world_pos.x * 0.015)
		premium_rebuild.piece(self, "glow", Rect2(dest.get_center() - Vector2(22,22), Vector2(44,44)), Color(1,1,1,pulse))
	draw_texture_rect_region(hud_v4_status_icons, dest, region, Color(1.0, 0.84, 0.36, 1.0))

func _draw_medal(world_pos: Vector2) -> void:
	if not _studio_visible(world_pos.x-25.0,50.0):
		return
	if stage_data.number==2:
		# Rank medal is visually distinct from ordinary golden CH currency.
		F02Items.draw_spin(self,world_pos,scene_ambience_clock,false,34.0,Color(0.73,0.90,1.0))
		return
	if premium_rebuild.ready:
		var glint: float = 0.5+0.25*sin(scene_ambience_clock*2.8+world_pos.x*0.013)
		premium_rebuild.piece(self,"glow",Rect2(world_pos-Vector2(20,20),Vector2(40,40)),Color(1,0.94,0.65,glint))
		Cinematic.spark(self,world_pos+Vector2(7,-7),3.0,Color(1,0.93,0.65,glint))
	if stage_data.number==2 and f02_art.cinematic_ready and f02_art.piece(self,"cin_medal",Rect2(world_pos-Vector2(10,13),Vector2(20,26))):
		return
	# Medalha de latão cenografica, consistente com a arte retro do palco.
	draw_circle(world_pos + Vector2(1.0, 2.0), 10.0, Color("#49362f"))
	draw_circle(world_pos, 9.0, Color("#e4ac4f"))
	draw_circle(world_pos, 6.5, Color("#f6d47b"))
	draw_circle(world_pos, 4.2, Color("#d89d3d"))
	draw_string(ThemeDB.fallback_font, world_pos + Vector2(-5.5, 3.0), "CH", HORIZONTAL_ALIGNMENT_LEFT, -1, 9, Color("#463332"))

func _draw_ca16_capanga(pos: Vector2, direction: float, stunned: bool, index: int, kind: String, state: String, age: float, flash: float, alerting: bool) -> void:
	var height := _enemy_collision_height(index)
	var bob := absf(sin(age * 12.0)) * 2.0 if state == "walk" else 0.0
	var shift := 5.0 * direction if state == "attack" else (-4.0 * direction if state == "hurt" else 0.0)
	var tint := Color(1.0, 0.62, 0.62) if flash > 0.0 else Color.WHITE
	if kind=="capanga_forte" and flash<=0.0:
		tint=Color(0.88,0.70,0.57)
	elif index == 2 and flash <= 0.0:
		tint = Color(0.78, 0.88, 1.0)
	if state == "death":
		var duration: float = float(CombatProfiles.enemy(kind).get("death_duration", 0.55))
		var ratio := clampf(enemy_death_timer[index] / maxf(0.01, duration), 0.0, 1.0)
		height *= maxf(0.15, ratio)
		tint.a = ratio
	draw_ellipse_shadow(pos, 23.0, 4.0, Color(0.02, 0.02, 0.04, 0.4))
	if stage_data.number==2:
		TutorialCast.draw_f02_actor(self,TutorialCast.enemy_texture(kind),pos+Vector2(shift,0.0),height,direction,bob,tint,state,age)
	else:
		TutorialCast.draw_actor(self, TutorialCast.enemy_texture(kind), pos + Vector2(shift, 0.0), height, direction, bob, tint)
	if state == "death":
		return
	if stunned:
		_draw_retro_text(pos + Vector2(-8.0, -height - 8.0), "ZZ", 10, Color("#d1f7ff"))
	if enemy_attack_windup[index] > 0.0:
		var attack_profile: Dictionary = CombatProfiles.enemy(kind)
		if stage_data.number==2:
			attack_profile=F02Polish.profile(attack_profile,kind,index)
		var ratio := 1.0 - enemy_attack_windup[index] / maxf(0.01, float(attack_profile["attack_windup"]))
		draw_arc(pos + Vector2(direction * 28.0, -height * 0.62), 13.0, -PI * 0.5, -PI * 0.5 + TAU * ratio, 18, Color("#ffca72"), 3.0)
	if alerting:
		var hp := float(enemy_health[index]) / maxf(1.0, float(enemy_max_health[index]))
		draw_rect(Rect2(pos.x - 18.0, pos.y - height - 30.0, 36.0, 5.0), Color("#262637"))
		draw_rect(Rect2(pos.x - 17.0, pos.y - height - 29.0, 34.0 * hp, 3.0), Color("#d75b4f"))

func _draw_checkpoint() -> void:
	var checkpoints := stage_data.checkpoints()
	for i in range(checkpoints.size()):
		_draw_checkpoint_marker(checkpoints[i], i <= tutorial_checkpoint_index, i)

func _draw_checkpoint_marker(mark: Vector2, active: bool, index: int = 0) -> void:
	if stage_data.number==9:
		f09_art.native(self,"pendant",mark-Vector2(19,130))
		f09_art.plaque_sign(self,Rect2(mark-Vector2(51,63),Vector2(102,20)),Vector2(camera_x,camera_y),"PONTO SEGURO" if active else "FECHAR VÁLVULA")
		return
	if stage_data.number==8:
		f08_art.checkpoint(self,mark,active,Vector2(camera_x,camera_y))
		return
	if stage_data.number==7:
		f07_art.checkpoint(self,mark,active,Vector2(camera_x,camera_y))
		return
	if stage_data.number==6:
		f06_art.checkpoint(self,mark,active,Vector2(camera_x,camera_y))
		return
	if stage_data.number in [4,5,6]:
		_theatre_art().piece(self,"checkpoint_aceso" if active else "checkpoint_apagado",Rect2(mark-Vector2(28,72),Vector2(56,72)))
		draw_string(ThemeDB.fallback_font,mark-Vector2(40,79),"CHECKPOINT",HORIZONTAL_ALIGNMENT_CENTER,80,10,Color("#f5cf86"))
		return
	if stage_data.number==3:
		if _studio_visible(mark.x-30,60):
			draw_rect(Rect2(mark.x-16,mark.y-70,32,70),Color("#47363c"))
			draw_circle(mark-Vector2(0,58),8,Color("#9cce93") if active else Color("#d9ac67"))
			draw_string(ThemeDB.fallback_font,mark-Vector2(27,78),"CHECKPOINT",HORIZONTAL_ALIGNMENT_LEFT,-1,9,Color("#e2c49b"))
		return
	if not _studio_visible(mark.x-120.0,240.0):
		return
	if stage_data.number==2 and f02_art.cinematic_ready:
		f02_art.at_feet(self,"cin_flag",mark.x-30.0,mark.y,54.0,Color.WHITE if active else Color(0.78,0.73,0.74))
	var height: float = STAND_HEIGHT * (1.04 if index % 2 == 0 else 1.08)
	if stage_data.number==2:
		height=STAND_HEIGHT*(0.94 if index%2==0 else 0.98)
	var actor_pos: Vector2 = CheckpointLove.girl_feet(mark)
	if premium_rebuild.ready and _studio_visible(mark.x - 75.0, 150.0):
		var intensity: float = 0.72 if active else 0.32
		premium_rebuild.piece(self, "glow", Rect2(actor_pos - Vector2(58,38), Vector2(116,48)), Color(1,1,1,intensity))
	var look: float = -float(facing) if absf(hero_pos.x - mark.x) < 1.0 else (-1.0 if hero_pos.x < mark.x else 1.0)
	if _checkpoint_love_visible() and index == int(checkpoint_love_state.get("visit", -1)):
		var time: float = CheckpointLove.elapsed(float(checkpoint_love_state["remaining"]))
		# Pes fixos: o beijo usa a inclinacao desenhada no atlas.
		look = -float(checkpoint_love_facing)
		if stage_data.number==2 and not art_reference_mode and f02_cast.ready:
			f02_cast.girl(self,index,actor_pos,height,look,0.0,true,time)
		else:
			TutorialCast.draw_kiss(self, index, actor_pos, height, look, time)
		if time >= CheckpointLove.KISS_AT and time < 0.55:
			var progress: float = (time - CheckpointLove.KISS_AT) / 0.25
			var cheek := hero_pos + Vector2(float(checkpoint_love_facing) * 12.0, -STAND_HEIGHT * 0.80 - progress * 12.0)
			TutorialCast.draw_heart(self, cheek, 1.4, Color(1.0, 0.35, 0.54, 1.0 - progress * 0.65))
	else:
		if stage_data.number==2 and not art_reference_mode and f02_cast.ready:
			var reacting: bool = absf(hero_pos.x-mark.x)<48.0 and absf(hero_pos.y-mark.y)<12.0
			var react_age: float = f02_cast_react[index] if reacting else 0.0
			f02_cast.girl(self,index,actor_pos,height,look,react_age if reacting else scene_ambience_clock+float(index),reacting)
		elif stage_data.number==2:
			TutorialCast.draw_f02_actor(self,TutorialCast.checkpoint_texture(index),actor_pos,height,look,0.0,Color.WHITE,"idle",scene_ambience_clock+float(index))
		else:
			TutorialCast.draw_checkpoint_idle(self, index, actor_pos, height, look)
	var color := Color("#ffd56f") if active else Color("#f496b5")
	TutorialCast.draw_heart(self, mark + Vector2(0.0, -height - 15.0), 2.0, color)
	if index == tutorial_checkpoint_index:
		_draw_retro_text(mark + Vector2(-19.0, -height - 26.0), "SALVO", 9, Color("#ffe4a8"))

func _draw_studio_extras() -> void:
	var extras := TutorialCast.extras()
	for i in range(extras.size()):
		var pos: Vector2 = extras[i]
		if not _studio_visible(pos.x - 100.0, 200.0):
			continue
		var tint := Color(0.76, 0.73, 0.78, 0.95) if i % 2 == 0 else Color(0.72, 0.78, 0.82, 0.95)
		var look: float = Living.worker_look(hero_pos.x, pos.x, scene_ambience_clock, i)
		var breathing: float = roundf(sin(scene_ambience_clock * 1.7 + float(i)))
		TutorialCast.draw_ambient_worker(self, pos, STAND_HEIGHT * 1.1 + breathing, look, tint)

func _draw_exit_door() -> void:
	var door: Rect2 = stage_data.exit_door()
	if not _studio_visible(door.position.x, door.size.x):
		return
	var ready: bool = _tutorial_exit_ready()
	if stage_data.number==9:
		f09_art.gate(self,door,ready,Vector2(camera_x,camera_y),"SAÍDA" if ready else "VISTORIA PENDENTE")
		return
	if stage_data.number==8:
		f08_art.door(self,door,ready,Vector2(camera_x,camera_y),true)
		return
	if stage_data.number==7:
		f07_art.escape_edge(self,door,ready,Vector2(camera_x,camera_y))
		return
	if stage_data.number==6 and f06_art.piece(self,"portao_aberto" if ready else "portao_fechado",door):
		pass
	elif stage_data.number==5 and f05_art.piece(self,"porta_aberta",door):
		pass
	elif stage_data.number==4 and f04_art.piece(self,"porta_lua_aberta",door):
		pass
	elif stage_data.number==3 and f03_art.piece(self,"door",door):
		pass
	elif stage_data.number==2 and f02_art.piece(self,"door_double",door,Color.WHITE if ready else Color(0.65,0.58,0.60)):
		pass
	elif premium_rebuild.ready:
		premium_rebuild.draw_exit(self, door, ready)
	else:
		PremiumTiles.draw_exit(self, door, ready)
	draw_rect(Rect2(door.position.x - 4.0, door.position.y - 18.0, door.size.x + 8.0, 15.0), Color("#352e39"))
	draw_rect(Rect2(door.position.x - 2.0, door.position.y - 16.0, door.size.x + 4.0, 11.0), Color("#91af89") if ready else Color("#bd8b6c"))
	draw_string(ThemeDB.fallback_font, door.position + Vector2(6.0, -7.0), "SAIDA" if ready else "FECHADA", HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color("#292a33"))

func _draw_finish_screen() -> void:
	# Score uses the completed run, not the length of time spent on this screen.
	draw_rect(Rect2(0,0,640,360),Color(0.045,0.05,0.09,0.94))
	var font := ThemeDB.fallback_font
	draw_rect(Rect2(58,37,524,246),Color("#453541"))
	draw_rect(Rect2(63,42,514,236),Color("#24283a"))
	draw_rect(Rect2(63,42,514,3),Color("#d8a15d"))
	draw_string(font,Vector2(84,67),("MUNDO 01  /  EPISÓDIO %02d" % stage_data.number),HORIZONTAL_ALIGNMENT_LEFT,-1,11,Color("#d6af7e"))
	draw_string(font,Vector2(84,94),("PERCURSO CONCLUÍDO!" if stage_data.number in [3,4,5,6,7,8,9] else ("SESSÃO CONCLUÍDA!" if stage_data.number==2 else "RESGATE CONCLUÍDO!")),HORIZONTAL_ALIGNMENT_LEFT,-1,24,Color("#fff0ce"))
	var result: Dictionary = _current_stage_result()
	var rank: String = String(result.get("rank","C"))
	draw_rect(Rect2(458,56,96,105),Color("#3c3645"))
	draw_string(font,Vector2(476,76),"RANK",HORIZONTAL_ALIGNMENT_LEFT,-1,12,Color("#dabf99"))
	draw_string(font,Vector2(479,134),rank,HORIZONTAL_ALIGNMENT_LEFT,-1,48,Color("#ffe09a"))
	var rows := [["MEDALHAS","%d / %d" % [finish_medals,medals.size()]],(["FILMES","%d / 2" % film_reels.count(true)] if stage_data.number==2 else ["INIMIGOS","%d / %d" % [enemy_active.count(false),enemy_active.size()]]),["SEGREDOS","%d / %d" % [secret_count,secret_rewards.size()]],["TEMPO",_format_stage_time(stage_elapsed)]]
	if stage_data.number in [3,4,5,6,7,8,9]:
		rows=[rows[0],["CHECKPOINT","ATIVO" if checkpoint_active else "NÃO ATIVADO"],rows[3]]
	if stage_data.number==6:
		rows.append(["TESTE DE RODAGEM","MOTOR EM DÓ MAIOR"])
	if stage_data.number==7:
		rows.append(["BEBÊ","A SALVO; TRIPA SECA FUGIU"])
	if stage_data.number==8:
		rows.append(["TRIPA SECA","CAPTURADO"])
	for i in range(rows.size()):
		var row: Array = rows[i]
		var y: float = 123+float(i)*27
		draw_rect(Rect2(84,y-15,344,23),Color("#323646"))
		draw_string(font,Vector2(94,y),String(row[0]),HORIZONTAL_ALIGNMENT_LEFT,-1,12,Color("#d5c3b2"))
		draw_string(font,Vector2(302,y),String(row[1]),HORIZONTAL_ALIGNMENT_LEFT,-1,14,Color("#fff0ce"))
	draw_string(font,Vector2(84,239),"NÃO CONTAVAM COM A MINHA ASTÚCIA!",HORIZONTAL_ALIGNMENT_LEFT,-1,13,Color("#f2c98f"))
	draw_string(font,Vector2(84,263),("O BAIRRO VOLTOU A TER SOSSEGO" if stage_data.number==8 else "O RASTRO LEVA À CANTINA DO BAIRRO" if stage_data.number==7 else "CENÁRIO EM TESTE" if stage_data.number in [3,4,5,6,7,8,9] else "PRÓXIMO: "+("O VENTRÍLOQUO" if stage_data.number==2 else StoryDirector.NEXT_TITLE)),HORIZONTAL_ALIGNMENT_LEFT,470,12,Color("#d9bb92"))
	draw_rect(Rect2(12,298,128,51),Color("#554958"))
	draw_string(font,Vector2(12,329),"FASES" if test_run else "MENU",HORIZONTAL_ALIGNMENT_CENTER,128,16,Color.WHITE)
	draw_rect(Rect2(509,298,120,51),Color("#634b40"))
	draw_string(font,Vector2(519,329),"PRÓXIMA" if stage_data.number==1 and not test_run else "REINICIAR",HORIZONTAL_ALIGNMENT_LEFT,-1,17,Color.WHITE)
	if stage_data.number==7 and test_run:
		draw_rect(F07_NEXT_TEST_RECT,Color("#396055"))
		draw_string(font,F07_NEXT_TEST_RECT.position+Vector2(0,23),"SEGUIR PARA A CANTINA",HORIZONTAL_ALIGNMENT_CENTER,F07_NEXT_TEST_RECT.size.x,14,Color("#ffefcf"))
		draw_string(font,F07_NEXT_TEST_RECT.position+Vector2(0,39),"FASE 08 • TESTE SEM SALVAR",HORIZONTAL_ALIGNMENT_CENTER,F07_NEXT_TEST_RECT.size.x,9,Color("#bdd6c4"))
	else:
		draw_string(font,Vector2(156,326),("FASE %02d • TESTE SEM SALVAR" % stage_data.number if stage_data.number in [3,4,5,6,7,8,9] else ("EPISÓDIO 03 DISPONÍVEL PARA TESTE" if stage_data.number==2 else ("EPISÓDIO 02 DISPONÍVEL PARA TESTE" if test_run else "CONTINUE A AVENTURA"))),HORIZONTAL_ALIGNMENT_LEFT,340,12,Color("#b7a69e"))


func _draw_crate(block: Rect2) -> void:
	if stage_data.number==5 and f05_art.piece(self,"caixa_inteira",block):
		return
	if stage_data.number==4 and f04_art.piece(self,"caixa",block):
		return
	if stage_data.number==3 and f03_art.piece(self,"crate",block):
		return
	if art_reference_mode and art_reference.ready:
		art_reference.draw_crate(self,block)
		return
	if stage_data.number==2 and not art_reference_mode and f02_master.ready:
		f02_master.piece(self,"crate",block)
		return
	if stage_data.number==2 and f02_art.cinematic_ready and f02_art.piece(self,"cin_crate",block):
		return
	if premium_rebuild.ready:
		premium_rebuild.piece(self, "crate", block)
	else:
		PremiumTiles.draw_piece(self, "crate", block)

func _draw_rope(rope: Vector3) -> void:
	if not _studio_visible(rope.x-rope.z,rope.z*2.0):
		return
	var top := Vector2(rope.x, rope.y)
	var end_point := Vector2(rope.x, rope.y + rope.z)
	if swinging and absf(rope_anchor.x - rope.x) < 1.0:
		end_point = rope_anchor + Vector2(sin(rope_angle), cos(rope_angle)) * rope_length
	if stage_data.number in [4,5,6]:
		var delta_rope := end_point-top
		_world_draw_transform(top-Vector2(camera_x,0)+_camera_shake_offset(),delta_rope.angle()-PI/2,Vector2.ONE)
		_theatre_art().piece(self,"corda",Rect2(-12,-6,24,delta_rope.length()+6))
		_world_draw_transform(Vector2(-camera_x,0)+_camera_shake_offset(),0,Vector2.ONE)
		return
	# Cabo de cenario sustentado no teto, com cordame e no inferior.
	draw_line(Vector2(rope.x, 20.0), top, Color("#3f3235"), 2.0)
	draw_rect(Rect2(rope.x - 9.0, rope.y - 5.0, 18.0, 9.0), Color("#6d524b"))
	draw_circle(top, 4.0, Color("#e4be89"))
	draw_line(top, end_point, Color("#513e35"), 6.0)
	draw_line(top, end_point, Color("#d1aa78"), 3.0)
	var stripes := 9
	for i in range(1, stripes):
		var t := float(i) / float(stripes)
		var p := top.lerp(end_point, t)
		draw_circle(p, 2.4, Color("#e6c79f"))
	if ca_env_002_rope_knot != null:
		draw_texture_rect(ca_env_002_rope_knot, Rect2(end_point - Vector2(6.0, 7.0), Vector2(12.0, 14.0)), false)
	else:
		draw_circle(end_point, 5.0, Color("#8f6143"))
	if swinging and absf(rope_anchor.x - rope.x) < 1.0:
		var grip_point := rope_anchor + Vector2(sin(rope_angle), cos(rope_angle)) * rope_grip_distance
		draw_circle(grip_point, 4.0, Color("#f0cf9e"))

func _draw_ladder(ladder: Rect2) -> void:
	if stage_data.number in [3,4,5,6,7,8,9]:
		_theatre_art().ladder(self,ladder,Vector2(camera_x,camera_y))
		return
	if _studio_visible(ladder.position.x, ladder.size.x):
		if art_reference_mode and art_reference.ready:
			art_reference.draw_ladder(self,ladder)
			return
		if stage_data.number==2 and not art_reference_mode and f02_master.ready:
			f02_master.ladder(self,ladder)
			return
		if stage_data.number==2 and f02_art.draw_ladder(self,ladder):
			return
		PremiumTiles.draw_ladder(self, ladder, AnimCatalog.LADDER_RUNG_SPACING)

func _draw_low_beam(beam: Rect2) -> void:
	if stage_data.number==6:
		f06_art.duct(self,beam,Vector2(camera_x,camera_y))
		return
	if stage_data.number==9:
		f09_art.roof_beam(self,beam,Vector2(camera_x,camera_y))
		return
	if not _studio_visible(beam.position.x,beam.size.x):
		return
	if stage_data.number==2 and beam==F02Routes.LOW_FLY_SYSTEM:
		F02Routes.draw_fly_system(self,beam)
		return
	# Viga decorativa com colisao de jogo preservada.
	draw_line(Vector2(beam.position.x + 6.0, 111.0), Vector2(beam.position.x + 6.0, beam.position.y), Color("#d1b597"), 2.0)
	draw_line(Vector2(beam.end.x - 6.0, 111.0), Vector2(beam.end.x - 6.0, beam.position.y), Color("#d1b597"), 2.0)
	draw_rect(beam, Color("#553a34"))
	draw_rect(Rect2(beam.position.x + 3.0, beam.position.y + 3.0, beam.size.x - 6.0, beam.size.y - 7.0), Color("#b48c69"))
	draw_line(Vector2(beam.position.x, beam.end.y - 3.0), Vector2(beam.end.x, beam.end.y - 3.0), Color("#e1c393"), 3.0)
	draw_circle(Vector2(beam.position.x + 6.0, beam.position.y + 7.0), 2.0, Color("#e4cda6"))
	draw_circle(Vector2(beam.end.x - 6.0, beam.position.y + 7.0), 2.0, Color("#e4cda6"))
	FinalEnvironment.draw_metal_rim(self, beam)
	# Sem etiqueta do prototipo sobre a viga.

func _draw_rescue_npc() -> void:
	var npc: Vector2 = stage_data.rescue_npc()
	if not _studio_visible(npc.x-100.0,200.0):
		return
	if stage_data.number==2:
		TutorialCast.draw_ambient_worker(self,npc,CharacterScale.calibrated_pixels_for_actor("ramon_valdes",STAND_HEIGHT),-1.0,Color.WHITE)
		draw_string(ThemeDB.fallback_font,npc+Vector2(-40,-125),"EMPREGADO",HORIZONTAL_ALIGNMENT_CENTER,80,11,Color("#e6d0b4"))
		return
	TutorialCast.draw_checkpoint_idle(self,1,npc,STAND_HEIGHT*1.08,-1.0 if hero_pos.x<npc.x else 1.0)
	draw_string(ThemeDB.fallback_font, npc + Vector2(-30.0, -STAND_HEIGHT * 1.08 - 14.0), "SOCORRO!" if not rescue_complete else "OBRIGADA!", HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color("#f4d7b3"))

func _draw_story_hero(x: float, feet: float, height: float, age: float, arriving: bool) -> void:
	# Use only approved walk and idle frames; preserve source aspect ratio.
	var tex: Texture2D = walk_texture if arriving and age<0.65 and walk_texture!=null else idle_texture
	if tex == null:
		return
	var frame_w: float = float(tex.get_width())/8.0
	var frame_h: float = float(tex.get_height())
	var frame: int = posmod(floori(age*(10.0 if arriving else 4.35)),8)
	var width: float = height*frame_w/frame_h
	draw_texture_rect_region(tex,Rect2(x-width*0.5,feet-height,width,height),Rect2(float(frame)*frame_w,0,frame_w,frame_h),Color.WHITE,false,true)


func _draw_f08_cantineiro(feet: Vector2,face: float) -> void:
	# Approved worker art stands in for the cantineiro; Rubén's scale stays canonical.
	draw_ellipse_shadow(feet,22.0,4.0,Color(0.05,0.03,0.05,0.37))
	TutorialCast.draw_ambient_worker(self,feet,CharacterScale.calibrated_pixels_for_actor("ruben_aguirre",STAND_HEIGHT),face,Color("#ffe0bf"))

func _draw_f08_cast(cam: Vector2) -> void:
	if not f08_art.visible(cam,F08.CANTINA_FRONT.grow(65)):
		return
	if not f08_boss_awake:
		var feet := Vector2(5457,300) if f08_boss_captured else F08.BOSS_START
		_draw_tripa_frame(feet,-1.0,"idle",-1,0.0,scene_ambience_clock)
	if not f08_boss_awake or f08_boss_captured:
		_draw_f08_cantineiro(F08.CANTINEIRO+Vector2(-43,0) if f08_boss_captured else F08.CANTINEIRO,-1.0)
		f08_art.plaque_sign(self,Rect2(5418 if not f08_boss_captured else 5380,161,105,18),cam,"CANTINEIRO")

func _draw_f08_dialogue() -> void:
	if story_pages.is_empty() or story_step>=story_pages.size():
		return
	var page: Dictionary=story_pages[story_step]
	var cam:=Vector2(5040,82)
	f08_art.background(self,cam)
	draw_set_transform(-cam,0.0,Vector2.ONE)
	f08_art.architecture(self,cam,Vector2(5290,300))
	for floor_rect: Rect2 in ground_segments:
		f08_art.surface(self,floor_rect,true,cam)
	var captured:=story_scene_id=="rescue"
	var tripa_feet:=Vector2(5448,300) if captured else F08.BOSS_START
	_draw_tripa_frame(tripa_feet,-1.0,"idle",-1,0.0,story_age)
	_draw_f08_cantineiro(Vector2(5384,300) if captured else F08.CANTINEIRO,-1.0)
	draw_set_transform(Vector2.ZERO,0.0,Vector2.ONE)
	_draw_story_hero(246,218,108,story_page_age,false)
	var font := ThemeDB.fallback_font
	draw_rect(Rect2(0,0,640,29),Color("#181725"))
	draw_string(font,Vector2(20,19),"EPISÓDIO 08  /  "+("O BAIRRO EM PAZ" if captured else "CANTINA DA PRAÇA"),HORIZONTAL_ALIGNMENT_LEFT,590,13,Color("#f1d1a4"))
	draw_rect(Rect2(0,224,640,136),Color("#1c2131"))
	draw_rect(Rect2(0,224,640,2),Color("#c99b65"))
	draw_string(font,Vector2(24,246),String(page.speaker),HORIZONTAL_ALIGNMENT_LEFT,-1,14,Color("#f6d69e"))
	var first: String=String(page.line1)
	var second: String=String(page.line2)
	draw_string(font,Vector2(24,267),first if story_reveal_all else StoryDirector.visible_line(first,story_page_age),HORIZONTAL_ALIGNMENT_LEFT,590,15,Color("#fff5e5"))
	draw_string(font,Vector2(24,286),second if story_reveal_all else StoryDirector.visible_line(second,story_page_age,first.length()),HORIZONTAL_ALIGNMENT_LEFT,590,15,Color("#fff5e5"))
	draw_rect(STORY_SKIP_RECT,Color("#514556"))
	draw_rect(STORY_NEXT_RECT,Color("#93673f"))
	draw_string(font,STORY_SKIP_RECT.position+Vector2(0,25),"PULAR CENA",HORIZONTAL_ALIGNMENT_CENTER,STORY_SKIP_RECT.size.x,12,Color.WHITE)
	var next_label: String=("RESULTADOS" if captured else "DUELO") if story_step+1>=story_pages.size() else "PRÓXIMO"
	draw_string(font,STORY_NEXT_RECT.position+Vector2(0,25),next_label,HORIZONTAL_ALIGNMENT_CENTER,STORY_NEXT_RECT.size.x,13,Color.WHITE)
	draw_string(font,Vector2(24,350),"ENTER / A: AVANÇAR    ESC / START: PULAR",HORIZONTAL_ALIGNMENT_LEFT,590,10,Color("#ad9da0"))

func _draw_f09_dialogue() -> void:
	if story_pages.is_empty() or story_step>=story_pages.size():
		return
	var page: Dictionary=story_pages[story_step]
	var final_beat:=story_scene_id=="rescue"
	var cam:=Vector2(5670 if final_beat else 0,82)
	f09_art.background(self,cam)
	draw_set_transform(-cam,0,Vector2.ONE)
	f09_art.architecture(self,cam,hero_pos)
	for slab in ground_segments:
		f09_art.surface(self,slab,true,cam)
	draw_set_transform(Vector2.ZERO,0,Vector2.ONE)
	_draw_story_hero(193,218,106,story_page_age,false)
	var font:=ThemeDB.fallback_font
	draw_rect(Rect2(0,0,640,27),Color("#202231"))
	draw_string(font,Vector2(24,20),"GOTEIRAS  •  "+("O ACERTO" if final_beat else "A CASA ALUGADA"),HORIZONTAL_ALIGNMENT_LEFT,590,14,Color("#efcea2"))
	draw_rect(Rect2(0,224,640,136),Color("#222736"))
	draw_rect(Rect2(0,224,640,2),Color("#cb9a6d"))
	draw_string(font,Vector2(24,246),String(page.speaker),HORIZONTAL_ALIGNMENT_LEFT,590,14,Color("#f1cb91"))
	var line1:=String(page.line1)
	var line2:=String(page.line2)
	draw_string(font,Vector2(24,267),line1 if story_reveal_all else StoryDirector.visible_line(line1,story_page_age),HORIZONTAL_ALIGNMENT_LEFT,590,15,Color("#fff1da"))
	draw_string(font,Vector2(24,286),line2 if story_reveal_all else StoryDirector.visible_line(line2,story_page_age,line1.length()),HORIZONTAL_ALIGNMENT_LEFT,590,15,Color("#fff1da"))
	draw_rect(STORY_SKIP_RECT,Color("#514556"))
	draw_rect(STORY_NEXT_RECT,Color("#93673f"))
	draw_string(font,STORY_SKIP_RECT.position+Vector2(0,25),"PULAR CENA",HORIZONTAL_ALIGNMENT_CENTER,STORY_SKIP_RECT.size.x,12,Color.WHITE)
	draw_string(font,STORY_NEXT_RECT.position+Vector2(0,25),"CONTINUAR",HORIZONTAL_ALIGNMENT_CENTER,STORY_NEXT_RECT.size.x,13,Color.WHITE)

func _draw_story_scene() -> void:
	if stage_data.number==9:
		_draw_f09_dialogue()
		return
	if stage_data.number==8:
		_draw_f08_dialogue()
		return
	if story_step < 0 or story_step >= story_pages.size():
		return
	var page: Dictionary = story_pages[story_step]
	var speaker: String = String(page.get("speaker",""))
	var shot: String = String(page.get("shot","two"))
	var origin: float = StoryDirector.shot_origin(story_scene_id)
	draw_rect(Rect2(0,0,640,360),Color("#252b41"))
	if stage_data.number==2:
		origin = 0.0 if story_scene_id=="intro" else (2200.0 if story_scene_id=="checkpoint" else 4760.0)
		draw_set_transform(Vector2(-origin,-80),0.0,Vector2.ONE)
		if not art_reference_mode and f02_master.ready:
			f02_master.far(self,origin,80.0)
			draw_set_transform(Vector2(-origin,-80),0.0,Vector2.ONE)
			f02_master.architecture(self,origin,80.0,story_age,lever_states.size()>1 and lever_states[1],raised_platforms,ground_segments)
			F02Structure.draw_members(self,F02Structure.build(raised_platforms,ground_segments),Vector2(origin,80.0),f02_master,f02_art)
		elif _f02_bundled_active():
			f02_bundled.draw_far(self,origin,80.0)
			draw_set_transform(Vector2(-origin,-80),0.0,Vector2.ONE)
			f02_bundled.draw_architecture(self,Vector2(origin,80),story_age,f02_art,lever_states.size()>1 and lever_states[1])
		else:
			F02Env.background(self,premium_rebuild,origin,story_age,f02_art,lever_states.size()>1 and lever_states[1])
		draw_set_transform(Vector2.ZERO,0.0,Vector2.ONE)
	elif premium_rebuild.ready:
		premium_rebuild.piece(self,"sky",Rect2(0,0,640,220),Color("#a6a9c5"))
		draw_set_transform(Vector2(-origin,-80),0.0,Vector2.ONE)
		premium_rebuild.draw_set(self,origin,640.0,story_age,origin+320.0)
		for ground in ground_segments:
			premium_rebuild.draw_surface(self,ground,true,origin,640.0)
		draw_set_transform(Vector2.ZERO,0.0,Vector2.ONE)
	draw_rect(Rect2(0,0,640,220),Color(0.04,0.04,0.09,0.20))
	draw_rect(Rect2(0,216,640,8),Color("#624d42"))
	var feet := 219.0
	var hero_x := 245.0
	var girl_x := 385.0
	var hero_h := 130.0
	if shot == "woman":
		girl_x = 320.0
	if shot == "entrance":
		hero_x -= StoryDirector.entrance_offset(story_page_age)
		hero_h = 142.0
	if shot == "celebrate":
		hero_x = 260.0
		feet -= absf(sin(minf(story_page_age,0.6)/0.6*PI))*10.0
	if shot != "wide" and shot != "teaser":
		if speaker != "CHAPOLIN" and shot != "entrance" or shot in ["two","celebrate"]:
			if stage_data.number==2:
				TutorialCast.draw_ambient_worker(self,Vector2(girl_x,219),hero_h*CharacterScale.scale_against_chapolin("ramon_valdes"),-1.0,Color.WHITE)
			else:
				TutorialCast.draw_checkpoint_idle(self,1,Vector2(girl_x,219),hero_h*1.08,-1.0)
		if shot != "woman":
			_draw_story_hero(hero_x,feet,hero_h,story_page_age,shot=="entrance")
	if shot == "celebrate":
		for i in range(10):
			var angle: float = float(i)*TAU/10.0
			var radius: float = 24.0+minf(story_page_age,0.8)*42.0
			Cinematic.spark(self,Vector2(hero_x,feet-hero_h*0.55)+Vector2(cos(angle)*radius,sin(angle)*radius),2.0,Color(1,0.83,0.36,0.75))
	if shot == "wide" or shot == "teaser":
		draw_rect(Rect2(100,65,440,108),Color(0.07,0.06,0.12,0.87))
		draw_string(ThemeDB.fallback_font,Vector2(124,91),"PRÓXIMO EPISÓDIO" if shot=="teaser" else "MUNDO 01  /  CIDADE DE PAPELÃO",HORIZONTAL_ALIGNMENT_LEFT,392,14,Color("#d4aa71"))
		draw_string(ThemeDB.fallback_font,Vector2(124,131),("O VENTRÍLOQUO" if shot=="teaser" else "O SHOW DEVE CONTINUAR") if stage_data.number==2 else (StoryDirector.NEXT_TITLE if shot=="teaser" else "QUEM PODERÁ ME DEFENDER?"),HORIZONTAL_ALIGNMENT_LEFT,392,22,Color("#fff0ce"))
		draw_string(ThemeDB.fallback_font,Vector2(124,153),"UMA NOVA AVENTURA" if shot=="teaser" else "CHAPOLIN ADVENTURES",HORIZONTAL_ALIGNMENT_LEFT,392,12,Color("#d0beb0"))
	# Film frame and subtitles stay in screen coordinates; no gameplay HUD.
	draw_rect(Rect2(0,0,640,29),Color("#181725"))
	draw_string(ThemeDB.fallback_font,Vector2(20,19),("EPISÓDIO 02  /  O SHOW DEVE CONTINUAR" if stage_data.number==2 else StoryDirector.scene_label(story_scene_id)),HORIZONTAL_ALIGNMENT_LEFT,550,13,Color("#f1d1a4"))
	draw_rect(Rect2(0,224,640,136),Color("#1c2131"))
	draw_rect(Rect2(0,224,640,2),Color("#c99b65"))
	var font := ThemeDB.fallback_font
	draw_string(font,Vector2(24,246),speaker,HORIZONTAL_ALIGNMENT_LEFT,-1,14,Color("#f6d69e"))
	var line1: String = String(page.get("line1",""))
	var line2: String = String(page.get("line2",""))
	var first: String = line1 if story_reveal_all else StoryDirector.visible_line(line1,story_page_age)
	var second: String = line2 if story_reveal_all else StoryDirector.visible_line(line2,story_page_age,line1.length())
	draw_string(font,Vector2(24,267),first,HORIZONTAL_ALIGNMENT_LEFT,590,15,Color("#fff5e5"))
	draw_string(font,Vector2(24,286),second,HORIZONTAL_ALIGNMENT_LEFT,590,15,Color("#fff5e5"))
	# Touch hitboxes and visible buttons share the lower action band.
	draw_rect(Rect2(63,298,157,28),Color("#514556"))
	draw_rect(Rect2(403,298,169,28),Color("#a47b4b"))
	draw_string(font,Vector2(93,317),"PULAR CENA",HORIZONTAL_ALIGNMENT_LEFT,-1,12,Color.WHITE)
	var label: String = "RESULTADOS" if story_scene_id=="rescue" and story_step+1>=story_pages.size() else ("CONTINUAR" if story_step+1>=story_pages.size() else "PRÓXIMO")
	draw_string(font,Vector2(428,317),label,HORIZONTAL_ALIGNMENT_LEFT,-1,13,Color.WHITE)
	for i in range(story_pages.size()):
		draw_rect(Rect2(278+float(i)*13,310,8,4),Color("#d8aa6a") if i<=story_step else Color("#554e5b"))
	draw_string(font,Vector2(24,345),"ENTER / A: AVANÇAR    ESC / START: PULAR",HORIZONTAL_ALIGNMENT_LEFT,590,10,Color("#ad9da0"))
	var curtain: float = StoryDirector.curtain_width(story_age)
	if curtain>0.0:
		draw_rect(Rect2(0,29,curtain,195),Color("#662f3a"))
		draw_rect(Rect2(640-curtain,29,curtain,195),Color("#662f3a"))
		if premium_rebuild.ready:
			premium_rebuild.piece(self,"curtain_l",Rect2(0,29,curtain,195))
			premium_rebuild.piece(self,"curtain_r",Rect2(640-curtain,29,curtain,195))


func _reset_crouch_visuals() -> void:
	crawling = false
	crawl_distance = 0.0
	crouch_amount = 0.0
	crouch_hold_time = 0.0
	crouch_reached_bottom = false

func _update_crouch_visuals(delta: float) -> void:
	if not grounded or _nano_active() or swinging or climbing or ledge_hanging or ledge_climbing:
		_reset_crouch_visuals()
		return
	if is_crouching:
		crouch_amount = move_toward(crouch_amount, 1.0, delta / CROUCH_ENTER_SECONDS)
		if crouch_amount >= 1.0:
			crouch_reached_bottom = true
			crouch_hold_time += delta
	else:
		crouch_amount = move_toward(crouch_amount, 0.0, delta / CROUCH_EXIT_SECONDS)
		crouch_hold_time = 0.0
		if crouch_amount <= 0.0:
			_reset_crouch_visuals()

func _draw_hammer_special_flight() -> void:
	if hammer_flight_texture == null:
		return
	var pos := AnimCatalog.hammer_flight_position(hammer_special_elapsed, hero_pos, combat_facing)
	if not pos.is_finite():
		return
	var size := Vector2(34.0, 44.0)
	# O cabo permanece apontado para as maos ao cair; ao dispensar sobe girando.
	var throwing := hammer_special_elapsed >= AnimCatalog.HAMMER_THROW_START
	var angle := (hammer_special_elapsed - AnimCatalog.HAMMER_THROW_START) * 14.0 * float(combat_facing) if throwing else 0.0
	var offset := _camera_shake_offset()
	_world_draw_transform(pos - Vector2(camera_x, 0.0) + offset, angle, Vector2(float(combat_facing), 1.0))
	draw_texture_rect(hammer_flight_texture, Rect2(-size * 0.5, size), false)
	_world_draw_transform(Vector2(-camera_x, 0.0) + offset, 0.0, Vector2.ONE)

func _test_layout():
	if stage_data.number==9:
		return F09
	if stage_data.number==8:
		return F08
	if stage_data.number==7:
		return F07
	if stage_data.number==6:
		return F06
	if stage_data.number==5:
		return F05
	return F04 if stage_data.number==4 else F03

func _theatre_art():
	if stage_data.number==9:
		return f09_art
	if stage_data.number==8:
		return f08_art
	if stage_data.number==7:
		return f07_art
	if stage_data.number==6:
		return f06_art
	if stage_data.number==5:
		return f05_art
	return f04_art if stage_data.number==4 else f03_art

func _theatre_status() -> String:
	if stage_data.number==9:
		return "FASE 09 • TESTE SEM ALTERAR O SAVE"
	if stage_data.number==8 and f08_art.prepared:
		return "FASE 08 • TESTE SEM ALTERAR O SAVE"
	if stage_data.number==7:
		return "F07 NOITE | ARTE %d/7 | TESTE SEM SALVAR" % maxi(0,f07_art.textures.size()-int(f07_art.textures.has("moradora")))
	var count := 0
	for pack in [hero_alert_011,hero_walk,hero_run_006,hero_start_007,hero_stop_009,hero_jump_005]:
		if pack.ready:
			count+=1
	return "F%02d • %s | ARTE %d/%d | CA16 %d/6 | AÇÕES %d/%d" % [stage_data.number,installed_build,_theatre_art().textures.size(),_theatre_art().KEYS.size(),count,theatre_hero.textures.size(),HeroRefined.THEATRE_ACTIONS.size()]

func _hero_pack_status() -> String:
	if hero_refined.exclusive:
		return "REF PRIORITY | SEM POSE FIXA"
	var loaded_count := 0
	for pack in [hero_alert_011,hero_walk,hero_run_006,hero_start_007,hero_stop_009,hero_jump_005]:
		if pack.ready:
			loaded_count+=1
	return "CA16 %d/6 | IDLE %s" % [loaded_count,"011" if hero_alert_011.ready else "LEGADO"]

func _approved_motion_state(state_key: String) -> String:
	if art_reference_mode or stage_complete or game_over or hammer_swing_time>0.0 or hurt_animation_timer>0.0 or _ability_pose_locked() or climbing or swinging or ledge_hanging or ledge_climbing:
		return ""
	if grounded and state_key=="walk" and hero_walk.ready:
		return "walk"
	if grounded and state_key=="idle" and hero_alert_011.ready:
		return "idle"
	if grounded and state_key=="run_stop" and hero_stop_009.ready:
		return "run_stop"
	if grounded and state_key=="run_start" and hero_start_007.ready:
		return "run_start"
	if grounded and state_key=="run" and hero_run_006.ready:
		return "run"
	if hero_jump_005.ready:
		if not grounded and state_key in ["jump","fall","land_approach"]:
			return "jump"
		if grounded and state_key=="land":
			return "jump"
	return ""

# REF001 priority: only replace actions with a matching refined atlas.
# Missing actions continue through the working CA16/legacy animation pipeline.
func _refined_only_action() -> String:
	if ledge_climbing or swinging or _hammer_special_active() or _ability_pose_locked() or hurt_animation_timer>0.0 or _checkpoint_love_visible() or stage_complete or game_over:
		return ""
	if ledge_hanging:
		return "ledge"
	if climbing:
		if ladder_enter_elapsed>=0.0:
			return "ladder_enter"
		if ladder_exit_elapsed>=0.0:
			return "ladder_exit"
		return "ladder"
	if hammer_swing_time>0.0:
		return "crouch_attack" if grounded and is_crouching and not hammer_tool_swinging else ""
	if grounded and current_animation in ["idle","crouch","crawl"]:
		return current_animation
	return ""

func _refined_frame(action: String) -> int:
	var frame := 0
	match action:
		"idle":
			frame=HeroRefined.idle_frame(animation_time)
		"crouch":
			frame=HeroRefined.crouch_frame(crouch_amount,is_crouching,crouch_reached_bottom)
		"crawl":
			frame=AnimCatalog.crawl_frame(crawl_distance)
		"crouch_attack":
			var duration := AnimCatalog.combo_duration(combat_attack_state,HAMMER_SWING_DURATION)
			var progress := clampf(1.0-hammer_swing_time/maxf(duration,0.001),0.0,1.0)
			frame=mini(7,int(floor(progress*8.0)))
		"ledge":
			frame=clampi(int(floor(maxf(animation_time,0.0)*11.0)),0,6)
		"ladder":
			frame=clampi(int(floor(fposmod(ladder_cycle_phase,1.0)*8.0)),0,7)
		"ladder_enter":
			frame=clampi(roundi(float(AnimCatalog.ladder_enter_frame(ladder_enter_count,ladder_enter_elapsed))*11.0/6.0),0,11)
		"ladder_exit":
			frame=clampi(roundi(float(AnimCatalog.ladder_exit_frame(ladder_exit_first,ladder_exit_elapsed))*13.0/6.0),0,13)
		_:
			return -1
	return frame

func _draw_refined_only() -> bool:
	var action := _refined_only_action()
	var frame := _refined_frame(action)
	if frame<0 or not hero_refined.has(action):
		return false
	return hero_refined.draw_local(self,action,frame,STAND_HEIGHT,action=="ladder")

func _draw_chapolin() -> void:
	if swimming and hero_animation_textures.has("swim"):
		Recovered.draw_pose(self,hero_animation_textures["swim"],Recovered.swim_frame(swim_phase),Recovered.SWIM_BODY_PX,Recovered.SWIM_PIVOT,Vector2(0,-Recovered.SWIM_BODY_OFFSET))
		return
	if not stage_complete and not game_over and not climbing and not swinging and not ledge_hanging and not ledge_climbing and not _get_up_active() and not _defeat_active() and not _ability_pose_locked() and not _hammer_special_active() and hurt_animation_timer<=0.0 and hammer_swing_time<=0.0:
		if not grounded and current_animation in ["fall","land_approach"] and hero_animation_textures.has("fall_recovered"):
			Recovered.draw_pose(self,hero_animation_textures["fall_recovered"],Recovered.fall_frame(animation_time,_landing_approach_distance()),Recovered.FALL_BODY_PX)
			return
		if grounded and current_animation=="land" and landing_timer>0.0 and hero_animation_textures.has("land_recovered"):
			Recovered.draw_pose(self,hero_animation_textures["land_recovered"],Recovered.land_frame(landing_timer,LAND_DURATION),Recovered.LAND_BODY_PX)
			return
	if ability_animation_state=="button_press" and ability_animation_timer>0.0 and hero_animation_textures.has("button_press"):
		var tex:Texture2D=hero_animation_textures["button_press"]
		var frame:=AnimCatalog.button_press_frame(ability_animation_timer,button_press_short)
		var cell:=Vector2(192,192)
		draw_texture_rect_region(tex,CharacterScale.hero_atlas_rect(cell,Vector2(96,176),100.0,STAND_HEIGHT),Rect2(Vector2(frame*192,0),cell),Color.WHITE,false,true)
		return
	if ability_animation_state=="valve_turn" and ability_animation_timer>0.0 and hero_animation_textures.has("valve_turn"):
		var tex:Texture2D=hero_animation_textures["valve_turn"]
		var frame:=AnimCatalog.valve_turn_frame(ability_animation_timer)
		var cell:=Vector2(192,192)
		draw_texture_rect_region(tex,CharacterScale.hero_atlas_rect(cell,Vector2(96,176),100.0,STAND_HEIGHT),Rect2(Vector2(frame*192,0),cell),Color.WHITE,false,true)
		return
	if ability_animation_state in ["lever_pull","lever_push"] and ability_animation_timer>0.0 and hero_animation_textures.has(ability_animation_state):
		var tex: Texture2D=hero_animation_textures[ability_animation_state]
		var frame := AnimCatalog.lever_pull_frame(ability_animation_timer)
		var cell:=Vector2(192,192)
		draw_texture_rect_region(tex,CharacterScale.hero_atlas_rect(cell,Vector2(96,176),100.0,STAND_HEIGHT),Rect2(Vector2(frame*192,0),cell),Color.WHITE,false,true)
		return
	if stage_data.number in [3,4,5,6,7,8,9] and not art_reference_mode:
		var action := _refined_only_action()
		if theatre_hero.has(action):
			if action in ["ladder_enter","ladder_exit"]:
				var entering := action=="ladder_enter"
				var duration := AnimCatalog.ladder_enter_duration(ladder_enter_count) if entering else AnimCatalog.ladder_exit_duration(ladder_exit_first)
				var transition := HeroRefined.transition_frame(action,ladder_enter_elapsed if entering else ladder_exit_elapsed,duration)
				theatre_hero.draw_transition(self,action,transition,STAND_HEIGHT)
				return
			var index := _refined_frame(action)
			if index>=0 and theatre_hero.draw_local(self,action,index,STAND_HEIGHT):
				return
	if hero_refined.exclusive and not art_reference_mode and _draw_refined_only():
		return
	if _hammer_special_active():
		var special_state := AnimCatalog.hammer_special_state(hammer_special_elapsed)
		var special_tex := hero_animation_textures.get(special_state, null) as Texture2D
		if special_tex != null:
			var special_frame := AnimCatalog.hammer_special_frame(hammer_special_elapsed)
			var cell := AnimCatalog.HAMMER_SPECIAL_CELL
			var source := Rect2(Vector2(float(special_frame) * cell.x, 0.0), cell)
			draw_texture_rect_region(special_tex, Rect2(-AnimCatalog.HAMMER_SPECIAL_ANCHOR, cell), source, Color.WHITE, false, true)
			return
	if _checkpoint_love_visible() and hero_animation_textures.has("checkpoint_recovered"):
		var elapsed:=0.8-checkpoint_auto_remaining if checkpoint_auto_remaining>0.0 else CheckpointLove.elapsed(float(checkpoint_love_state["remaining"]))-CheckpointLove.KISS_AT
		if elapsed>=0.0:
			Recovered.draw_pose(self,hero_animation_textures["checkpoint_recovered"],clampi(int(floor(elapsed*10.0)),0,7),Recovered.LOVE_BODY_PX)
			return
	if _checkpoint_love_visible() and CheckpointLove.hero_frame(CheckpointLove.elapsed(float(checkpoint_love_state["remaining"]))) >= 0:
		var love_texture: Texture2D = hero_animation_textures["love"] as Texture2D
		var elapsed: float = CheckpointLove.elapsed(float(checkpoint_love_state["remaining"]))
		var love_frame: int = maxi(0, CheckpointLove.hero_frame(elapsed))
		var cell := Vector2(112.0, 112.0)
		var scale_factor: float = STAND_HEIGHT / cell.y
		draw_texture_rect_region(love_texture, Rect2(-Vector2(56.0, 108.0) * scale_factor, cell * scale_factor), Rect2(Vector2(float(love_frame) * cell.x, 0.0), cell), Color.WHITE, false, true)
		return
	var state_key: String = current_animation
	if state_key == "climb":
		state_key = "ladder"
	# External idle matches the F02 setup when present; other special states keep their existing priority.
	if stage_data.number in [2,3,4,5,6,7,8,9] and not art_reference_mode and grounded and not stage_complete and not game_over and hammer_swing_time<=0.0 and hurt_animation_timer<=0.0 and not _ability_pose_locked() and not climbing and not swinging and not ledge_hanging and not ledge_climbing:
		var refined_frame := -1
		match state_key:
			"idle": refined_frame=HeroRefined.idle_frame(animation_time)
			"crouch": refined_frame=HeroRefined.crouch_frame(crouch_amount,is_crouching,crouch_reached_bottom)
			"crawl": refined_frame=AnimCatalog.crawl_frame(crawl_distance)
		if refined_frame>=0 and hero_refined.draw_local(self,state_key,refined_frame,STAND_HEIGHT):
			return
	# Approved atlases share the existing physical transform; never move collision geometry.
	match _approved_motion_state(state_key):
		"idle":
			hero_alert_011.draw_local(self,HeroAlert011.frame_at(animation_time),STAND_HEIGHT)
			return
		"walk":
			hero_walk.draw_local(self,HeroWalk.frame_at(hero_gait_phase),STAND_HEIGHT)
			return
		"run_stop":
			hero_stop_009.draw_local(self,HeroStop009.frame_at(run_stop_timer,RUN_STOP_HOLD),STAND_HEIGHT)
			return
		"run_start":
			hero_start_007.draw_local(self,HeroStart007.frame_at(run_start_timer,RUN_START_HOLD),STAND_HEIGHT)
			return
		"run":
			hero_run_006.draw_local(self,HeroRun006.frame_at(hero_gait_phase),STAND_HEIGHT)
			return
		"jump":
			hero_jump_005.draw_local(self,HeroJump005.frame_at(state_key,air_time,vertical_speed,landing_timer,LAND_DURATION),STAND_HEIGHT)
			return
	# Existing transform already includes camera, facing and nano scale.
	# Do not intercept any special ability, combat, aerial or traversal pose.
	if HeroMotion.enabled(stage_data.number,art_reference_mode) and hero_idle.ready and state_key=="idle" and grounded and hammer_swing_time<=0.0 and hurt_animation_timer<=0.0 and not _ability_pose_locked() and not climbing and not swinging and not ledge_hanging and not ledge_climbing and not stage_complete and not game_over:
		hero_idle.draw_local(self,HeroIdle.gameplay_frame(animation_time))
		return
	if HeroMotion.enabled(stage_data.number,art_reference_mode) and hero_run.ready and state_key=="run" and grounded and hammer_swing_time<=0.0 and hurt_animation_timer<=0.0 and not _ability_pose_locked() and not climbing and not swinging and not ledge_hanging and not ledge_climbing and not stage_complete and not game_over:
		hero_run.draw_local(self,HeroRun.frame_at(hero_gait_phase))
		return
	if HeroMotion.enabled(stage_data.number,art_reference_mode) and hero_walk.ready and state_key=="walk" and grounded and hammer_swing_time<=0.0 and hurt_animation_timer<=0.0 and not _ability_pose_locked() and not climbing and not swinging and not ledge_hanging and not ledge_climbing and not stage_complete and not game_over:
		hero_walk.draw_local(self,HeroWalk.frame_at(hero_gait_phase),STAND_HEIGHT)
		return

	var sprite: Texture2D = null
	var frame: int = 0
	var atlas_frames: int = 8
	var combat_active := not ledge_hanging and not ledge_climbing and not climbing and not swinging and hammer_swing_time > 0.0 and combat_attack_state != "air_attack"
	var dedicated_combo := combat_active and AnimCatalog.is_ground_combo(combat_attack_state) and hero_animation_textures.has(combat_attack_state)
	var using_combat := dedicated_combo or (combat_active and combat_texture != null)

	if dedicated_combo:
		sprite = hero_animation_textures[combat_attack_state] as Texture2D
		var combo_spec := AnimCatalog.chapolin_spec(combat_attack_state)
		atlas_frames = int(combo_spec["atlas_frames"])
		frame = AnimCatalog.combo_frame(combat_attack_state, hammer_swing_time)
	elif using_combat:
		# Mantem o atlas legado para a Marreta e como fallback de seguranca.
		sprite = combat_texture
		atlas_frames = 8
		var attack_progress: float = 1.0 - hammer_swing_time / AnimCatalog.combo_duration(combat_attack_state, HAMMER_SWING_DURATION)
		var pair_start: int = 6 if hammer_tool_swinging else clampi((maxi(1, combat_attack_step) - 1) * 2, 0, 4)
		frame = pair_start + (1 if attack_progress >= 0.48 else 0)
	else:
		var dedicated: Texture2D = hero_animation_textures.get(state_key, null) as Texture2D
		var spec: Dictionary = AnimCatalog.chapolin_spec(state_key)
		if dedicated != null and not spec.is_empty():
			sprite = dedicated
			atlas_frames = maxi(1, int(spec.get("atlas_frames", spec.get("frames", 1))))
			var state_frames: int = maxi(1, int(spec.get("frames", 1)))
			var first_frame: int = int(spec.get("first", 0))
			var local_frame: int = 0
			if state_key == "crawl":
				local_frame = AnimCatalog.crawl_frame(crawl_distance)
			elif state_key == "crouch":
				local_frame = AnimCatalog.crouch_frame(crouch_amount, is_crouching, crouch_reached_bottom, crouch_hold_time)
			elif state_key == "get_up":
				local_frame = AnimCatalog.get_up_frame(get_up_elapsed)
			elif state_key == "death":
				local_frame = AnimCatalog.defeat_frame(animation_time)
			elif state_key == "knockback":
				local_frame = AnimCatalog.throw_frame(hurt_animation_timer)
			elif state_key == "hurt":
				local_frame = AnimCatalog.hurt_frame(hurt_animation_timer)
			elif state_key == "eat_sandwich":
				local_frame = AnimCatalog.sandwich_frame(ability_animation_timer)
			elif state_key == "nano_grow":
				local_frame = AnimCatalog.nano_grow_frame(nano_grow_elapsed)
			elif state_key == "nano_shrink":
				local_frame = AnimCatalog.nano_shrink_frame(nano_shrink_elapsed)
			elif state_key == "nano":
				local_frame = AnimCatalog.nano_drink_frame(ability_animation_timer)
			elif state_key == "horn":
				local_frame = AnimCatalog.horn_frame(ability_animation_timer)
			elif state_key == "ledge":
				local_frame = AnimCatalog.ledge_hang_frame(animation_time)
			elif state_key == "ledge_climb":
				local_frame = AnimCatalog.ledge_climb_frame(ledge_climb_elapsed)
			elif state_key == "rope":
				local_frame = AnimCatalog.rope_frame(rope_angle, rope_angular_velocity, ROPE_MAX_ANGLE)
			elif state_key == "ladder":
				local_frame = AnimCatalog.ladder_frame(ladder_cycle_phase)
			elif state_key == "ladder_enter":
				local_frame = AnimCatalog.ladder_enter_frame(ladder_enter_count, ladder_enter_elapsed)
			elif state_key == "ladder_exit":
				local_frame = AnimCatalog.ladder_exit_frame(ladder_exit_first, ladder_exit_elapsed)
			elif state_key == "push":
				local_frame = AnimCatalog.push_frame(animation_time)
			elif state_key == "run_start":
				local_frame = AnimCatalog.frame_at(spec, RUN_START_HOLD - run_start_timer, RUN_START_HOLD) - first_frame
			elif state_key == "run_stop":
				local_frame = AnimCatalog.frame_at(spec, RUN_STOP_HOLD - run_stop_timer, RUN_STOP_HOLD) - first_frame
			elif state_key == "fall":
				local_frame = AnimCatalog.fall_frame(animation_time)
			elif state_key == "land_approach":
				local_frame = AnimCatalog.landing_approach_frame(_landing_approach_distance())
			elif state_key == "land":
				local_frame = AnimCatalog.frame_at(spec, LAND_DURATION - landing_timer, LAND_DURATION) - first_frame
			elif state_key == "jump":
				if air_time < 0.07:
					local_frame = 1
				elif vertical_speed < -180.0:
					local_frame = 2
				elif vertical_speed < -50.0:
					local_frame = 3
				elif vertical_speed < 80.0:
					local_frame = 4
				else:
					local_frame = 5
			else:
				var duration := 0.0
				match state_key:
					"air_attack": duration = HAMMER_SWING_DURATION
					"ledge_climb": duration = LEDGE_CLIMB_SECONDS
				local_frame = AnimCatalog.frame_at(spec, animation_time, duration) - first_frame
			frame = clampi(first_frame + local_frame, first_frame, mini(atlas_frames - 1, first_frame + state_frames - 1))

	# Enquanto a arte especifica ainda nao existe, use somente poses oficiais
	# ja aprovadas; nunca desenhe boneco generico ou placeholder de depuracao.
	if sprite == null:
		match state_key:
			"walk", "push":
				sprite = walk_texture if walk_texture != null else idle_texture
				atlas_frames = 8
				frame = int(floor(animation_time * WALK_FPS)) % 8
			"run", "run_start":
				sprite = run_texture if run_texture != null else idle_texture
				atlas_frames = 8
				frame = int(floor(animation_time * RUN_FPS)) % 8
			"run_stop":
				sprite = run_texture if run_texture != null else idle_texture
				atlas_frames = 8
				frame = 7
			"jump":
				sprite = jump_texture if jump_texture != null else idle_texture
				atlas_frames = 8
				if air_time < 0.07:
					frame = 1
				elif vertical_speed < -180.0:
					frame = 2
				elif vertical_speed < -50.0:
					frame = 3
				elif vertical_speed < 80.0:
					frame = 4
				else:
					frame = 5
			"fall":
				sprite = jump_texture if jump_texture != null else idle_texture
				atlas_frames = 8
				frame = 5
			"land":
				sprite = jump_texture if jump_texture != null else idle_texture
				atlas_frames = 8
				frame = 6 if landing_timer > 0.08 else 7
			"crouch":
				sprite = jump_texture if jump_texture != null else idle_texture
				atlas_frames = 8
				frame = 1
			"rope", "ladder", "ledge":
				sprite = jump_texture if jump_texture != null else idle_texture
				atlas_frames = 8
				frame = 3
			"ledge_climb":
				sprite = jump_texture if jump_texture != null else idle_texture
				atlas_frames = 8
				frame = 2
			"air_attack":
				sprite = jump_texture if jump_texture != null else idle_texture
				atlas_frames = 8
				frame = 4
			"hurt":
				sprite = jump_texture if jump_texture != null else idle_texture
				atlas_frames = 8
				frame = 4
			_:
				sprite = idle_texture
				atlas_frames = 8
				frame = int(floor(animation_time * IDLE_FPS)) % 8

	if sprite == null:
		return
	var frame_size := Vector2(float(sprite.get_width()) / float(atlas_frames), float(sprite.get_height()))
	var region := Rect2(float(frame) * frame_size.x, 0.0, frame_size.x, frame_size.y)
	var drawn_height: float = STAND_HEIGHT
	var drawn_width := frame_size.x * drawn_height / maxf(1.0, frame_size.y)
	var dest := Rect2(-drawn_width / 2.0, -drawn_height, drawn_width, drawn_height)
	if state_key == "crawl" and hero_animation_textures.has("crawl"):
		dest = Rect2(-AnimCatalog.CRAWL_ANCHOR, frame_size)
	if state_key == "get_up" and hero_animation_textures.has("get_up"):
		dest = Rect2(-AnimCatalog.GET_UP_ANCHOR, frame_size)
	if state_key == "death" and hero_animation_textures.has("death"):
		dest = Rect2(-AnimCatalog.DEFEAT_ANCHOR, frame_size)
	if state_key == "eat_sandwich" and hero_animation_textures.has("eat_sandwich"):
		dest = Rect2(-AnimCatalog.SANDWICH_ANCHOR, frame_size)
	if state_key == "knockback" and hero_animation_textures.has("knockback"):
		dest = Rect2(-AnimCatalog.THROW_ANCHOR, frame_size)
	if state_key == "hurt" and hero_animation_textures.has("hurt"):
		dest = Rect2(-AnimCatalog.HURT_ANCHOR, frame_size)
	if state_key == "nano_grow" and hero_animation_textures.has("nano_grow"):
		dest = Rect2(-AnimCatalog.NANO_GROW_ANCHOR, frame_size)
	if state_key == "nano_shrink" and hero_animation_textures.has("nano_shrink"):
		dest = Rect2(-AnimCatalog.NANO_SHRINK_ANCHOR, frame_size)
	if state_key == "nano" and hero_animation_textures.has("nano"):
		dest = Rect2(-AnimCatalog.NANO_DRINK_ANCHOR, frame_size)
	if state_key == "horn" and hero_animation_textures.has("horn"):
		dest = Rect2(-AnimCatalog.HORN_ANCHOR, frame_size)
	if ledge_hanging and state_key == "ledge" and hero_animation_textures.has("ledge"):
		dest = AnimCatalog.ledge_hang_rect(frame_size)
	if ledge_climbing and state_key == "ledge_climb" and hero_animation_textures.has("ledge_climb"):
		dest = AnimCatalog.ledge_climb_rect(frame_size)
	if dedicated_combo:
		# Pes alinhados ao mesmo eixo, espelhado junto com a direcao do golpe.
		dest.position.x = -AnimCatalog.COMBO_FOOT_ANCHOR_X * drawn_height / frame_size.y
	if climbing and state_key == "ladder_enter" and hero_animation_textures.has("ladder_enter"):
		dest = Rect2(-AnimCatalog.LADDER_ENTER_ANCHOR, frame_size)
	if climbing and state_key == "ladder_exit" and hero_animation_textures.has("ladder_exit"):
		# Atlas com escala corporal fixa e origem na borda, nao nos pes.
		dest = Rect2(-AnimCatalog.LADDER_EXIT_ANCHOR, frame_size)
	if swinging and state_key == "rope" and hero_animation_textures.has("rope"):
		dest.position = -AnimCatalog.rope_grip_offset(frame_size, dest.size)
	if state_key == "push" and not using_combat and hero_animation_textures.has("push"):
		# Ancora horizontal das palmas no atlas; os pes mantem a altura real.
		# O espelhamento do personagem tambem espelha o ponto de contato.
		dest.position.x = _hero_collision_half_width() - 67.0 * drawn_height / frame_size.y
	if HeroMotion.enabled(stage_data.number,art_reference_mode) and not using_combat and HeroMotion.matches(state_key,frame_size,atlas_frames):
		if HeroMotion.gait(state_key):
			frame=HeroMotion.frame(hero_gait_phase)
			region.position.x=float(frame)*frame_size.x
		dest.position+=HeroMotion.offset(state_key,frame,frame_size,drawn_height)
	elif (state_key == "run" or (state_key == "run_stop" and not hero_animation_textures.has("run_stop")) or (state_key == "run_start" and not hero_animation_textures.has("run_start"))) and not using_combat:
		dest.position.y += 4.0
	draw_texture_rect_region(sprite, dest, region, Color.WHITE, false, true)

func _draw_audio_settings() -> void:
	draw_rect(Rect2(0,0,640,360),Color(0.025,0.035,0.07,0.91))
	draw_rect(Rect2(88,44,464,266),Color("#3a303e"))
	draw_rect(Rect2(94,50,452,254),Color("#1c2234"))
	draw_rect(Rect2(94,50,452,3),Color("#c99b65"))
	var font := ThemeDB.fallback_font
	draw_string(font,Vector2(120,83),"AUDIO",HORIZONTAL_ALIGNMENT_LEFT,-1,24,Color("#f5d5a7"))
	draw_rect(SOUND_TOGGLE_RECT,Color("#3c645b") if sound_enabled else Color("#514453"))
	draw_string(font,Vector2(431,87),"SOM LIGADO" if sound_enabled else "SOM MUDO",HORIZONTAL_ALIGNMENT_LEFT,-1,12,Color("#f1e4d2"))
	for i in range(AudioDirector.LEVEL_KEYS.size()):
		var key: String = AudioDirector.LEVEL_KEYS[i]
		var y: float = 121.0+float(i)*43.0
		var level: float = float(audio_director.levels[key])
		draw_string(font,Vector2(120,y+16),["MUSICA","AMBIENTE","EFEITOS"][i],HORIZONTAL_ALIGNMENT_LEFT,-1,13,Color("#f1e4d2"))
		draw_rect(Rect2(245,y+5,240,12),Color("#554c58"))
		draw_rect(Rect2(245,y+5,240*level,12),Color("#c99b65"))
		draw_rect(Rect2(245+240*level-4,y,8,22),Color("#f5d5a7"))
		draw_string(font,Vector2(493,y+16),"%d%%" % roundi(level*100.0),HORIZONTAL_ALIGNMENT_LEFT,-1,11,Color("#f5d5a7"))
	draw_rect(Rect2(140,251,166,43),Color("#427a65"))
	draw_string(font,Vector2(196,278),"VOLTAR",HORIZONTAL_ALIGNMENT_LEFT,-1,16,Color("#f8eedf"))
	draw_string(font,Vector2(332,275),"TOQUE NAS BARRAS",HORIZONTAL_ALIGNMENT_LEFT,-1,10,Color("#bfb0ac"))

func _draw_pause_inventory() -> void:
	if audio_settings_open:
		_draw_audio_settings()
		return
	# Inventario na mesma linguagem do HUD: painel editorial limpo e legivel.
	# Hitboxes dos botoes continuar e reiniciar permanecem inalteradas.
	draw_rect(Rect2(0.0, 0.0, 640.0, 360.0), Color(0.025, 0.035, 0.07, 0.87))
	draw_rect(Rect2(88.0, 44.0, 464.0, 266.0), Color("#3a303e"))
	draw_rect(Rect2(94.0, 50.0, 452.0, 254.0), Color("#1c2234"))
	draw_rect(Rect2(94.0, 50.0, 452.0, 3.0), Color("#c99b65"))
	draw_string(ThemeDB.fallback_font, Vector2(119.0, 85.0), "JOGO PAUSADO", HORIZONTAL_ALIGNMENT_LEFT, -1, 24, Color("#f5d5a7"))
	draw_string(ThemeDB.fallback_font, Vector2(120.0, 105.0), "INVENTARIO E PROGRESSO", HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color("#bfb0ac"))
	draw_rect(SOUND_TOGGLE_RECT, Color("#3c645b"))
	draw_rect(Rect2(424.0, 69.0, 105.0, 28.0), Color("#293a41"))
	draw_string(ThemeDB.fallback_font, Vector2(445.0, 89.0), "AUDIO", HORIZONTAL_ALIGNMENT_LEFT, -1, 13, Color("#c9ebd4"))
	draw_line(Vector2(118.0, 113.0), Vector2(522.0, 113.0), Color("#564654"), 1.5)
	draw_line(Vector2(319.0, 127.0), Vector2(319.0, 234.0), Color("#564654"), 1.0)
	draw_string(ThemeDB.fallback_font, Vector2(121.0, 138.0), "EQUIPAMENTOS", HORIZONTAL_ALIGNMENT_LEFT, -1, 13, Color("#e1af79"))
	draw_string(ThemeDB.fallback_font, Vector2(341.0, 138.0), "PROGRESSO", HORIZONTAL_ALIGNMENT_LEFT, -1, 13, Color("#e1af79"))
	# Mesmo atlas de icones do gameplay, para continuidade visual.
	if _hud_v3_ready():
		_draw_hud_v3_icon(Vector2(109.0, 157.0), 9, 20.0, 1.0 if hammer_unlocked else 0.38)
		_draw_hud_v3_icon(Vector2(109.0, 185.0), 10, 20.0, 1.0 if horn_unlocked else 0.38)
		_draw_hud_v3_icon(Vector2(109.0, 213.0), 11, 20.0, 1.0 if nano_unlocked else 0.38)
		_draw_hud_v3_icon(Vector2(329.0, 158.0), 4, 20.0)
		_draw_hud_v3_icon(Vector2(329.0, 183.0), 5, 20.0, 0.75)
		_draw_hud_v3_icon(Vector2(329.0, 208.0), 3, 20.0)
	else:
		_draw_hud_icon(Vector2(109.0, 157.0), "hammer", 17.0, 1.0 if hammer_unlocked else 0.38)
		_draw_hud_icon(Vector2(109.0, 185.0), "horn", 17.0, 1.0 if horn_unlocked else 0.38)
		_draw_hud_icon(Vector2(109.0, 213.0), "nano", 17.0, 1.0 if nano_unlocked else 0.38)
		_draw_hud_icon(Vector2(329.0, 158.0), "medal", 19.0)
		_draw_hud_icon(Vector2(329.0, 183.0), "medal", 17.0, 0.72)
		_draw_hud_icon(Vector2(329.0, 208.0), "hero", 18.0)
	var normal_color := Color("#f1e4d2")
	var collected_color := Color("#a9d8b4") if hammer_unlocked else Color("#9a8b98")
	draw_string(ThemeDB.fallback_font, Vector2(121.0, 166.0), "MARRETA", HORIZONTAL_ALIGNMENT_LEFT, -1, 14, normal_color)
	draw_string(ThemeDB.fallback_font, Vector2(255.0, 166.0), "OK" if hammer_unlocked else "--", HORIZONTAL_ALIGNMENT_LEFT, -1, 12, collected_color)
	draw_string(ThemeDB.fallback_font, Vector2(121.0, 194.0), "CORNETA", HORIZONTAL_ALIGNMENT_LEFT, -1, 14, normal_color)
	draw_string(ThemeDB.fallback_font, Vector2(244.0, 194.0), "%d CARGAS" % horn_charges, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color("#add8df") if horn_unlocked else Color("#9a8b98"))
	draw_string(ThemeDB.fallback_font, Vector2(121.0, 222.0), "NANICOLINA", HORIZONTAL_ALIGNMENT_LEFT, -1, 14, normal_color)
	draw_string(ThemeDB.fallback_font, Vector2(248.0, 222.0), "%d USOS" % nano_charges, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color("#b8dcb2") if nano_unlocked else Color("#9a8b98"))

	draw_string(ThemeDB.fallback_font, Vector2(341.0, 165.0), "MEDALHAS", HORIZONTAL_ALIGNMENT_LEFT, -1, 13, normal_color)
	draw_string(ThemeDB.fallback_font, Vector2(467.0, 165.0), "%d/%d" % [medal_count, medals.size()], HORIZONTAL_ALIGNMENT_LEFT, -1, 13, Color("#efd18f"))
	draw_string(ThemeDB.fallback_font, Vector2(341.0, 189.0), "SEGREDOS", HORIZONTAL_ALIGNMENT_LEFT, -1, 13, normal_color)
	draw_string(ThemeDB.fallback_font, Vector2(467.0, 189.0), "%d/%d" % [secret_count, secret_rewards.size()], HORIZONTAL_ALIGNMENT_LEFT, -1, 13, Color("#efd18f"))
	draw_string(ThemeDB.fallback_font, Vector2(341.0, 213.0), "VIDAS", HORIZONTAL_ALIGNMENT_LEFT, -1, 13, normal_color)
	draw_string(ThemeDB.fallback_font, Vector2(480.0, 213.0), "%d" % lives, HORIZONTAL_ALIGNMENT_LEFT, -1, 13, Color("#f0dcb9"))
	draw_string(ThemeDB.fallback_font, Vector2(341.0, 237.0), "CHECKPOINT " + ("SALVO" if checkpoint_active else "INICIAL"), HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color("#a4d5b0") if checkpoint_active else Color("#c7b6b5"))

	draw_rect(Rect2(140.0, 251.0, 166.0, 43.0), Color("#365e56"))
	draw_rect(Rect2(144.0, 255.0, 158.0, 35.0), Color("#427a65"))
	draw_rect(Rect2(332.0, 251.0, 166.0, 43.0), Color("#755149"))
	draw_rect(Rect2(336.0, 255.0, 158.0, 35.0), Color("#945e50"))
	draw_string(ThemeDB.fallback_font, Vector2(178.0, 279.0), "CONTINUAR", HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color("#f8eedf"))
	draw_string(ThemeDB.fallback_font, Vector2(355.0, 279.0), "REINICIAR FASE", HORIZONTAL_ALIGNMENT_LEFT, -1, 15, Color("#f8eedf"))
	draw_string(ThemeDB.fallback_font, Vector2(385.0, 302.0), "R2 | " + installed_build, HORIZONTAL_ALIGNMENT_LEFT, -1, 9, Color("#ab9ca4"))
	if test_run:
		draw_rect(TEST_EXIT_RECT,Color("#755149"))
		draw_string(ThemeDB.fallback_font,TEST_EXIT_RECT.position+Vector2(0,25),"VOLTAR À SELEÇÃO DE FASES",HORIZONTAL_ALIGNMENT_CENTER,TEST_EXIT_RECT.size.x,13,Color.WHITE)

func _draw_turning_valve(base:Vector2,tex:Texture2D,active:bool,diameter:int,center:Vector2) -> void:
	if tex==null:
		return
	var origin:=base-Vector2(28,62)
	var wheel_rect:=Rect2(center-Vector2.ONE*diameter/2.0,Vector2.ONE*diameter)
	var shaft_y:=wheel_rect.end.y
	var shaft:=Rect2(0,shaft_y,tex.get_width(),tex.get_height()-shaft_y)
	var tint:=Color("#b3d6ac") if active else Color.WHITE
	draw_texture_rect_region(tex,Rect2(origin+shaft.position,shaft.size),shaft,tint)
	var turn:=AnimCatalog.valve_turn_angle(ability_animation_timer)*float(facing)
	_world_draw_transform(origin+center-Vector2(camera_x,0)+_camera_shake_offset(),turn,Vector2.ONE)
	draw_texture_rect_region(tex,Rect2(-wheel_rect.size/2.0,wheel_rect.size),wheel_rect,tint)
	_world_draw_transform(Vector2(-camera_x,0)+_camera_shake_offset(),0.0,Vector2.ONE)

func _draw_lever(index: int) -> void:
	var lever: Vector3 = lever_points[index]
	var base := Vector2(lever.x, lever.y)
	var activated: bool = lever_states[index]
	var rotating:=ability_animation_state=="valve_turn" and ability_animation_timer>0.0 and valve_turn_index==index
	if stage_data.number==9:
		f09_art.station(self,base,index,activated,Vector2(camera_x,camera_y),not rotating)
		if rotating:
			_draw_turning_valve(base,f09_art.textures.get("valve"),activated,42,Vector2(27,27))
		return
	if stage_data.number==8:
		f08_art.station(self,base,index,activated,Vector2(camera_x,camera_y),not rotating)
		if rotating:
			_draw_turning_valve(base,f08_art.textures.get("valve"),activated,36,Vector2(28,24))
		return
	if stage_data.number==7:
		f07_art.station(self,base,index,activated,Vector2(camera_x,camera_y))
		return
	if stage_data.number==6:
		f06_art.station(self,base,index,activated,Vector2(camera_x,camera_y))
		return
	if stage_data.number==5:
		f05_art.piece(self,"alavanca_dir" if activated else "alavanca_esq",Rect2(base-Vector2(20,38),Vector2(40,38)))
		return
	if stage_data.number==4:
		f04_art.piece(self,"alavanca_direita" if activated else "alavanca_esquerda",Rect2(base-Vector2(22,40),Vector2(44,40)))
		return
	if stage_data.number==2:
		if not _studio_visible(base.x-35,70):
			return
		if index>=2:
			var color: Color = Color("#89cf92") if activated else Color("#efbd66")
			draw_rect(Rect2(base.x-22,base.y-6,44,6),Color("#473846"))
			draw_rect(Rect2(base.x-18,base.y-5,36,3),color)
			draw_circle(base+Vector2(0,-37),10,Color(color.r,color.g,color.b,0.24))
			draw_circle(base+Vector2(0,-37),5,color)
			draw_string(ThemeDB.fallback_font,base+Vector2(-25,-48),"LUZ %d" % (index-1),HORIZONTAL_ALIGNMENT_CENTER,50,10,color)
			return
		var name: String = "ACESSO" if index==0 else "PROJETOR"
		draw_string(ThemeDB.fallback_font,base+Vector2(-38,-57),name,HORIZONTAL_ALIGNMENT_CENTER,76,10,Color("#efc894"))
		if f02_art.cinematic_ready and f02_art.piece(self,"cin_lever",Rect2(base-Vector2(20,48),Vector2(40,48)),Color(0.8,1.0,0.8) if activated else Color.WHITE):
			return
	# Pedestal de metal da cenografia e cabo colorido.
	draw_rect(Rect2(base.x - 12.0, base.y - 6.0, 24.0, 6.0), Color("#49353b"))
	draw_rect(Rect2(base.x - 8.0, base.y - 27.0, 16.0, 22.0), Color("#776269"))
	draw_rect(Rect2(base.x - 5.0, base.y - 24.0, 10.0, 15.0), Color("#b2a29b"))
	var handle_direction: float = 1.0 if activated else -1.0
	draw_line(base + Vector2(0.0, -24.0), base + Vector2(handle_direction * 14.0, -43.0), Color("#c2a58a"), 4.0)
	draw_circle(base + Vector2(handle_direction * 14.0, -43.0), 6.0, Color("#70ba7c") if activated else Color("#e3a960"))
	# A alavanca usa luz de estado; HUD contextual continua exibindo USAR.
	var status_color := Color("#7fc38d") if activated else Color("#d6aa75")
	draw_circle(base + Vector2(0.0, -16.0), 5.0, Color(status_color.r, status_color.g, status_color.b, 0.16))
	draw_circle(base + Vector2(0.0, -16.0), 3.0, status_color)
	draw_rect(Rect2(base.x - 6.0, base.y - 7.0, 2.0, 2.0), Color("#d1b69a"))
	draw_rect(Rect2(base.x + 4.0, base.y - 7.0, 2.0, 2.0), Color("#d1b69a"))

func _draw_lever_gate() -> void:
	var gate: Rect2 = lever_gate
	var opened: bool = _lever_gate_open()
	if stage_data.number==9:
		f09_art.gate(self,gate,opened,Vector2(camera_x,camera_y),"PÁTIO" if opened else "TELHADO PRIMEIRO")
		return
	if stage_data.number==8:
		f08_art.door(self,gate,opened,Vector2(camera_x,camera_y))
		return
	if stage_data.number==7:
		f07_art.partition(self,gate,opened,Vector2(camera_x,camera_y))
		f07_art.partition(self,F07.rescue_gate(),f07_has_key,Vector2(camera_x,camera_y),true)
		return
	if stage_data.number==6:
		if _studio_visible(gate.position.x,gate.size.x):
			f06_art.piece(self,"portao_aberto" if opened else "portao_fechado",gate)
		return
	if stage_data.number==5:
		f05_art.piece(self,"portao_aberto" if opened else "portao_fechado",gate)
		return
	if stage_data.number==4:
		f04_art.piece(self,"passagem_aberta" if opened else "passagem_fechada",gate)
		return
	# Estrutura permanece visivel mesmo apos abrir.
	draw_rect(Rect2(gate.position.x - 4.0, gate.position.y - 5.0, gate.size.x + 8.0, gate.size.y + 5.0), Color("#493a42"), false, 3.0)
	if opened:
		draw_rect(Rect2(gate.position.x + 4.0, gate.position.y - 4.0, gate.size.x - 8.0, 6.0), Color("#82be92"))
	else:
		draw_rect(gate, Color("#534850"))
		draw_rect(Rect2(gate.position.x + 4.0, gate.position.y, gate.size.x - 8.0, gate.size.y), Color("#b27f60"))
		for i in range(6):
			var y: float = gate.position.y + 15.0 + float(i) * 24.0
			draw_line(Vector2(gate.position.x + 1.0, y), Vector2(gate.end.x - 1.0, y), Color("#e3bf8c"), 3.0)

func _draw_moving_platform(platform: Rect2, spec: Dictionary, powered: bool, machine_index: int=-1) -> void:
	if stage_data.number in [3,4,5,6,7,8,9]:
		if _studio_visible(float(spec["min_x"])-50,float(spec["max_x"])-float(spec["min_x"])+platform.size.x+100):
			_theatre_art().machine(self,platform,spec,Vector2(camera_x,camera_y),machine_index>=0 and f02_machine_held[machine_index])
		return
	if stage_data.number==2:
		var machine_clock := hazard_clock
		var held: bool=machine_index>=0 and machine_index<f02_machine_held.size() and f02_machine_held[machine_index]
		if machine_index>=0 and machine_index<f02_machine_delay.size():
			machine_clock=maxf(0.0,hazard_clock-f02_machine_delay[machine_index])
		if _studio_visible(float(spec["min_x"])-40.0,float(spec["max_x"])-float(spec["min_x"])+platform.size.x+80.0):
			F02Premium.draw_dock(self,platform,spec,scene_ambience_clock)
			if art_reference_mode and art_reference.ready:
				art_reference.draw_machine(self,platform,spec)
			elif not art_reference_mode and f02_master.ready:
				f02_master.machine(self,platform,spec,machine_clock,camera_x,camera_y,held)
			else:
				F02Motion.draw_machine(self,platform,spec,f02_art,machine_clock,held)
			if not art_reference_mode:
				F02LiveArt.draw_machine_detail(self,platform,spec,machine_clock,f02_master.ready,held)
			else:
				F02Details.machine_glint(self,platform,scene_ambience_clock)
		return
	# Trilho de estúdio com uma plataforma deslizante de madeira e ferro.
	var min_center: float = float(spec["min_x"]) + platform.size.x * 0.5
	var max_center: float = float(spec["max_x"]) + platform.size.x * 0.5
	var rail_y: float = platform.position.y - 29.0
	draw_line(Vector2(min_center, rail_y), Vector2(max_center, rail_y), Color("#4a4145"), 5.0)
	draw_line(Vector2(min_center, rail_y - 2.0), Vector2(max_center, rail_y - 2.0), Color("#b9a082"), 2.0)
	var center_x: float = platform.position.x + platform.size.x * 0.5
	draw_line(Vector2(center_x, rail_y), Vector2(center_x, platform.position.y), Color("#b9a082"), 3.0)
	draw_rect(platform, Color("#443841"))
	draw_rect(Rect2(platform.position.x + 3.0, platform.position.y + 2.0, platform.size.x - 6.0, platform.size.y - 5.0), Color("#ad7a58"))
	draw_line(platform.position + Vector2(3.0, 2.0), Vector2(platform.end.x - 3.0, platform.position.y + 2.0), Color("#e5bf8b"), 2.0)
	for i in range(3):
		var bolt_x: float = platform.position.x + 10.0 + float(i) * (platform.size.x - 20.0) / 2.0
		draw_circle(Vector2(bolt_x, platform.position.y + 8.0), 1.5, Color("#564449"))
	if stage_data.number==2 and f02_art.draw_moving(self,platform):
		pass
	elif premium_rebuild.ready:
		premium_rebuild.draw_surface(self, platform, false, camera_x, SCREEN_WIDTH)
	else:
		PremiumTiles.draw_moving_deck(self, platform)
	FinalEnvironment.draw_metal_rim(self, platform)
	# Luz informa de imediato se a plataforma esta ligada ou aguardando alavanca.
	draw_circle(Vector2(center_x, rail_y), 5.0, Color("#7ac88f") if powered else Color("#c77b68"))


func _draw_ledge_grip() -> void:
	# Marcador discreto do ponto onde as maos seguram o canto.
	draw_circle(ledge_edge, 4.0, Color("#f3d5a4"))
	draw_line(ledge_edge + Vector2(-6.0, 0.0), ledge_edge + Vector2(6.0, 0.0), Color("#f3d5a4"), 2.0)

func _draw_health_hud() -> void:
	# Coracoes e contador compactos no setor de resistencia da barra.
	for i in range(MAX_HEALTH):
		var x: float = 353.0 + float(i) * 25.0
		var y: float = 5.0
		var fill: Color = Color("#f15f66") if i < health else Color("#443745")
		draw_colored_polygon(PackedVector2Array([
			Vector2(x, y + 6.0), Vector2(x + 3.0, y + 2.0),
			Vector2(x + 7.0, y + 2.0), Vector2(x + 10.0, y + 5.0),
			Vector2(x + 13.0, y + 2.0), Vector2(x + 17.0, y + 2.0),
			Vector2(x + 20.0, y + 6.0), Vector2(x + 20.0, y + 11.0),
			Vector2(x + 10.0, y + 21.0), Vector2(x, y + 11.0)
		]), fill)
		if i < health:
			draw_line(Vector2(x + 4.0, y + 5.0), Vector2(x + 8.0, y + 4.0), Color("#ffbdb5"), 1.0)
	draw_string(ThemeDB.fallback_font, Vector2(359.0, 40.0), "VIDAS x%02d" % lives, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color("#f3e0c9"))

func _draw_game_over() -> void:
	draw_rect(Rect2(0.0, 0.0, 640.0, 360.0), Color(0.07, 0.06, 0.10, 0.87))
	draw_rect(Rect2(112.0, 95.0, 416.0, 180.0), Color("#372c38"))
	draw_rect(Rect2(120.0, 103.0, 400.0, 164.0), Color("#65454b"))
	draw_string(ThemeDB.fallback_font, Vector2(196.0, 150.0), "FIM DE JOGO", HORIZONTAL_ALIGNMENT_LEFT, -1, 29, Color("#f1d09b"))
	draw_string(ThemeDB.fallback_font, Vector2(174.0, 190.0), "O CHAPOLIN TENTA NOVAMENTE!", HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color("#f4e5cc"))
	draw_string(ThemeDB.fallback_font, Vector2(206.0, 230.0), "APERTE PULO PARA REINICIAR", HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color("#f4d8b0"))
	# Coincide com a area real do botao PULO no celular.
	draw_rect(Rect2(509.0, 298.0, 120.0, 51.0), Color("#b78351"))
	draw_rect(Rect2(514.0, 302.0, 110.0, 43.0), Color("#634b40"))
	draw_string(ThemeDB.fallback_font, Vector2(519.0, 329.0), "REINICIAR", HORIZONTAL_ALIGNMENT_LEFT, -1, 17, Color.WHITE)
	if test_run:
		draw_rect(Rect2(12,298,128,51),Color("#554958"))
		draw_string(ThemeDB.fallback_font,Vector2(12,329),"FASES",HORIZONTAL_ALIGNMENT_CENTER,128,16,Color.WHITE)

func _hud_icon_index(kind: String) -> int:
	match kind:
		"hero":
			return 0
		"hammer":
			return 1
		"horn":
			return 2
		"jump":
			return 3
		"nano":
			return 4
		"lever":
			return 5
		"medal":
			return 6
		"pause":
			return 7
	return -1

func _draw_hud_icon(center: Vector2, kind: String, size: float, opacity: float = 1.0) -> void:
	var index: int = _hud_icon_index(kind)
	if index >= 0 and hud_icons != null:
		var dest: Rect2 = Rect2(center - Vector2(size, size) * 0.5, Vector2(size, size))
		var source: Rect2 = Rect2(float(index) * 48.0, 0.0, 48.0, 48.0)
		draw_texture_rect_region(hud_icons, dest, source, Color(1.0, 1.0, 1.0, opacity))
		return
	# Fallback garantido: vetor legivel mesmo sem importar o atlas SVG.
	var color: Color = Color(1.0, 0.91, 0.74, opacity)
	match kind:
		"hammer":
			draw_line(center + Vector2(-8.0, 10.0), center + Vector2(5.0, -9.0), color, 4.0)
			draw_line(center + Vector2(-2.0, -12.0), center + Vector2(11.0, -2.0), color, 8.0)
		"horn":
			draw_line(center + Vector2(-11.0, 0.0), center + Vector2(-2.0, 0.0), color, 4.0)
			draw_colored_polygon(PackedVector2Array([center + Vector2(-2.0, -5.0), center + Vector2(11.0, -12.0), center + Vector2(11.0, 10.0), center + Vector2(-2.0, 5.0)]), color)
		"jump":
			draw_line(center + Vector2(-10.0, 4.0), center + Vector2(0.0, -9.0), color, 5.0)
			draw_line(center + Vector2(0.0, -9.0), center + Vector2(10.0, 4.0), color, 5.0)
		"nano":
			draw_rect(Rect2(center.x - 6.0, center.y - 9.0, 12.0, 19.0), color)
			draw_rect(Rect2(center.x - 3.0, center.y - 5.0, 6.0, 8.0), Color("#4b9d84"))
		"attack":
			draw_rect(Rect2(center-Vector2(7,7),Vector2(14,12)),color)
			draw_rect(Rect2(center+Vector2(-4,5),Vector2(8,5)),color)
			for offset in [-4,0,4]:
				draw_rect(Rect2(center+Vector2(offset,-10),Vector2(3,5)),color)
		"lever":
			draw_line(center + Vector2(-9.0, 7.0), center + Vector2(9.0, 7.0), color, 3.0)
			draw_line(center + Vector2(-1.0, 7.0), center + Vector2(7.0, -10.0), color, 4.0)
			draw_circle(center + Vector2(7.0, -10.0), 4.0, Color("#e9b16d"))
		"medal":
			draw_circle(center, size * 0.42, Color("#c59759"))
			draw_circle(center, size * 0.33, Color("#f4da94"))
		"pause":
			draw_rect(Rect2(center.x - 8.0, center.y - 11.0, 6.0, 22.0), color)
			draw_rect(Rect2(center.x + 2.0, center.y - 11.0, 6.0, 22.0), color)
		_:
			draw_circle(center, size * 0.33, color)

func _draw_hud_action(center: Vector2, radius: float, kind: String, label: String, available: bool, accent: Color, recharge: float = 0.0) -> void:
	# Botoes profissionais de dois materiais: aro metalico + miolo translúcido.
	# Toda a area de toque original permanece idêntica.
	var edge_color: Color = accent if available else Color("#6d6d7c")
	draw_circle(center + Vector2(0.0, 2.0), radius + 3.0, Color(0.02, 0.03, 0.07, 0.66))
	draw_circle(center, radius + 1.0, Color(0.40, 0.33, 0.39, 0.70 if available else 0.34))
	draw_circle(center, radius - 2.0, Color(0.095, 0.115, 0.18, 0.87 if available else 0.59))
	draw_arc(center, radius, 0.0, TAU, 40, Color(edge_color.r, edge_color.g, edge_color.b, 0.91 if available else 0.33), 2.0)
	draw_arc(center, radius - 4.5, PI * 1.12, PI * 1.82, 16, Color(1.0, 0.95, 0.77, 0.25 if available else 0.11), 1.0)
	var icon_size: float = 28.0 if radius > 25.0 else (25.0 if radius > 21.0 else 20.0)
	_draw_hud_icon(center + Vector2(0.0, -7.0), kind, icon_size, 1.0 if available else 0.44)
	var small_size: int = 9 if radius > 21.0 else 8
	var label_x: float = center.x - float(label.length()) * float(small_size) * 0.275
	draw_string(ThemeDB.fallback_font, Vector2(label_x, center.y + radius - 6.0), label, HORIZONTAL_ALIGNMENT_LEFT, -1, small_size, Color("#ffeccd") if available else Color("#8d8b95"))
	if recharge > 0.0 and available:
		var progress: float = 1.0 - clampf(recharge, 0.0, 1.0)
		draw_arc(center, radius + 2.0, -PI * 0.5, -PI * 0.5 + TAU * progress, 28, Color("#efdaa5"), 2.3)

func _draw_hud_count(center: Vector2, quantity: int) -> void:
	draw_circle(center, 9.0, Color("#302b3e"))
	draw_arc(center, 9.0, 0.0, TAU, 20, Color("#cfaa75"), 1.3)
	draw_string(ThemeDB.fallback_font, center + Vector2(-3.0 if quantity < 10 else -6.0, 4.0), "%d" % quantity, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color("#fff2d8"))

func _hud_v3_ready() -> bool:
	return hud_v4_bar != null and hud_v4_status_icons != null and hud_v3_icons != null and hud_v3_controls != null

func _draw_hud_v4_status_icon(center: Vector2, index: int, diameter: float, opacity: float = 1.0) -> void:
	# Atlas horizontal: 8 icones de 96x96 pixels, transparentes.
	# Nenhum icone e repetido na textura da moldura.
	if hud_v4_status_icons == null:
		return
	var region := Rect2(float(index) * 96.0, 0.0, 96.0, 96.0)
	var dest := Rect2(center - Vector2.ONE * diameter * 0.5, Vector2.ONE * diameter)
	draw_texture_rect_region(hud_v4_status_icons, dest, region, Color(1.0, 1.0, 1.0, opacity))

func _draw_hud_v3_icon(center: Vector2, index: int, diameter: float, opacity: float = 1.0) -> void:
	# Icones de 112x112 em grade 4x4, todos extraidos da arte aprovada.
	if hud_v3_icons == null:
		return
	var column: int = index % 4
	var row: int = int(floor(float(index) / 4.0))
	var region := Rect2(float(column) * 112.0, float(row) * 112.0, 112.0, 112.0)
	var dest := Rect2(center - Vector2.ONE * diameter * 0.5, Vector2.ONE * diameter)
	draw_texture_rect_region(hud_v3_icons, dest, region, Color(1.0, 1.0, 1.0, opacity))

func _draw_hud_v3_control(center: Vector2, index: int, diameter: float, opacity: float = 1.0) -> void:
	# Joystick, PULO, USAR, CORRER e aneis em grade 3x2 de 136px.
	if hud_v3_controls == null:
		return
	var column: int = index % 3
	var row: int = int(floor(float(index) / 3.0))
	var region := Rect2(float(column) * 136.0, float(row) * 136.0, 136.0, 136.0)
	var dest := Rect2(center - Vector2.ONE * diameter * 0.5, Vector2.ONE * diameter)
	draw_texture_rect_region(hud_v3_controls, dest, region, Color(1.0, 1.0, 1.0, opacity))

func _draw_hud_v3_tool(center: Vector2, icon_index: int, enabled: bool, progress: float = 0.0) -> void:
	# As ferramentas sao menores que os comandos principais e nunca invadem a
	# area do joystick. Mantem todas as habilidades existentes no jogo.
	var alpha: float = 0.88 if enabled else 0.36
	_draw_hud_v3_control(center, 5, 47.0, alpha)
	_draw_hud_v3_icon(center, icon_index, 37.0, 1.0 if enabled else 0.32)
	if progress > 0.0 and enabled:
		draw_arc(center, 24.0, -PI * 0.5, -PI * 0.5 + TAU * (1.0 - clampf(progress, 0.0, 1.0)), 24, Color("#eec98c"), 2.0)

func _hud_v3_moved_crates() -> int:
	# O contador de caixas acompanha deslocamentos reais e salvos.
	var initial: Array[Rect2] = stage_data.crates()
	var moved := 0
	for i in range(mini(initial.size(), crates.size())):
		if absf(crates[i].position.x - initial[i].position.x) > 4.0:
			moved += 1
	return moved

func _draw_controls_v3() -> void:
	# Joystick mais baixo e discreto para liberar leitura do cenario.
	var base: Vector2 = Vector2(82.0, 292.0) if joystick_touch_id == -1 else joystick_origin
	if joystick_touch_id != -1:
		_draw_hud_v3_control(base, 0, 116.0, 0.48)
	if joystick_touch_id != -1:
		var knob: Vector2 = base + joystick_offset
		_draw_hud_v3_control(knob, 1, 41.0, 0.92)

	# Ferramentas ficam em uma faixa secundaria, menores que os comandos
	# principais e sem competir com PULO/ATAQUE.
	if hammer_unlocked:
		_draw_hud_v3_tool(Vector2(357.5, 329.5), 9, true, hammer_cooldown / HAMMER_COOLDOWN)
	if horn_unlocked:
		_draw_hud_v3_tool(Vector2(413.5, 329.5), 10, horn_charges > 0, horn_cooldown / HORN_COOLDOWN)
	if nano_unlocked:
		_draw_hud_v3_tool(Vector2(504.0, 245.5), 11, nano_charges > 0 or _nano_active())
	if horn_unlocked:
		draw_string(ThemeDB.fallback_font, Vector2(427.0, 310.0), "%d" % horn_charges, HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color("#f6dfb6"))
	if nano_unlocked:
		draw_string(ThemeDB.fallback_font, Vector2(519.0, 228.0), "%d" % nano_charges, HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color("#d0e3c1"))
	if _nano_active():
		var fraction: float = clampf(nano_remaining / nano_duration, 0.0, 1.0)
		draw_arc(Vector2(504.0, 245.5), 22.0, -PI * 0.5, -PI * 0.5 + TAU * fraction, 28, Color("#9ff1bb"), 2.2)

	# AÇÃO fica separada do ATAQUE e aparece apenas perto de mecanismos.
	var can_attack:bool=not pause_menu_open and not stage_complete and not game_over and not _ability_pose_locked()
	_draw_hud_v3_control(Vector2(508.0,322.5),3,60.0,0.68 if can_attack else 0.24)
	_draw_context_action_button()
	_draw_hud_v3_control(Vector2(594.0, 318.5), 2, 72.0, 0.88 if jump_touch_id != -1 else 0.64)
	_draw_hud_v3_control(Vector2(590.0, 241.5), 4, 58.0 if run_touch_id != -1 else 54.0, 0.90 if run_touch_id != -1 else 0.48)
	draw_rect(Rect2(480.0, 279.0, 56.0, 15.0), Color(0.10, 0.09, 0.16, 0.68))
	draw_string(ThemeDB.fallback_font, Vector2(486.0, 290.0), "ATAQUE", HORIZONTAL_ALIGNMENT_LEFT, -1, 9, Color("#f6d6a7"))

	_draw_premium_hud_top()

	if save_notice_time > 0.0 and not pause_menu_open:
		draw_rect(Rect2(574.0, 60.0, 54.0, 16.0), Color(0.07, 0.19, 0.14, 0.80))
		draw_string(ThemeDB.fallback_font, Vector2(582.0, 72.0), "SALVO", HORIZONTAL_ALIGNMENT_LEFT, -1, 9, Color("#b3dfb4"))

func _draw_context_action_button() -> void:
	if pause_menu_open or stage_complete or game_over:
		return
	var active:=_context_action_active()
	if not active and not _context_action_available():
		return
	_draw_hud_action(HUD_V3_USE_RECT.get_center(),27.0,"lever","AÇÃO",true,Color("#f6ba63"))
	if active:
		var duration:=AnimCatalog.VALVE_TURN_SECONDS if ability_animation_state=="valve_turn" else AnimCatalog.LEVER_PULL_SECONDS
		if ability_animation_state=="button_press":
			duration=AnimCatalog.button_press_duration(button_press_short)
		draw_arc(HUD_V3_USE_RECT.get_center(),29.0,-PI/2,-PI/2+TAU*(1.0-clampf(ability_animation_timer/duration,0.0,1.0)),32,Color("#fff1b7"),2.0)

func _draw_retro_text(pos: Vector2, value: String, size: int, tint: Color) -> void:
	for offset in [Vector2(-1, 0), Vector2(1, 0), Vector2(0, -1), Vector2(0, 2)]:
		draw_string(ThemeDB.fallback_font, pos + offset, value, HORIZONTAL_ALIGNMENT_LEFT, -1, size, Color("#211521"))
	draw_string(ThemeDB.fallback_font, pos, value, HORIZONTAL_ALIGNMENT_LEFT, -1, size, tint)

func _draw_retro_heart(pos: Vector2, filled: bool, golden: bool) -> void:
	var rows := ["0110110", "1111111", "1111111", "0111110", "0011100", "0001000"]
	var tint := Color("#f6c64d") if golden else Color("#ef4a49")
	if filled and not golden and hurt_animation_timer > 0.0:
		tint = tint.lerp(Color.WHITE, clampf(hurt_animation_timer / HURT_ANIMATION_HOLD, 0.0, 1.0) * 0.55)
	if not filled:
		tint = Color("#58404b")
	for y in range(rows.size()):
		for x in range(7):
			if rows[y].substr(x, 1) == "1":
				var pixel := pos + Vector2(x * 3, y * 3)
				draw_rect(Rect2(pixel - Vector2.ONE, Vector2(5, 5)), Color("#271923"))
	for y in range(rows.size()):
		for x in range(7):
			if rows[y].substr(x, 1) == "1":
				var shade := tint.darkened(0.30) if y >= 4 else tint
				draw_rect(Rect2(pos + Vector2(x * 3, y * 3), Vector2(3, 3)), shade)
	if filled:
		draw_rect(Rect2(pos + Vector2(3, 3), Vector2(3, 3)), tint.lightened(0.55))

func _draw_combat_notice() -> void:
	# HUD em coordenadas da tela: nao se move com o cenario nem com o zoom.
	if title_active or story_active or pause_menu_open or game_over or stage_complete:
		return
	var has_combo := combo_display_timer > 0.0 and combo_step > 0
	var has_caption: bool = float(feedback.combat_caption_life) > 0.0
	if not has_combo and not has_caption:
		return
	var zoom := AnimCatalog.nano_zoom(nano_body_scale, nano_scale)
	var pivot := Vector2(hero_pos.x - camera_x, hero_pos.y - camera_y - STAND_HEIGHT * nano_body_scale * 0.5)
	var offset := AnimCatalog.nano_camera_offset(zoom, pivot, camera_x, stage_data.WORLD_WIDTH, Vector2(SCREEN_WIDTH, 360.0))
	var hero_screen_x := (hero_pos.x - camera_x) * zoom + offset.x
	var anchor := AnimCatalog.combat_notice_anchor(hero_screen_x, SCREEN_WIDTH)
	var tint := Color("#ffe19a") if combo_step < 3 else Color("#ffb765")
	# Sem caixa opaca sobre a cabeca; tipografia retro com contorno.
	if has_combo:
		_draw_retro_text(anchor, "COMBO x%d" % combo_step, 13, tint)
	if has_caption:
		var caption_pos := anchor + Vector2(0.0, 15.0 if has_combo else 0.0)
		_draw_retro_text(caption_pos, String(feedback.combat_caption), 12, Color("#fff0cf"))

func _draw_premium_hud_top() -> void:
	# Retrato, tres pontos de saude e vidas reais no lado esquerdo.
	PremiumHud.draw_piece(self, "portrait", PremiumHud.PORTRAIT)
	for i in range(MAX_HEALTH):
		PremiumHud.draw_piece(self, "heart" if i < health else "empty", PremiumHud.heart_rect(i))
	PremiumHud.draw_piece(self, "plate", PremiumHud.LIFE_RECT)
	_draw_retro_text(Vector2(122.0, 19.0), "x%02d" % lives, 12, Color("#fff0df"))
	# CH representa a recarga real da Marreta, sem inventar energia nova.
	var charge: float = PremiumHud.recharge(hammer_unlocked, hammer_cooldown, HAMMER_COOLDOWN)
	PremiumHud.draw_charge(self, charge)
	# Habilidades disponiveis: atalhos de toque e contadores dinamicos.
	PremiumHud.draw_piece(self, "hammer", PremiumHud.HAMMER_RECT, Color.WHITE if hammer_unlocked else Color(0.56, 0.55, 0.58, 0.80))
	PremiumHud.draw_piece(self, "horn", PremiumHud.HORN_RECT, Color.WHITE if horn_unlocked and horn_charges > 0 else Color(0.56, 0.55, 0.58, 0.80))
	PremiumHud.draw_piece(self, "nano", PremiumHud.NANO_RECT, Color.WHITE if nano_unlocked and (nano_charges > 0 or _nano_active()) else Color(0.56, 0.55, 0.58, 0.80))
	if hammer_unlocked:
		_draw_retro_text(Vector2(187.0, 38.0), "OK" if hammer_cooldown <= 0.0 else "--", 9, Color("#fff0df"))
	if horn_unlocked:
		_draw_retro_text(Vector2(229.0, 38.0), "x%d" % horn_charges, 9, Color("#fff0df"))
	if nano_unlocked:
		_draw_retro_text(Vector2(273.0, 38.0), "x%d" % nano_charges, 9, Color("#fff0df"))
	# Centro livre; medalhas, coracoes dourados, menu e pausa a direita.
	PremiumHud.draw_piece(self, "plate", PremiumHud.MEDAL_RECT)
	_draw_hud_v4_status_icon(Vector2(427.0, 20.0), 4, 19.0)
	_draw_retro_text(Vector2(439.0, 25.0), "%02d" % medal_count, 12, Color("#fff0df"))
	if stage_data.number==2:
		PremiumHud.draw_piece(self,"plate",PremiumHud.COLLECT_RECT)
		F02Items.draw_spin(self,Vector2(485,20),0.0,false,23.0)
	else:
		PremiumHud.draw_piece(self, "collect", PremiumHud.COLLECT_RECT)
	_draw_retro_text(Vector2(501.0, 25.0), "x%03d" % golden_heart_bank, 13, Color("#fff0df"))
	PremiumHud.draw_piece(self, "menu", PremiumHud.MENU_RECT)
	PremiumHud.draw_piece(self, "pause", PremiumHud.PAUSE_RECT)


func _draw_controls() -> void:
	# Um unico caminho de desenho: HUD premium OU fallback — nunca ambas.
	if _hud_v3_ready():
		_draw_controls_v3()
	else:
		_draw_controls_legacy()

func _draw_controls_legacy() -> void:
	# Apenas reserva de compatibilidade quando faltar alguma arte da HUD v3.
	# Joystick invisivel ate o dedo esquerdo encostar, preservando multitouch.
	if joystick_touch_id != -1:
		draw_circle(joystick_origin, JOYSTICK_RADIUS + 2.0, Color(0.08, 0.10, 0.17, 0.36))
		draw_arc(joystick_origin, JOYSTICK_RADIUS, 0.0, TAU, 42, Color(0.91, 0.82, 0.70, 0.56), 2.0)
		var knob: Vector2 = joystick_origin + joystick_offset
		draw_circle(knob, 22.0, Color(0.19, 0.25, 0.34, 0.83))
		draw_arc(knob, 22.0, 0.0, TAU, 32, Color(0.85, 0.85, 0.87, 0.76), 2.0)
		draw_circle(knob, 6.0, Color("#eee1c9"))
		for i in range(4):
			var angle: float = float(i) * PI * 0.5
			var dir: Vector2 = Vector2(cos(angle), sin(angle))
			var point: Vector2 = joystick_origin + dir * 38.0
			draw_line(point - dir * 5.0, point, Color(0.91, 0.89, 0.81, 0.62), 2.0)

	# Botoes de acao — alinhados exatamente com as hitboxes já aprovadas.
	_draw_hud_action(Vector2(376.0, 329.0), 27.0, "hammer", "MARRETA", hammer_unlocked, Color("#d9a06c"), hammer_cooldown / HAMMER_COOLDOWN)
	_draw_hud_action(Vector2(479.0, 329.0), 27.0, "horn", "CORNETA", horn_unlocked and horn_charges > 0, Color("#91c9d8"), horn_cooldown / HORN_COOLDOWN)
	_draw_hud_action(Vector2(585.0, 330.0), 29.0, "jump", "PULO", true, Color("#f3d9ad"))
	var nano_ready: bool = nano_unlocked and (nano_charges > 0 or _nano_active())
	_draw_hud_action(Vector2(585.0, 276.0), 19.0, "nano", "NANO", nano_ready, Color("#9ccd9f"))
	if horn_unlocked:
		_draw_hud_count(Vector2(500.0, 298.0), horn_charges)
	if nano_unlocked:
		_draw_hud_count(Vector2(609.0, 262.0), nano_charges)
	if _nano_active():
		var time_left: float = clampf(nano_remaining / nano_duration, 0.0, 1.0)
		draw_arc(Vector2(585.0, 276.0), 21.0, -PI * 0.5, -PI * 0.5 + TAU * time_left, 32, Color("#a7edb9"), 2.5)

	# Topo de 48px: escudo / fase e objetivo / HP / medalhas / pausa.
	draw_rect(Rect2(0.0, 0.0, 640.0, 48.0), Color(0.05, 0.06, 0.11, 0.95))
	draw_rect(Rect2(0.0, 0.0, 640.0, 2.0), Color("#b98859"))
	draw_rect(Rect2(0.0, 46.0, 640.0, 2.0), Color("#5d4b60"))
	for divider_x in [112.0, 346.0, 448.0, 565.0]:
		draw_line(Vector2(divider_x, 8.0), Vector2(divider_x, 41.0), Color("#6a5266"), 1.0)
	_draw_hud_icon(Vector2(22.0, 24.0), "hero", 33.0)
	draw_string(ThemeDB.fallback_font, Vector2(41.0, 23.0), "CHAPOLIN", HORIZONTAL_ALIGNMENT_LEFT, -1, 15, Color("#ffe2aa"))
	draw_string(ThemeDB.fallback_font, Vector2(43.0, 37.0), "ADVENTURES", HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color("#d79978"))
	draw_string(ThemeDB.fallback_font, Vector2(123.0, 20.0), String(stage_metadata.get("stage_title", "CIDADE DE PAPELAO")), HORIZONTAL_ALIGNMENT_LEFT, -1, 15, Color("#f8e9d3"))
	var objective: String = _tutorial_objective()
	draw_circle(Vector2(126.0, 33.0), 2.0, Color("#e0ad73"))
	draw_string(ThemeDB.fallback_font, Vector2(134.0, 37.0), objective, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color("#cbbfb6"))

	_draw_health_hud()
	draw_line(Vector2(354.0, 43.5), Vector2(437.0, 43.5), Color("#5c4e5d"), 1.0)
	_draw_hud_icon(Vector2(466.0, 24.0), "medal", 29.0)
	draw_string(ThemeDB.fallback_font, Vector2(483.0, 26.0), "%02d/%02d" % [medal_count, medals.size()], HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color("#f6e3bc"))
	draw_string(ThemeDB.fallback_font, Vector2(486.0, 40.0), "MEDALHAS", HORIZONTAL_ALIGNMENT_LEFT, -1, 9, Color("#bda8a2"))
	draw_circle(Vector2(600.0, 24.0), 19.0, Color("#292a3b"))
	draw_arc(Vector2(600.0, 24.0), 19.0, 0.0, TAU, 36, Color("#c7a77d"), 1.5)
	_draw_hud_icon(Vector2(600.0, 24.0), "pause", 27.0)

	# Dedicated context control; attack never consumes the interaction.
	if not pause_menu_open and not stage_complete and not game_over:
		_draw_hud_action(Vector2(580.0,229.0),20.0,"attack","ATAQUE",not _ability_pose_locked(),Color("#e1b56c"))
		_draw_context_action_button()
	if save_notice_time > 0.0 and not pause_menu_open:
		draw_rect(Rect2(570.0, 57.0, 58.0, 18.0), Color(0.09, 0.20, 0.15, 0.84))
		draw_string(ThemeDB.fallback_font, Vector2(580.0, 70.0), "SALVO", HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color("#b3dfb4"))

func _clear_gameplay_input() -> void:
	combat_combo_queue = 0
	combat_input_buffer = 0.0
	combo_timer = 0.0
	combat_attack_pointers.clear()
	combat_keyboard_held = false
	combat_gamepad_held = false
	_release_joystick()
	jump_touch_id = -1
	run_touch_id = -1
	jump_requested = false
	jump_cut_requested = false
	buffered_short_jump = false
	jump_buffer_timer = 0.0
	buffered_short_jump = false
	desktop_run_held = false
	gamepad_run_held = false
	gamepad_jump_held = false
	gamepad_move_axis = 0.0
	gamepad_vertical_axis = 0.0

func _notification(what: int) -> void:
	if what==NOTIFICATION_APPLICATION_FOCUS_OUT or what==NOTIFICATION_APPLICATION_PAUSED:
		if not is_node_ready():
			return
		_clear_gameplay_input()
		# Android interruption must not leave the hero moving or taking damage.
		if stage_data.number==2 and not title_active and not story_active and not stage_loading and not stage_complete and not game_over:
			pause_menu_open=true
			f02_sound.mix(0.0,hero_pos.x,false,0.0)
			for player in sfx_players.values():
				if player is AudioStreamPlayer:
					player.stop()
		if save_dirty:
			_save_game()

func _open_phase_selector() -> void:
	_clear_gameplay_input()
	phase_selector_open = true
	queue_redraw()

func _select_test_phase(stage: int) -> void:
	if stage == StageSelector.ANIMATION_LAB:
		_clear_gameplay_input()
		animation_lab.enter(hero_animation_textures,tripa_frame_textures,_tripa_scale_factor())
		animation_lab_open=true
	elif stage == StageSelector.CLOSE:
		phase_selector_open = false
	elif StageSelector.kind(stage) == "play" and stage == 1:
		# Set guard BEFORE restart; restart immediately attempts a save.
		if save_dirty and not test_run:
			_save_game()
		test_run = true
		if stage_data.number!=1:
			stage_data.select_stage(1)
			art_reference_mode=false
			_configure_stage_geometry()
		phase_selector_open = false
		golden_heart_bank = 0
		stage_records = {}
		_restart_stage()
	elif StageSelector.kind(stage)=="play" and stage in [3,4,5,6,7,8,9] and not stage_loading:
		if save_dirty and not test_run:
			_save_game()
		test_run=true
		art_reference_mode=false
		stage_data.select_stage(stage)
		_theatre_art().prepare()
		theatre_hero.prepare_theatre()
		_configure_stage_geometry()
		phase_selector_open=false
		golden_heart_bank=0
		stage_records={}
		_restart_stage()
	elif (stage==StageSelector.ART_REFERENCE or (StageSelector.kind(stage) == "play" and stage == 2)) and not stage_loading:
		art_reference_mode=stage==StageSelector.ART_REFERENCE
		stage_loading = true
		stage_loading_text = "PREPARANDO ESTÚDIOS"
		stage_loading_progress = 0.0
		_clear_gameplay_input()
		call_deferred("_enter_f02_test")
	queue_redraw()

# Campaign and selector share incremental loading, but only campaign writes saves.
func _request_campaign_advance() -> bool:
	if not _campaign_enabled() or test_run or stage_data.number!=1 or not stage_complete or game_over or story_active or stage_loading:
		return false
	campaign_advance_pending=true
	art_reference_mode=false
	stage_loading=true
	stage_loading_text="PREPARANDO EPISÓDIO 02"
	stage_loading_progress=0.0
	_clear_gameplay_input()
	call_deferred("_enter_f02_test")
	queue_redraw()
	return true

func _enter_f02_test() -> void:
	# Keep the original scene, hero textures and audio players. No reload.
	await get_tree().process_frame
	await get_tree().process_frame
	f02_bundled.prepare()
	print("CA-F02-BOOT | 1: carregando cenário")
	if f02_art.attempted<F02Art.total_keys():
		f02_art.begin_load()
		for i in range(F02Art.total_keys()):
			f02_art.load_next()
			stage_loading_progress=0.65*float(i+1)/float(F02Art.total_keys())
			queue_redraw()
			await get_tree().process_frame
	if not art_reference_mode and F02Master.pack_present() and f02_master.attempted<F02Master.KEYS.size():
		stage_loading_text="CARREGANDO ARTE MASTER"
		f02_master.begin_load()
		for i in range(F02Master.KEYS.size()):
			f02_master.load_next()
			queue_redraw()
			await get_tree().process_frame
	if not art_reference_mode and F02Cast.pack_present() and not f02_cast.ready:
		stage_loading_text="CARREGANDO PERSONAGENS CA-16"
		f02_cast.begin_load()
		for i in range(F02Cast.keys().size()):
			f02_cast.load_next()
			queue_redraw()
			await get_tree().process_frame
	if not art_reference_mode and not hero_idle.ready:
		stage_loading_text="CARREGANDO IDLE 001"
		hero_idle.load_all()
		queue_redraw()
		await get_tree().process_frame
	if not art_reference_mode and not hero_run.ready:
		stage_loading_text="CARREGANDO RUN 003"
		hero_run.load_all()
		queue_redraw()
		await get_tree().process_frame
	if not art_reference_mode and not hero_walk.ready:
		stage_loading_text="CARREGANDO WALK 004"
		hero_walk.load_all()
		queue_redraw()
		await get_tree().process_frame
	if not art_reference_mode and not hero_run_006.ready:
		hero_run_006.load_all()
	if not art_reference_mode and not hero_start_007.ready:
		hero_start_007.load_all()
	if not art_reference_mode and not hero_stop_009.ready:
		hero_stop_009.load_all()
	if not art_reference_mode and not hero_alert_011.ready:
		hero_alert_011.load_all()
	if not art_reference_mode and not hero_jump_005.ready:
		hero_jump_005.load_all()
	if not art_reference_mode and (hero_refined.textures.size()<HeroRefined.LIVE.size() or (FileAccess.file_exists(HeroRefined.ONLY_FLAG) and not hero_refined.exclusive)):
		stage_loading_text="CARREGANDO CA16 REF 001"
		hero_refined.load_all()
		print("REF001 F02 | ",hero_refined.textures.size(),"/3")
		queue_redraw()
		await get_tree().process_frame
	stage_loading_text="CARREGANDO ELENCO"
	print("CA-F02-BOOT | 2: elenco; assets cenário ", f02_art.textures.size(), "/"+str(F02Art.total_keys()))
	if not cast_preview.loaded:
		cast_preview.begin_prepare()
		for i in range(CastPreview.IDS.size()):
			cast_preview.prepare_next_actor()
			stage_loading_progress=0.65+0.27*float(i+1)/float(CastPreview.IDS.size())
			queue_redraw()
			await get_tree().process_frame
	stage_loading_text="MONTANDO FASE"
	stage_loading_progress=0.96
	queue_redraw()
	await get_tree().process_frame
	# Snapshot campaign resources before resetting stage-local flags.
	var advance: bool=campaign_advance_pending
	var carry: Dictionary={}
	if advance:
		carry={"lives":lives,"health":health,"coins":golden_heart_bank,"hammer":hammer_unlocked,"horn":horn_unlocked,"horn_charges":horn_charges,"nano":nano_unlocked,"nano_charges":nano_charges,"records":stage_records.duplicate(true)}
	if (save_dirty or advance) and not test_run:
		_save_game()
	# Suppress the temporary blank F02 save produced by restart.
	test_run=true
	stage_data.select_stage(2)
	if art_reference_mode:
		art_reference.load_all()
		stage_data.WORLD_WIDTH=ArtReference.WIDTH
	_configure_stage_geometry()
	golden_heart_bank=0
	stage_records={}
	phase_selector_open=false
	cast_preview_open=false
	print("CA-F02-BOOT | 3: geometria pronta; iniciando roteiro")
	_restart_stage()
	if advance:
		lives=int(carry["lives"])
		health=int(carry["health"])
		golden_heart_bank=int(carry["coins"])
		hammer_unlocked=bool(carry["hammer"])
		horn_unlocked=bool(carry["horn"])
		horn_charges=int(carry["horn_charges"])
		nano_unlocked=bool(carry["nano"])
		nano_charges=int(carry["nano_charges"])
		stage_records=carry["records"]
		test_run=false
		_save_game()
	campaign_advance_pending=false
	if art_reference_mode:
		_finish_story()
		stage_banner_timer=0.0
	stage_loading=false
	stage_loading_progress=1.0
	print("CA-F02-BOOT | OK | MASTER 001 | cenário ",f02_art.textures.size(),"/"+str(F02Art.total_keys())+"; elenco ",cast_preview.actors.size(),"/5")
	queue_redraw()

func _leave_test_phase() -> void:
	if not test_run or test_exit_pending:
		return
	test_exit_pending = true
	_clear_gameplay_input()
	save_dirty = false
	get_tree().set_meta("ca_return_to_selector",true)
	get_tree().call_deferred("reload_current_scene")

func _open_cast_preview() -> void:
	if not cast_preview.loaded:
		cast_preview.prepare()
	cast_preview.set_mode(0,title_clock)
	cast_preview_open = true
	queue_redraw()

func _input(event: InputEvent) -> void:
	if stage_loading or test_exit_pending:
		return
	if title_active and animation_lab_open:
		var keep_open: bool = true
		if event is InputEventKey and event.pressed and not event.echo:
			keep_open=animation_lab.key(event.keycode)
		elif event is InputEventScreenTouch and event.pressed:
			var touch: InputEventScreenTouch = make_input_local(event) as InputEventScreenTouch
			keep_open=animation_lab.pointer(touch.position)
		elif event is InputEventMouseButton and event.pressed and event.button_index==MOUSE_BUTTON_LEFT:
			var mouse: InputEventMouseButton = make_input_local(event) as InputEventMouseButton
			keep_open=animation_lab.pointer(mouse.position)
		elif event is InputEventJoypadButton and event.pressed:
			match event.button_index:
				JOY_BUTTON_B: keep_open=false
				JOY_BUTTON_A: animation_lab.toggle_play()
				JOY_BUTTON_DPAD_LEFT: animation_lab.step(-1)
				JOY_BUTTON_DPAD_RIGHT: animation_lab.step(1)
				JOY_BUTTON_DPAD_UP: animation_lab.change_state(-1)
				JOY_BUTTON_DPAD_DOWN: animation_lab.change_state(1)
		if not keep_open:
			animation_lab_open=false
			animation_lab.close()
		queue_redraw()
		return
	if test_run and event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_F2:
		_leave_test_phase()
		return
	if title_active and phase_selector_open and not cast_preview_open:
		if event is InputEventKey:
			if event.pressed and not event.echo:
				match event.keycode:
					KEY_LEFT: phase_selector.navigate(-1,0)
					KEY_RIGHT: phase_selector.navigate(1,0)
					KEY_UP: phase_selector.navigate(0,-1)
					KEY_DOWN: phase_selector.navigate(0,1)
					KEY_ENTER, KEY_SPACE: _select_test_phase(phase_selector.activate())
					KEY_ESCAPE: _select_test_phase(phase_selector.back())
					KEY_R: _select_test_phase(StageSelector.ART_REFERENCE)
					KEY_L: _select_test_phase(StageSelector.ANIMATION_LAB)
					KEY_M:
						phase_selector.overview = true
						phase_selector.focus = phase_selector.world
				queue_redraw()
			return
		if event is InputEventJoypadButton:
			if event.pressed:
				match event.button_index:
					JOY_BUTTON_DPAD_LEFT: phase_selector.navigate(-1,0)
					JOY_BUTTON_DPAD_RIGHT: phase_selector.navigate(1,0)
					JOY_BUTTON_DPAD_UP: phase_selector.navigate(0,-1)
					JOY_BUTTON_DPAD_DOWN: phase_selector.navigate(0,1)
					JOY_BUTTON_A: _select_test_phase(phase_selector.activate())
					JOY_BUTTON_B: _select_test_phase(phase_selector.back())
					JOY_BUTTON_Y:
						phase_selector.overview = true
						phase_selector.focus = phase_selector.world
				queue_redraw()
			return
		if event is InputEventJoypadMotion:
			return
	elif title_active and not cast_preview_open and event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_F2:
		_open_phase_selector()
		return
	if title_active and event is InputEventKey and event.pressed and not event.echo:
		if cast_preview_open:
			if event.keycode == KEY_ESCAPE:
				cast_preview_open = false
			elif event.keycode >= KEY_1 and event.keycode <= KEY_4:
				cast_preview.set_mode(event.keycode-KEY_1,title_clock)
			queue_redraw()
			return
		elif event.keycode == KEY_C:
			_open_cast_preview()
			return
	if title_active and cast_preview_open and event is InputEventJoypadButton:
		if event.pressed and event.button_index == JOY_BUTTON_B:
			cast_preview_open = false
			queue_redraw()
		return
	if _defeat_active() or _get_up_active():
		return
	if _hammer_special_active():
		# Pausa continua acessivel; comandos de jogo nao se acumulam.
		if event is InputEventKey and event.keycode != KEY_ESCAPE:
			return
		if event is InputEventJoypadButton and event.button_index != JOY_BUTTON_START:
			return
		if event is InputEventJoypadMotion or event is InputEventScreenDrag:
			return
	if event is InputEventKey:
		var key_event: InputEventKey = event as InputEventKey
		if key_event.keycode == KEY_SHIFT:
			desktop_run_held = key_event.pressed
		if key_event.pressed and not key_event.echo:
			if title_active:
				if key_event.keycode == KEY_ENTER or key_event.keycode == KEY_SPACE:
					_begin_from_title(not title_has_save)
				return
			if story_active:
				if key_event.keycode == KEY_ENTER or key_event.keycode == KEY_SPACE:
					_advance_story()
				elif key_event.keycode == KEY_ESCAPE:
					_finish_story()
				return
			match key_event.keycode:
				KEY_E:
					_request_context_action()
				KEY_F:
					if not combat_keyboard_held:
						combat_keyboard_held = true
						_perform_combo_attack()
				KEY_K:
					_use_hammer()
				KEY_L:
					_use_horn()
				KEY_N:
					_use_nano()
				KEY_ESCAPE:
					if audio_settings_open:
						audio_settings_open = false
						queue_redraw()
						return
					if not title_active and not story_active and not stage_complete and not game_over:
						pause_menu_open = not pause_menu_open
						if pause_menu_open:
							_clear_gameplay_input()
						queue_redraw()
		if not key_event.pressed and key_event.keycode == KEY_F:
			combat_keyboard_held = false
		if not key_event.pressed and (key_event.keycode == KEY_SPACE or key_event.keycode == KEY_ENTER):
			jump_cut_requested = true

	elif event is InputEventJoypadMotion:
		var joy_motion := event as InputEventJoypadMotion
		if joy_motion.axis == JOY_AXIS_LEFT_X:
			gamepad_move_axis = 0.0 if absf(joy_motion.axis_value) < 0.18 else joy_motion.axis_value
		elif joy_motion.axis == JOY_AXIS_LEFT_Y:
			gamepad_vertical_axis = 0.0 if absf(joy_motion.axis_value) < 0.22 else joy_motion.axis_value

	elif event is InputEventJoypadButton:
		var joy_button := event as InputEventJoypadButton
		if story_active:
			if joy_button.pressed and joy_button.button_index == JOY_BUTTON_A:
				_advance_story()
			elif joy_button.pressed and joy_button.button_index == JOY_BUTTON_START:
				_finish_story()
			return
		match joy_button.button_index:
			JOY_BUTTON_A:
				gamepad_jump_held = joy_button.pressed
				if joy_button.pressed and title_active:
					_begin_from_title(not title_has_save)
					return
				if joy_button.pressed:
					jump_requested = true
				else:
					jump_cut_requested = true
			JOY_BUTTON_X:
				if joy_button.pressed and not combat_gamepad_held:
					combat_gamepad_held = true
					_perform_combo_attack()
				elif not joy_button.pressed:
					combat_gamepad_held = false
			JOY_BUTTON_RIGHT_STICK:
				if joy_button.pressed:
					_request_context_action()
			JOY_BUTTON_Y:
				if joy_button.pressed:
					_use_hammer()
			JOY_BUTTON_B:
				if joy_button.pressed:
					_use_horn()
			JOY_BUTTON_RIGHT_SHOULDER:
				if joy_button.pressed:
					_use_nano()
			JOY_BUTTON_LEFT_SHOULDER:
				gamepad_run_held = joy_button.pressed
			JOY_BUTTON_START:
				if joy_button.pressed and audio_settings_open:
					audio_settings_open = false
					queue_redraw()
					return
				if joy_button.pressed and not title_active and not story_active and not stage_complete and not game_over:
					pause_menu_open = not pause_menu_open
					if pause_menu_open:
						_clear_gameplay_input()
					queue_redraw()

	# Android editor can deliver touch events or mouse events emulated from touch.
	# Both are mapped into the Node2D canvas coordinate space.
	if event is InputEventScreenTouch:
		var touch_event: InputEventScreenTouch = make_input_local(event) as InputEventScreenTouch
		if touch_event.pressed:
			if event.device == InputEvent.DEVICE_ID_EMULATION and _attack_pointer_area(touch_event.position):
				return
			_pointer_pressed(touch_event.position, touch_event.index)
		else:
			_pointer_released(touch_event.index)
	elif event is InputEventScreenDrag:
		var drag_event: InputEventScreenDrag = make_input_local(event) as InputEventScreenDrag
		_pointer_moved(drag_event.position, drag_event.index)
	elif event is InputEventMouseButton:
		if event.button_index != MOUSE_BUTTON_LEFT:
			return
		var mouse_event: InputEventMouseButton = make_input_local(event) as InputEventMouseButton
		if mouse_event.pressed:
			if event.device == InputEvent.DEVICE_ID_EMULATION and _attack_pointer_area(mouse_event.position):
				return
			_pointer_pressed(mouse_event.position, MOUSE_POINTER_ID)
		else:
			_pointer_released(MOUSE_POINTER_ID)
	elif event is InputEventMouseMotion:
		if joystick_touch_id == MOUSE_POINTER_ID and (event.button_mask & MOUSE_BUTTON_MASK_LEFT) != 0:
			var motion_event: InputEventMouseMotion = make_input_local(event) as InputEventMouseMotion
			_pointer_moved(motion_event.position, MOUSE_POINTER_ID)

func _attack_pointer_area(pos: Vector2) -> bool:
	if title_active or pause_menu_open or story_active or stage_complete or game_over:
		return false
	return HUD_V3_ATTACK_RECT.has_point(pos) if _hud_v3_ready() else Rect2(535.0,208.0,90.0,44.0).has_point(pos)

func _request_pointer_attack(pointer_id: int) -> void:
	if combat_attack_pointers.has(pointer_id):
		return
	combat_attack_pointers[pointer_id] = true
	_perform_combo_attack()

func _pointer_pressed(pos: Vector2, pointer_id: int) -> void:
	if stage_loading or test_exit_pending:
		return
	if title_active and cast_preview_open:
		cast_preview_open = cast_preview.handle(pos,title_clock)
		queue_redraw()
		return
	if title_active and phase_selector_open:
		_select_test_phase(phase_selector.handle(pos))
		return
	if title_active:
		if CAST_PREVIEW_RECT.has_point(pos):
			_open_phase_selector()
			return
		if TITLE_PLAY_RECT.has_point(pos):
			_begin_from_title(not title_has_save)
		elif TITLE_NEW_RECT.has_point(pos):
			_begin_from_title(true)
		return
	if story_active:
		if STORY_SKIP_RECT.has_point(pos):
			_finish_story()
		elif STORY_NEXT_RECT.has_point(pos):
			_advance_story()
		queue_redraw()
		return
	if stage_data.number==7 and test_run and stage_complete and not game_over and F07_NEXT_TEST_RECT.has_point(pos):
		if finish_clock>=0.35:
			_select_test_phase(8)
		return
	if test_run and (stage_complete or game_over) and Rect2(12,298,128,51).has_point(pos):
		_leave_test_phase()
		return
	if stage_complete and Rect2(12.0,298.0,128.0,51.0).has_point(pos):
		_clear_gameplay_input()
		_save_game()
		title_has_save = true
		title_active = true
		title_clock = 0.0
		queue_redraw()
		return
	if (stage_complete or game_over) and Rect2(509.0, 298.0, 120.0, 51.0).has_point(pos):
		if finish_clock >= 0.35:
			jump_requested = true
		return
	if pause_menu_open:
		if audio_settings_open:
			if SOUND_TOGGLE_RECT.has_point(pos):
				sound_enabled = not sound_enabled
				_save_game()
			elif Rect2(140,251,166,43).has_point(pos):
				audio_settings_open = false
			else:
				for i in range(AudioDirector.LEVEL_KEYS.size()):
					if Rect2(235,115+float(i)*43,260,36).has_point(pos):
						audio_director.set_level(AudioDirector.LEVEL_KEYS[i],clampf((pos.x-245.0)/240.0,0.0,1.0))
			queue_redraw()
			return
		if test_run and TEST_EXIT_RECT.has_point(pos):
			_leave_test_phase()
			return
		if SOUND_TOGGLE_RECT.has_point(pos):
			audio_settings_open = true
		elif Rect2(140.0, 251.0, 166.0, 43.0).has_point(pos):
			pause_menu_open = false
		elif Rect2(332.0, 251.0, 166.0, 43.0).has_point(pos):
			_restart_stage()
		queue_redraw()
		return
	if not stage_complete and not game_over and ((PremiumHud.MENU_RECT.has_point(pos) or PremiumHud.PAUSE_RECT.has_point(pos)) if _hud_v3_ready() else HUD_PAUSE_RECT.has_point(pos)):
		pause_menu_open = true
		_clear_gameplay_input()
		_save_game()
		queue_redraw()
		return
	if _hammer_special_active():
		return
	# HUD premium: atalhos superiores usam os mesmos comandos originais.
	# Os controles inferiores preservam as hitboxes aprovadas.
	if _hud_v3_ready():
		if PremiumHud.HAMMER_RECT.has_point(pos):
			if hammer_unlocked:
				_use_hammer()
			return
		if PremiumHud.HORN_RECT.has_point(pos):
			if horn_unlocked:
				_use_horn()
			return
		if PremiumHud.NANO_RECT.has_point(pos):
			if nano_unlocked:
				_use_nano()
			return
		if HUD_V3_RUN_RECT.has_point(pos):
			if run_touch_id == -1:
				run_touch_id = pointer_id
				queue_redraw()
			return
		if HUD_V3_JUMP_RECT.has_point(pos):
			if jump_touch_id == -1:
				jump_touch_id = pointer_id
				jump_requested = true
			return
		if HUD_V3_USE_RECT.has_point(pos):
			_request_context_action()
			return
		if HUD_V3_ATTACK_RECT.has_point(pos):
			_request_pointer_attack(pointer_id)
			return
		if nano_unlocked and HUD_V3_NANO_RECT.has_point(pos):
			_use_nano()
			return
		if horn_unlocked and HUD_V3_HORN_RECT.has_point(pos):
			_use_horn()
			return
		if hammer_unlocked and HUD_V3_HAMMER_RECT.has_point(pos):
			_use_hammer()
			return
		if joystick_touch_id == -1 and pos.x >= 0.0 and pos.x <= 320.0 and pos.y >= 90.0 and pos.y <= 360.0:
			joystick_touch_id = pointer_id
			joystick_origin = pos
			joystick_offset = Vector2.ZERO
			_update_joystick_axes()
			queue_redraw()
		return

	if HUD_V3_USE_RECT.has_point(pos):
		_request_context_action()
		return
	if Rect2(535.0,208.0,90.0,44.0).has_point(pos):
		_request_pointer_attack(pointer_id)
		return
	# The left half is an invisible floating joystick activation zone.
	if joystick_touch_id == -1 and pos.x >= 0.0 and pos.x <= 320.0 and pos.y >= 90.0 and pos.y <= 360.0:
		joystick_touch_id = pointer_id
		joystick_origin = pos
		joystick_offset = Vector2.ZERO
		_update_joystick_axes()
		queue_redraw()
	elif pos.x >= 326.0 and pos.x <= 426.0 and pos.y >= 295.0 and pos.y <= 360.0:
		_use_hammer()
	elif pos.x >= 429.0 and pos.x <= 528.0 and pos.y >= 295.0 and pos.y <= 360.0:
		_use_horn()
	elif pos.x >= 535.0 and pos.x <= 640.0 and pos.y >= 255.0 and pos.y < 300.0:
		_use_nano()
	elif pos.x >= 535.0 and pos.x <= 640.0 and pos.y >= 300.0 and pos.y <= 360.0:
		# Keep PULO independent from the joystick finger.
		jump_touch_id = pointer_id
		jump_requested = true

func _pointer_moved(pos: Vector2, pointer_id: int) -> void:
	if pointer_id != joystick_touch_id:
		return
	joystick_offset = (pos - joystick_origin).limit_length(JOYSTICK_RADIUS)
	_update_joystick_axes()
	queue_redraw()

func _pointer_released(pointer_id: int) -> void:
	combat_attack_pointers.erase(pointer_id)
	if pointer_id == jump_touch_id:
		jump_touch_id = -1
		jump_cut_requested = true
	if pointer_id == run_touch_id:
		run_touch_id = -1
		queue_redraw()
	if pointer_id == joystick_touch_id:
		_release_joystick()
		queue_redraw()

func _update_joystick_axes() -> void:
	var horizontal := joystick_offset.x
	var vertical := joystick_offset.y
	# Joystick realmente analogico: depois da zona morta, a intensidade do
	# polegar controla a velocidade em vez de saltar direto para -1/+1.
	if absf(horizontal) > JOYSTICK_DEADZONE and absf(horizontal) > absf(vertical) * 0.38:
		var raw_axis: float = clampf(horizontal / JOYSTICK_RADIUS, -1.0, 1.0)
		var deadzone_ratio: float = JOYSTICK_DEADZONE / JOYSTICK_RADIUS
		var magnitude: float = clampf((absf(raw_axis) - deadzone_ratio) / maxf(0.01, 1.0 - deadzone_ratio), 0.0, 1.0)
		move_axis = magnitude if raw_axis > 0.0 else -magnitude
	else:
		move_axis = 0.0
	# Somente um gesto essencialmente vertical aciona a escada.
	var on_vertical_axis := absf(vertical) > JOYSTICK_DEADZONE and absf(horizontal) <= absf(vertical) * 0.55
	climb_up_held = on_vertical_axis and vertical < 0.0
	climb_down_held = on_vertical_axis and vertical > 0.0
	# Para baixo parado = agachar; diagonal = andar agachado.
	# Quando uma escada esta ativa, _handle_ladder tem prioridade.
	crouch_held = vertical > JOYSTICK_DEADZONE

func _release_joystick() -> void:
	joystick_touch_id = -1
	joystick_origin = Vector2.ZERO
	joystick_offset = Vector2.ZERO
	move_axis = 0.0
	climb_up_held = false
	climb_down_held = false
	crouch_held = false
