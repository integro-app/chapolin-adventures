extends SceneTree
const Anim=preload("res://scripts/animation_catalog.gd")
var failed:=false
var checks:=0
func _initialize()->void:call_deferred("_run")
func check(ok:bool,label:String)->void:
	checks+=1
	if not ok:
		failed=true
		push_error("STOMP: "+label)
func _run()->void:
	var spec:=Anim.chapolin_spec("stomp_rebound")
	var image:=Image.load_from_file(spec.path)
	check(image!=null and image.get_size()==Vector2i(1920,192),"ten full 192px cells")
	var hashes:Dictionary={}
	for i in range(10):
		var f:=image.get_region(Rect2i(i*192,0,192,192))
		var rect:=f.get_used_rect()
		check(rect.position.x>0 and rect.position.y>0 and rect.end.x<192 and rect.end.y<=176,"intact frame "+str(i))
		hashes[hash(f.get_data())]=true
	check(hashes.size()==10,"distinct poses")
	for i in range(3):
		check(Anim.stomp_approach_frame([44.0,24.0,5.0][i])==i,"approach "+str(i))
	var emitted:Dictionary={}
	for k in range(18):
		var f:=Anim.stomp_rebound_frame(Anim.STOMP_REBOUND_SECONDS-float(k)/60.0)
		emitted[f]=true
	check(emitted.size()==7 and emitted.has(3) and emitted.has(9),"contact and the six recovery poses")
	set_meta("ca_start_test_stage",1)
	var game=load("res://scenes/main.tscn").instantiate()
	root.add_child(game)
	game.set_process(false);game.set_physics_process(false);game.test_run=true;game.sound_enabled=false
	game._finish_story();game.title_active=false
	check(game.hero_animation_textures.has("stomp_rebound"),"atlas loaded by real game")
	check(not game.hero_animation_textures.has("air_attack"),"separate aerial artwork archived")
	game.enemy_active.fill(false)
	game.enemy_active[0]=true
	game.enemy_health[0]=5
	game.enemy_stun[0]=0.0
	game.enemy_positions[0]=Vector2(165,300)
	var top:float=game.enemy_positions[0].y-game._enemy_collision_height(0)
	game.hurt_grace=0.0
	game.grounded=false
	game.vertical_speed=170.0
	for i in range(3):
		game.hero_pos=Vector2(165,top-[44.0,24.0,5.0][i])
		check(game._stomp_visual_frame()==i,"real enemy approach "+str(i))
	check(game.enemy_health[0]==5,"anticipation does not hit")
	game.hero_pos=Vector2(240,top-10)
	check(game._stomp_visual_frame()==-1,"side approach never triggers")
	game.hero_pos=Vector2(165,top-10)
	game.vertical_speed=-100.0
	check(game._stomp_visual_frame()==-1,"ascending is not a stomp")
	game.vertical_speed=170.0
	game.hurt_grace=1.0
	check(game._stomp_visual_frame()==-1,"invulnerable state does not preview impossible hit")
	game.hurt_grace=0.0
	game.hero_pos=Vector2(165,top+4)
	game._check_threat_collisions(top-5,1.0/60.0)
	check(game.enemy_health[0]==4,"real collision causes one damage")
	check(is_equal_approx(game.vertical_speed,game.ENEMY_STOMP_BOUNCE) and is_equal_approx(game.hero_pos.y,top-3.0) and not game.grounded,"original collision and bounce preserved")
	check(game._stomp_visual_frame()==3,"compression begins on actual contact")
	for i in range(6):
		game.stomp_rebound_remaining=Anim.STOMP_REBOUND_SECONDS-[0.04,0.08,0.12,0.17,0.22,0.27][i]
		check(game._stomp_visual_frame()==i+4,"real recovery pose "+str(i+4))
	game.grounded=true
	check(game._stomp_visual_frame()==-1,"no airborne pose on ground")
	game._restart_stage()
	check(game.stomp_rebound_remaining==0.0,"reset clears visual state")
	game.queue_free();await process_frame
	print("CA16-STOMP-REBOUND: ","FALHA" if failed else "OK"," | checks=",checks)
	quit(1 if failed else 0)
