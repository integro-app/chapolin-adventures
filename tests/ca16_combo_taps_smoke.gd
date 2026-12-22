extends SceneTree
var game
var failed := false
var checks := 0
var sequence: Array[String] = []
var was_active := false
var previous_state := ""
func _initialize() -> void:
	call_deferred("_run")
func check(ok: bool, label: String) -> void:
	checks+=1
	if not ok:
		failed=true
		push_error("CA16 COMBO: "+label)
func reset() -> void:
	game._clear_gameplay_input()
	game.title_active=false
	game.story_active=false
	game.stage_complete=false
	game.game_over=false
	game.pause_menu_open=false
	game.hurt_animation_timer=0.0
	game.hurt_grace=100.0
	game.hitstop_time=0.0
	game.grounded=true
	game.hero_pos=game.stage_data.RESPAWN
	game.vertical_speed=0.0
	game.horizontal_velocity=0.0
	game.facing=1
	game.hammer_swing_time=0.0
	game.hammer_tool_swinging=false
	game.combat_hit_pending=false
	game.combat_attack_state=""
	game.combat_attack_step=0
	game.combo_step=0
	game.combo_timer=0.0
	game.combo_display_timer=0.0
	game.combat_input_lock=0.0
	game.air_attack_used=false
	game.enemy_active.fill(false)
	sequence.clear()
	was_active=false
	previous_state=""
func record() -> void:
	var state: String=game.combat_attack_state
	var active: bool=game.hammer_swing_time>0.0
	if active and (not was_active or previous_state!=state):
		sequence.append(state)
	was_active=active
	previous_state=state
func key(pressed: bool, echo: bool=false) -> void:
	var e:=InputEventKey.new()
	e.keycode=KEY_F
	e.pressed=pressed
	e.echo=echo
	game._input(e)
	record()
func joy(pressed: bool) -> void:
	var e:=InputEventJoypadButton.new()
	e.button_index=JOY_BUTTON_X
	e.pressed=pressed
	game._input(e)
	record()
func attack_pos() -> Vector2:
	return game.HUD_V3_ATTACK_RECT.get_center() if game._hud_v3_ready() else Vector2(580,229)
func touch(pressed: bool, index: int=0, emulation: bool=false) -> void:
	var e:=InputEventScreenTouch.new()
	e.index=index
	e.position=game.get_global_transform_with_canvas()*attack_pos()
	e.pressed=pressed
	e.device=InputEvent.DEVICE_ID_EMULATION if emulation else 0
	game._input(e)
	record()
func mouse(pressed: bool, emulation: bool=false) -> void:
	var e:=InputEventMouseButton.new()
	e.button_index=MOUSE_BUTTON_LEFT
	e.position=game.get_global_transform_with_canvas()*attack_pos()
	e.pressed=pressed
	e.device=InputEvent.DEVICE_ID_EMULATION if emulation else 0
	game._input(e)
	record()
func tap(mode: String) -> void:
	match mode:
		"key":
			key(true); key(false)
		"joy":
			joy(true); joy(false)
		"touch":
			touch(true); touch(false)
		"mouse":
			mouse(true); mouse(false)
func tick(n: int, full_physics: bool=false) -> void:
	for i in range(n):
		if full_physics:
			game._physics_process(1.0/60.0)
		else:
			game._tick_combat(1.0/60.0)
		record()
func expect(expected: Array, label: String) -> void:
	check(sequence==expected,label+" got="+str(sequence))
	check(game.combat_combo_queue==0,label+" queue drained")
func _run() -> void:
	set_meta("ca_start_test_stage",1)
	game=(load("res://scenes/main.tscn") as PackedScene).instantiate()
	root.add_child(game)
	game.set_process(false)
	game.set_physics_process(false)
	game.sound_enabled=false
	game.test_run=true
	for state in ["attack_1","attack_2","attack_3"]:
		check(game.hero_animation_textures.has(state),"real atlas "+state)
	for mode in ["key","joy","touch","mouse"]:
		for count in [1,2,3]:
			reset()
			for press in range(count):
				tap(mode)
				tick(1)
			tick(110,true)
			var expected=["attack_1","attack_2","attack_3"].slice(0,count)
			expect(expected,"%s %d rapid physical taps (miss)"%[mode,count])
	# Same phone contact may produce both synthetic and native event.
	reset()
	mouse(true,true)
	touch(true)
	mouse(false,true)
	touch(false)
	tick(110,true)
	expect(["attack_1"],"emulated mouse + native touch")
	reset()
	mouse(true)
	touch(true,0,true)
	touch(false,0,true)
	mouse(false)
	tick(110,true)
	expect(["attack_1"],"native mouse + emulated touch")
	reset()
	touch(true);touch(true);tick(100,true);touch(false)
	expect(["attack_1"],"held touch")
	reset()
	key(true);key(true,true);key(true);tick(100,true);key(false)
	expect(["attack_1"],"held keyboard and echo")
	reset()
	joy(true);joy(true);tick(100,true);joy(false)
	expect(["attack_1"],"held controller")
	# Delayed but still within combo window; later than the window resets.
	reset()
	tap("key");tick(23);tap("key");tick(85)
	expect(["attack_1","attack_2"],"second tap after recovery within window")
	reset()
	tap("key");tick(60);tap("key");tick(85)
	expect(["attack_1","attack_1"],"late tap restarts at right punch")
	reset()
	for j in range(8):tap("touch")
	tick(110)
	expect(["attack_1","attack_2","attack_3"],"extra spam limited to three")
	tap("touch");tick(80)
	expect(["attack_1","attack_2","attack_3","attack_1"],"new tap after finisher restarts")
	reset()
	tap("key");tap("key");tap("key")
	game.grounded=false
	tick(24)
	game.grounded=true
	tap("key");tick(85)
	expect(["attack_1","attack_1"],"jump interrupts the standing chain")
	# Count real collision damage, not just changes of animation.
	for side in [-1,1]:
		reset()
		game.facing=side
		game.enemy_active[0]=true
		game.enemy_health[0]=12
		game.enemy_positions[0]=game.hero_pos+Vector2(40*side,0)
		for j in range(3):tap("key")
		tick(100)
		expect(["attack_1","attack_2","attack_3"],"hit chain side %s"%side)
		check(game.enemy_health[0]==9,"three contacts exactly once side %s"%side)
	# Interrupted commands cannot turn into phantom attacks after recovery.
	reset()
	tap("key");tap("key");tap("key");game.hurt_grace=0.0
	game._take_damage(game.hero_pos.x+100)
	tick(100)
	check(game.combat_combo_queue==0 and not game.combat_hit_pending,"damage clears queue")
	reset()
	tap("key");tap("key");tap("key")
	game._clear_gameplay_input()
	tick(100)
	expect(["attack_1"],"pause cancels pending inputs")
	reset()
	game.grounded=false
	tap("key");tap("key");tap("key");tick(100)
	expect(["air_attack"],"air retains single strike")
	print("CA16-COMBO-TAPS: ","FALHA" if failed else "OK"," | checks=",checks)
	game.queue_free()
	await process_frame
	quit(1 if failed else 0)
