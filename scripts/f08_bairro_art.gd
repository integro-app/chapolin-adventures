extends RefCounted
const Stage = preload("res://scripts/stage_f08.gd")
const Cast = preload("res://scripts/tutorial_cast.gd")
const ROOT := "res://assets/art/f08/"
const KEYS := {
	"sky":"backgrounds/far/sky.png","skyline":"backgrounds/mid/skyline.png",
	"row":"backgrounds/near/facade_row.png","station":"backgrounds/near/facade_station.png",
	"tower":"backgrounds/near/facade_tower.png","square":"backgrounds/near/facade_square.png",
	"asphalt":"tiles/asphalt.png","sidewalk":"tiles/sidewalk.png","roof":"tiles/roof.png",
	"masonry":"tiles/masonry.png","catwalk":"tiles/catwalk.png",
	"bench":"props/bench.png","mailbox":"props/mailbox.png","planter":"props/planter.png",
	"cistern":"props/cistern.png","pipe":"props/pipe.png","valve":"props/valve.png",
	"pendant":"props/pendant.png","streetlamp":"props/streetlamp.png","gate":"props/gate.png",
	"water":"tiles/water.png","tree":"props/tree.png","fountain":"props/fountain.png","glow":"fx/windowglow.png"
}
const FACADES := [
	[10,"row","#efdcce"],[389,"square","#c9bfcc"],[774,"row","#d3d7ca"],[1158,"station","#e4c4af"],
	[1558,"tower","#ccb9b2"],[1944,"station","#d8c8c3"],[2318,"row","#b8bfcc"],[2701,"station","#d1c9c4"],
	[3085,"tower","#c4cad4"],[3467,"row","#e4cbc6"],[3851,"tower","#d2c3bb"],[4241,"square","#d9c7bd"],
	[4624,"station","#b7bcc5"],[5009,"square","#efdbce"],[5393,"tower","#ddd1c0"]
]
const STREET_LAMPS := [202,809,1172,1604,2130,2560,3010,4344,4749,5038,5436]
var textures: Dictionary = {}
var prepared := false

func prepare() -> void:
	if prepared:
		return
	for key in KEYS:
		var path: String = ROOT+String(KEYS[key])
		if ResourceLoader.exists(path):
			var tex := load(path) as Texture2D
			if tex!=null:
				textures[key]=tex
		else:
			# Supports script-only launches and freshly installed Android projects.
			var img := Image.load_from_file(ProjectSettings.globalize_path(path)) if FileAccess.file_exists(path) else null
			if img!=null and not img.is_empty():
				textures[key]=ImageTexture.create_from_image(img)
	prepared=textures.size()==KEYS.size()

func visible(cam: Vector2,r: Rect2,pad := 14.0) -> bool:
	return Rect2(cam-Vector2.ONE*pad,Vector2(640+2*pad,360+2*pad)).intersects(r)

func piece(c: CanvasItem,key: String,r: Rect2,tint := Color.WHITE) -> bool:
	var tex: Texture2D=textures.get(key)
	if not tex:
		return false
	c.draw_texture_rect(tex,r,false,tint)
	return true

func native(c: CanvasItem,key: String,pos: Vector2,tint := Color.WHITE) -> void:
	var tex: Texture2D=textures.get(key)
	if tex:
		c.draw_texture(tex,pos.round(),tint)

func tiled(c: CanvasItem,key: String,r: Rect2,cam: Vector2,tint := Color.WHITE) -> void:
	var tex: Texture2D=textures.get(key)
	if not tex or not visible(cam,r):
		return
	var stride := float(tex.get_width())
	var row := float(tex.get_height())
	var start_x := maxf(0,floorf((cam.x-r.position.x)/stride)-1)*stride
	var end_x := minf(r.size.x,cam.x+660.0-r.position.x)
	var start_y := maxf(0,floorf((cam.y-r.position.y)/row)-1)*row
	var end_y := minf(r.size.y,cam.y+375.0-r.position.y)
	var y := start_y
	while y<end_y:
		var x := start_x
		while x<end_x:
			var sz:=Vector2(minf(stride,r.size.x-x),minf(row,r.size.y-y))
			c.draw_texture_rect_region(tex,Rect2(r.position+Vector2(x,y),sz),Rect2(Vector2.ZERO,sz),tint)
			x+=stride
		y+=row

func background(c: CanvasItem,cam: Vector2) -> void:
	c.draw_set_transform(Vector2.ZERO,0.0,Vector2.ONE)
	c.draw_rect(Rect2(0,0,640,360),Color("#171b2b"))
	native(c,"sky",Vector2(0-floorf(cam.x*0.12),-16-floorf(cam.y*0.075)))
	native(c,"skyline",Vector2(0-floorf(cam.x*0.26),51-floorf(cam.y*0.31)))
	# Near silhouettes over the skyline, anchored to their own distant horizon.
	for x in [355,910,1590,2110,2690]:
		var pos:=Vector2(float(x)-floorf(cam.x*0.44),328.0-floorf(cam.y*0.48)-167)
		if pos.x>-125.0 and pos.x<640.0 and pos.y<360:
			native(c,"tree",pos,Color("#465266"))

func architecture(c: CanvasItem,cam: Vector2,_hero: Vector2) -> void:
	for spec in FACADES:
		var r:=Rect2(float(spec[0]),80,384,220)
		if visible(cam,r):
			piece(c,String(spec[1]),r,Color(String(spec[2])))
	for section in [Rect2(1680,334,1290,172),Rect2(1760,270,195,121),Rect2(2740,268,190,124)]:
		tiled(c,"masonry",section,cam,Color("#69778c"))
	# Ground hatches: dark masonry returns and staggered brick reveals behind the ladders.
	for slot in [Rect2(1760,286,195,48),Rect2(2740,286,190,48)]:
		if not visible(cam,slot):
			continue
		c.draw_rect(Rect2(slot.position+Vector2(0,9),Vector2(slot.size.x,22)),Color("#272c3c"))
		for left in [slot.position.x,slot.end.x-13]:
			c.draw_rect(Rect2(left,slot.position.y,13,48),Color("#4f474f"))
			c.draw_rect(Rect2(left+2,slot.position.y,2,46),Color("#a3907d"))
	# Flashed eaves grow from walls; intermediate iron balconies have bolted brackets.
	for platform in Stage.decks():
		if platform.position.y<180:
			var structure:=Rect2(platform.position.x+6,platform.position.y+8,platform.size.x-12,292-platform.position.y)
			if visible(cam,structure):
				c.draw_rect(structure,Color(0.21,0.18,0.25,0.28))
				for px in [structure.position.x+4,structure.end.x-8]:
					c.draw_rect(Rect2(px,structure.position.y,4,structure.size.y),Color("#69535c"))
					c.draw_rect(Rect2(px,structure.position.y,1,structure.size.y),Color("#aa8172"))
		else:
			for dx in [15.0,platform.size.x-19.0]:
				var p:=Vector2(platform.position.x+dx,platform.end.y-2)
				if visible(cam,Rect2(p,Vector2(35,42))):
					c.draw_rect(Rect2(p,Vector2(4,37)),Color("#656773"))
					c.draw_line(p+Vector2(2,35),p+Vector2(26,0),Color("#6f7882"),3)
					c.draw_rect(Rect2(p+Vector2(0,30),Vector2(5,4)),Color("#a89578"))
	for bridge in [Rect2(1795,270,122,18),Rect2(2775,264,126,18)]:
		for x in [bridge.position.x+8,bridge.end.x-12]:
			tiled(c,"masonry",Rect2(x,bridge.end.y,12,506-bridge.end.y),cam,Color("#8d8386"))
	for x in [1867,2197,2566,2792]:
		if visible(cam,Rect2(x-25,336,50,72)):
			native(c,"pendant",Vector2(x-19,334))
			piece(c,"glow",Rect2(x-31,363,62,86),Color(1,0.73,0.49,0.53))
	for span in [Rect2(1843,498,146,8),Rect2(2155,499,254,7),Rect2(2527,499,220,7),Rect2(2793,498,131,8)]:
		tiled(c,"water",span,cam,Color("#6f8e9f"))
	for x in [1975,2310,2662]:
		if visible(cam,Rect2(x,396,44,112)):
			native(c,"pipe",Vector2(x,402))
	for x in STREET_LAMPS:
		if visible(cam,Rect2(x-60,154,120,148)):
			piece(c,"glow",Rect2(x-48,147,94,139),Color(1.0,0.77,0.52,0.63))
			native(c,"streetlamp",Vector2(x-21,171))
	for pos in [Vector2(287,242),Vector2(1538,242),Vector2(4461,242),Vector2(5352,242)]:
		if visible(cam,Rect2(pos,Vector2(34,58))):
			native(c,"mailbox",pos)
	for x in [4440,5112,5680]:
		if visible(cam,Rect2(x-60,133,120,167)):
			native(c,"tree",Vector2(x-60,133))
	# Sconces and balcony laundry break up the recurring row-house modules.
	for x in [473,1854,3202,3554,4099]:
		var r:=Rect2(float(x),132,93,39)
		if visible(cam,r):
			c.draw_line(r.position+Vector2(2,4),r.position+Vector2(91,0),Color("#584953"),1)
			for j in range(3):
				var a:=r.position+Vector2(8+j*28,3-j)
				var b:=Color("#ae8c84") if (j+int(x))%3==0 else Color("#787e8d")
				var h:=21.0+float(j%2)*7.0
				c.draw_colored_polygon(PackedVector2Array([a,a+Vector2(16,0),a+Vector2(19,h-2),a+Vector2(1,h)]),b)
				c.draw_line(a+Vector2(2,1),a+Vector2(4,h-3),b.lightened(0.18),1)
				c.draw_rect(Rect2(a+Vector2(4,-2),Vector2(2,4)),Color("#c9a991"))
	street_story(c,cam)
	for prop in Stage.SUPPORTS:
		if visible(cam,prop.rect):
			piece(c,String(prop.asset),prop.rect)
	cantina(c,cam)
	# Typography belongs to gameplay, kept out of the painted textures.
	plaque_sign(c,Rect2(1655,220,119,20),cam,"GALERIA  ↓")
	plaque_sign(c,Rect2(3148,218,120,20),cam,"MERCADO  ›")
	plaque_sign(c,Rect2(4698,184,112,23),cam,"PRAÇA  ›")

func street_story(c: CanvasItem,cam: Vector2) -> void:
	if not visible(cam,Rect2(0,136,1420,164)):
		return
	var progress := Stage.street_progress(float(c.f08_street_furthest))
	# A brief view of people behind the frontage; this plane never collides
	# with the player. No simulated police weapons or repeating world attacks.
	if progress<0.28 and visible(cam,Rect2(129,169,128,131)):
		Cast.draw_ambient_worker(c,Vector2(174,300),97.0,1.0,Color("#d0bfb8"))
		Cast.draw_actor(c,Cast.checkpoint_facing_texture(Cast.CHECKPOINT_RED,1.0),Vector2(231,300),86.0,1.0,0.0,Color("#e1cdc4"))
		plaque_sign(c,Rect2(111,170,153,19),cam,"A POLÍCIA ESTÁ NA RUA!")
	if progress>0.0 and progress<1.0:
		var runner_x:=lerpf(330,1138,progress)
		var police_x:=runner_x-84.0
		var wave:=float(c.scene_ambience_clock)
		var active:=Rect2(police_x-30,178,160,116)
		if visible(cam,active):
			# Light is local and never strobes across the full screen.
			var wash:=0.17+0.065*sin(wave*4.2)
			piece(c,"glow",Rect2(police_x-37,191,100,111),Color(0.41,0.61,0.92,wash))
			piece(c,"glow",Rect2(police_x+19,195,90,107),Color(0.92,0.43,0.33,wash*0.78))
			var fleeing:=Vector2(roundf(runner_x),294)
			var following:=Vector2(roundf(police_x),294)
			var step:=roundf(sin(wave*17.0))
			Cast.draw_f02_actor(c,Cast.enemy_texture("capanga_leve"),fleeing,79.0,1.0,step,Color("#a7a0b4"),"walk",wave*1.45)
			Cast.draw_f02_actor(c,Cast.enemy_texture("capanga"),following,82.0,1.0,-step,Color("#718cad"),"walk",wave*1.42)
			# Uniform silhouette and badge read from the separate scenic lane.
			c.draw_rect(Rect2(following.x-14,following.y-78+step,26,4),Color("#28384e"))
			c.draw_rect(Rect2(following.x-12,following.y-83+step,20,5),Color("#465879"))
			c.draw_rect(Rect2(following.x+5,following.y-80+step,5,2),Color("#bca379"))
			c.draw_rect(Rect2(following.x+3,following.y-55+step,4,3),Color("#baac85"))
	# Timber and broken crockery communicate the neighborhood has a history.
	var shop := Stage.STREET_SHOP
	if visible(cam,shop):
		c.draw_rect(shop,Color("#393042"))
		c.draw_rect(shop.grow(-3.0),Color("#5a4147"))
		var inner:=Rect2(shop.position+Vector2(7,19),Vector2(shop.size.x-14,shop.size.y-19))
		c.draw_rect(inner,Color("#382d3b"))
		for x in [inner.position.x+6,inner.end.x-8]:
			c.draw_rect(Rect2(x,inner.position.y,3,inner.size.y),Color("#8f6c58"))
		c.draw_line(inner.position+Vector2(0,27),Vector2(inner.end.x,inner.position.y+57),Color("#b79a77"),6.0)
		c.draw_line(inner.position+Vector2(0,26),Vector2(inner.end.x,inner.position.y+56),Color("#e0b991"),1.0)
		for off in [5,16,28,96]:
			var x:=shop.position.x+float(off)
			c.draw_rect(Rect2(x,297,5,3),Color("#a7978c"))
			c.draw_rect(Rect2(x+1,296,2,1),Color("#dabca0"))
		plaque_sign(c,Rect2(shop.position.x,shop.position.y-9,shop.size.x,20),cam,"ARMAZÉM")
	var shutter:=Stage.STREET_SHUTTER
	if progress>0.10 and visible(cam,shutter):
		var fill:=snappedf(shutter.size.y*smoothstep(0.10,0.37,progress),1.0)
		c.draw_rect(Rect2(shutter.position,Vector2(shutter.size.x,fill)),Color("#433641"))
		for y in range(int(shutter.position.y),int(shutter.position.y+fill),6):
			c.draw_rect(Rect2(shutter.position.x+2,y,shutter.size.x-4,4),Color("#69575c"))
			c.draw_rect(Rect2(shutter.position.x+3,y,shutter.size.x-6,1),Color("#a18375"))
	plaque_sign(c,Rect2(188,195,136,19),cam,"BAIRRO TRANQUILO...")
	plaque_sign(c,Rect2(1090,199,108,19),cam,"CANTINA  ›")

func plaque_sign(c: CanvasItem,r: Rect2,cam: Vector2,caption: String) -> void:
	if not visible(cam,r):
		return
	c.draw_rect(r,Color("#3a2d39"))
	c.draw_rect(r.grow(-2),Color("#734c45"))
	c.draw_line(r.position+Vector2(2,2),Vector2(r.end.x-2,r.position.y+2),Color("#b28b67"),1)
	c.draw_string(ThemeDB.fallback_font,r.position+Vector2(0,14),caption,HORIZONTAL_ALIGNMENT_CENTER,r.size.x,10,Color("#f4d3a0"))

func surface(c: CanvasItem,r: Rect2,ground: bool,cam: Vector2) -> void:
	if not visible(cam,r) or r.size.y<=1:
		return # Exact prop landing top is already part of its sprite.
	if ground:
		tiled(c,"masonry" if r.position.y>380 else "asphalt",r,cam)
		if r.position.y<=380:
			tiled(c,"sidewalk",Rect2(r.position,Vector2(r.size.x,10)),cam)
	else:
		tiled(c,"catwalk" if r.position.y>185 else "roof",r,cam)
	var ink:=Color("#c7aa8a") if r.position.y<=310 else Color("#98a7ab")
	c.draw_line(Vector2(maxf(cam.x-15,r.position.x),r.position.y),Vector2(minf(cam.x+655,r.end.x),r.position.y),ink,1.0)

func ladder(c: CanvasItem,r: Rect2,cam: Vector2) -> void:
	if not visible(cam,r):
		return
	for x in [r.position.x+2,r.end.x-6]:
		c.draw_rect(Rect2(x,r.position.y,4,r.size.y),Color("#67535d"))
		c.draw_rect(Rect2(x,r.position.y,1,r.size.y),Color("#c7a27e"))
	for y in range(int(r.position.y)+4,int(r.end.y)-1,12):
		c.draw_rect(Rect2(r.position.x+4,y,r.size.x-8,3),Color("#866963"))
		c.draw_rect(Rect2(r.position.x+4,y,r.size.x-8,1),Color("#deb690"))
	for y in [r.position.y+3,r.end.y-7]:
		c.draw_rect(Rect2(r.position.x+1,y,5,2),Color("#eed0a0"))
		c.draw_rect(Rect2(r.end.x-7,y,5,2),Color("#eed0a0"))

func spring(c: CanvasItem,r: Rect2,pulse: float) -> void:
	var drop:=roundf(pulse*8)
	var h:=25.0+drop
	for x in [r.position.x+7,r.end.x-9]:
		c.draw_line(Vector2(x-2,r.position.y),Vector2(x,300.0),Color("#57404a"),3.0)
		c.draw_line(Vector2(x,300.0),Vector2(x+17,r.end.y-2),Color("#876154"),2.0)
	var coords:=PackedVector2Array([r.position+Vector2(5,0),Vector2(r.end.x-6,r.position.y),Vector2(r.end.x,r.position.y+h),Vector2(r.position.x,r.position.y+h)])
	c.draw_colored_polygon(coords,Color("#63342f"))
	for i in range(7):
		var sx:=r.position.x+4+floorf(float(i)*r.size.x/7)
		var w:=floorf(r.size.x/7)-2
		c.draw_rect(Rect2(sx,r.position.y+1,w,h-3),Color("#b8664d") if i%2==0 else Color("#d7a785"))
		c.draw_rect(Rect2(sx+1,r.position.y+3,2,h-8),Color("#d88a64") if i%2==0 else Color("#efcba2"))
	c.draw_line(r.position,Vector2(r.end.x,r.position.y),Color("#f5cd94"),1.0)
	c.draw_line(r.position+Vector2(1,h-2),Vector2(r.end.x-2,r.position.y+h-2),Color("#5d3944"),2.0)

func checkpoint(c: CanvasItem,mark: Vector2,active: bool,cam: Vector2) -> void:
	if not visible(cam,Rect2(mark-Vector2(45,135),Vector2(90,135))):
		return
	native(c,"streetlamp",mark-Vector2(21,129))
	piece(c,"glow",Rect2(mark-Vector2(37,143),Vector2(74,103)),Color(0.77,1.0,0.70,0.68) if active else Color(1,0.66,0.47,0.43))
	var plaque:=Rect2(mark-Vector2(42,83),Vector2(84,20))
	plaque_sign(c,plaque,cam,"PONTO SEGURO")
	c.draw_rect(Rect2(mark-Vector2(3,7),Vector2(6,4)),Color("#a5e6ad") if active else Color("#d1a272"))

func station(c: CanvasItem,base: Vector2,index: int,active: bool,cam: Vector2,draw_valve:bool=true) -> void:
	if not visible(cam,Rect2(base-Vector2(70,100),Vector2(140,100))):
		return
	if index==2:
		if draw_valve:
			native(c,"valve",base-Vector2(28,62),Color("#bde0bc") if active else Color.WHITE)
	else:
		# Existing metal material, wall post and a visible mechanical button.
		var panel:=Rect2(base-Vector2(15,65),Vector2(30,54))
		tiled(c,"catwalk",panel,cam,Color("#9d9284"))
		c.draw_rect(Rect2(base-Vector2(8,55),Vector2(16,16)),Color("#92ba8a") if active else Color("#b96550"))
		c.draw_rect(Rect2(base-Vector2(5,52),Vector2(10,3)),Color("#e4bd78"))
	plaque_sign(c,Rect2(base-Vector2(77,133 if index==2 else 88),Vector2(154,21)),cam,Stage.LABELS[index])
	c.draw_rect(Rect2(base.x-4,base.y-71,8,4),Color("#abd698") if active else Color("#f5bd67"))

func door(c: CanvasItem,r: Rect2,ready: bool,cam: Vector2,exit := false) -> void:
	if not visible(cam,r.grow(20)):
		return
	var jamb := Rect2(r.position-Vector2(11,13),r.size+Vector2(22,13))
	c.draw_rect(jamb,Color("#4b3d49"))
	c.draw_rect(jamb.grow(-3),Color("#877062"))
	c.draw_rect(r,Color("#2b2734"))
	if ready:
		# Door recess and glimpse of lit courtyard, no collision plane at the threshold.
		c.draw_rect(Rect2(r.position+Vector2(10,12),r.size-Vector2(20,12)),Color("#655254"))
		c.draw_rect(Rect2(r.position+Vector2(18,21),r.size-Vector2(36,21)),Color("#865b52"))
		if exit:
			var core:=Rect2(r.position+Vector2(21,38),r.size-Vector2(42,38))
			c.draw_rect(core,Color("#38354a"))
			c.draw_rect(Rect2(core.position,Vector2(core.size.x,21)),Color("#a17b78"))
			var floor_path:=Rect2(core.position+Vector2(0,21),core.size-Vector2(0,21))
			tiled(c,"sidewalk",floor_path,cam,Color("#6d606c"))
			c.draw_line(Vector2(core.position.x,core.end.y-1),Vector2(core.end.x,core.end.y-1),Color("#e0b185"),1)
		piece(c,"glow",Rect2(r.position+Vector2(0,14),r.size-Vector2(0,13)),Color(1,0.82,0.64,0.47))
	else:
		piece(c,"gate",Rect2(r.get_center().x-44,r.end.y-110,88,110))
	plaque_sign(c,Rect2(r.position-Vector2(5,19),Vector2(r.size.x+10,19)),cam,"SAÍDA" if exit else ("PASSAGEM" if ready else "SEM PRESSÃO"))

func shutter(c: CanvasItem,r: Rect2,cam: Vector2) -> void:
	if not visible(cam,r):
		return
	c.draw_rect(r,Color("#3d3039"))
	c.draw_rect(r.grow(-2),Color("#876559"))
	for y in range(int(r.position.y)+4,int(r.end.y)-1,7):
		c.draw_rect(Rect2(r.position.x+3,y,r.size.x-6,4),Color("#5e444a"))
		c.draw_rect(Rect2(r.position.x+4,y,r.size.x-7,1),Color("#b79173"))
	var v:=r.get_center()+Vector2(-3,-8)
	c.draw_polyline(PackedVector2Array([v-Vector2(6,12),v+Vector2(0,1),v+Vector2(-3,7),v+Vector2(4,18)]),Color("#dfaf82"),1)
	c.draw_rect(Rect2(r.end.x-9,r.position.y+39,4,2),Color("#ebc58e"))

func fountain(c: CanvasItem,cam: Vector2,active: bool,clock: float) -> void:
	const BASE := Vector2(5160,300)
	if not visible(cam,Rect2(BASE-Vector2(9,123),Vector2(192,125))):
		return
	native(c,"fountain",BASE-Vector2(0,102))
	if not active:
		return
	var crown:=BASE+Vector2(86,-92)
	for i in range(16):
		var t := fposmod(clock*0.98+float(i)*0.101,1.0)
		var dx := (27.0+float(i%4)*5.0)*t*(-1 if i%2==0 else 1)
		var py := -33.0*sin(t*PI)+t*54.0
		var p: Vector2=(crown+Vector2(dx,py)).round()
		c.draw_rect(Rect2(p,Vector2(2,4)),Color("#a4d5c9") if i%3 else Color("#f4e5b6"))
	for j in range(4):
		var x:=BASE.x+43+float(j)*24.0
		c.draw_rect(Rect2(x,BASE.y-28,9+3*sin(clock*4+j),1),Color(0.52,0.83,0.83,0.72))

func machine(_c: CanvasItem,_platform: Rect2,_spec: Dictionary,_cam: Vector2,_held: bool) -> void:
	# No motorized traversal in F08; stairs and terraces are passable without tools.
	pass

func cantina(c: CanvasItem,cam: Vector2) -> void:
	var front: Rect2=Stage.CANTINA_FRONT
	if not visible(cam,front):
		return
	# Masonry wall, awning, open counter and kitchen recess all share y300.
	c.draw_rect(front,Color("#513f45"))
	c.draw_rect(front.grow(-5),Color("#7e5b53"))
	c.draw_rect(Rect2(front.position+Vector2(5,4),Vector2(front.size.x-10,3)),Color("#d2a37e"))
	var recess:=Rect2(front.position+Vector2(15,29),Vector2(front.size.x-30,134))
	c.draw_rect(recess,Color("#312c37"))
	c.draw_rect(Rect2(recess.position+Vector2(13,11),Vector2(recess.size.x-27,102)),Color("#52423e"))
	for x in [recess.position.x+20,recess.end.x-58]:
		piece(c,"glow",Rect2(x,recess.position.y+5,50,87),Color(1,0.74,0.44,0.64))
	for y in [recess.position.y+44,recess.position.y+71]:
		c.draw_rect(Rect2(recess.position.x+20,y,50,3),Color("#947155"))
		for i in range(5):
			var x:=recess.position.x+23+i*8
			var height:=6+i%3*3
			c.draw_rect(Rect2(x,y-height,5,height),Color("#b7a885") if i%2==0 else Color("#748d84"))
			c.draw_rect(Rect2(x+1,y-height,1,height),Color("#e1c396"))
	var canopy:=Rect2(front.position+Vector2(-4,18),Vector2(front.size.x+8,22))
	c.draw_rect(canopy,Color("#45323a"))
	for i in range(13):
		var band:=Rect2(canopy.position+Vector2(4+i*19,3),Vector2(17,15))
		c.draw_rect(band,Color("#ad674d") if i%2==0 else Color("#cfa784"))
		c.draw_rect(Rect2(band.position,Vector2(17,2)),Color("#eac199"))
	plaque_sign(c,Rect2(front.get_center().x-67,front.position.y-12,134,22),cam,"CANTINA DA PRAÇA")

func arena_cover(c: CanvasItem,cam: Vector2) -> void:
	for r: Rect2 in Stage.COVERS:
		if not visible(cam,r):
			continue
		# A stack of cafe furniture in front of the walk lane: solid only for shots.
		c.draw_rect(Rect2(r.position+Vector2(-1,3),r.size+Vector2(2,0)),Color("#2a2634"))
		c.draw_rect(r,Color("#634741"))
		c.draw_rect(r.grow(-3),Color("#986a51"))
		for y in range(int(r.position.y)+9,int(r.end.y)-2,16):
			c.draw_rect(Rect2(r.position.x+3,y,r.size.x-6,2),Color("#553b3a"))
			c.draw_rect(Rect2(r.position.x+3,y+2,r.size.x-6,1),Color("#ad7e60"))
		for px in [r.position.x+4,r.end.x-7]:
			c.draw_rect(Rect2(px,r.position.y+2,3,r.size.y-4),Color("#e1aa77"))
		c.draw_rect(Rect2(r.position,Vector2(r.size.x,3)),Color("#b99b7b"))
		c.draw_rect(Rect2(r.position+Vector2(5,6),Vector2(r.size.x-10,12)),Color("#514541"))
		c.draw_string(ThemeDB.fallback_font,r.position+Vector2(0,15),"CAFÉ",HORIZONTAL_ALIGNMENT_CENTER,r.size.x,8,Color("#dfc59e"))

func arena_shutter(c: CanvasItem,r: Rect2,cam: Vector2,closed: bool) -> void:
	if not visible(cam,r):
		return
	for x in [r.position.x-4,r.end.x+1]:
		c.draw_rect(Rect2(x,r.position.y,4,r.size.y),Color("#726061"))
		c.draw_rect(Rect2(x,r.position.y,1,r.size.y),Color("#c19772"))
	var panel:=r if closed else Rect2(r.position,Vector2(r.size.x,12))
	c.draw_rect(panel,Color("#403c48"))
	for y in range(int(panel.position.y)+4,int(panel.end.y)-1,7):
		c.draw_rect(Rect2(panel.position.x,y,panel.size.x,2),Color("#755a5c"))
		c.draw_rect(Rect2(panel.position.x+2,y,panel.size.x-4,1),Color("#aa8580"))
