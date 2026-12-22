extends "res://scripts/f08_bairro_art.gd"
const F09 = preload("res://scripts/stage_f09.gd")
const Cast09 = preload("res://scripts/tutorial_cast.gd")
const DIR := "res://assets/art/f09/"
const FILES := {
	"sky":"backgrounds/far/sky.png","skyline":"backgrounds/mid/skyline.png",
	"facade":"backgrounds/near/facade.png","kitchen":"backgrounds/near/kitchen.png",
	"service":"backgrounds/near/service.png","cellar":"backgrounds/near/cellar.png","roof_house":"backgrounds/near/roof_house.png",
	"stone":"tiles/stone.png","wood":"tiles/wood.png","slate":"tiles/slate.png","brick":"tiles/brick.png","iron":"tiles/iron.png",
	"cabinet":"props/cabinet.png","bucket":"props/bucket.png","drain":"props/drain.png","pipe":"props/pipe.png",
	"valve":"props/valve.png","pendant":"props/pendant.png","chimney":"props/chimney.png","trapdoor":"props/trapdoor.png",
	"shutter":"props/shutter.png","glow":"fx/windowglow.png"
}
const Walls := [
	[0,"facade"],[365,"kitchen"],[748,"kitchen"],[1130,"service"],[1515,"facade"],[1920,"service"],
	[2303,"service"],[2688,"facade"],[3040,"roof_house"],[3420,"roof_house"],[3804,"roof_house"],
	[4188,"roof_house"],[4570,"service"],[4954,"roof_house"],[5338,"facade"],[5722,"kitchen"],[6106,"facade"]
]
const Buckets := [420,898,1003,1325,1568,4660,4786,5662,6033]
const Lamps := [352,624,1010,1419,1850,2110,2434,2711,3004,3301,3545,4210,4485,4876,5284,5710,5995,6248]

func prepare() -> void:
	if prepared:
		return
	for key in FILES:
		var path: String=DIR+String(FILES[key])
		if ResourceLoader.exists(path):
			var t:=load(path) as Texture2D
			if t:
				textures[key]=t
		elif FileAccess.file_exists(path):
			var src:=Image.load_from_file(ProjectSettings.globalize_path(path))
			if src and not src.is_empty():
				textures[key]=ImageTexture.create_from_image(src)
	prepared=textures.size()==FILES.size()

func background(c: CanvasItem,cam: Vector2) -> void:
	c.draw_set_transform(Vector2.ZERO,0,Vector2.ONE)
	c.draw_rect(Rect2(0,0,640,360),Color("#1b2430"))
	native(c,"sky",Vector2(-floorf(cam.x*0.12),-10-floorf(cam.y*0.07)))
	native(c,"skyline",Vector2(-floorf(cam.x*0.26),52-floorf(cam.y*0.36)))

func architecture(c: CanvasItem,cam: Vector2,_hero: Vector2) -> void:
	for item in Walls:
		var r:=Rect2(float(item[0]),80,384,220)
		if visible(cam,r):
			piece(c,String(item[1]),r,Color("#ddcabd") if float(item[0])<1750 else Color("#bec5cb"))
	for x in [1638,2150,2662]:
		var rr:=Rect2(x,308,512,224)
		if visible(cam,rr):
			piece(c,"cellar",rr,Color("#9db3ba"))
	for d in F09.decks():
		var base_y:=500.0 if d.position.y>300.0 else 300.0
		if visible(cam,Rect2(d.position,Vector2(d.size.x,base_y-d.position.y))):
			var end_y:=float(d.end.y)
			if d.position.y<=155:
				tiled(c,"brick",Rect2(d.position.x+10,end_y,d.size.x-20,maxf(1.0,base_y-2.0-end_y)),cam,Color(0.71,0.63,0.70,0.34))
			for px in [d.position.x+12,d.end.x-20]:
				var r:=Rect2(px,end_y,6,maxf(1,base_y-2.0-end_y))
				tiled(c,"wood",r,cam,Color("#977d72"))
	# Iron service balcony catches short rope releases and leads to the roof ladder.
	var balcony := Rect2(4095,219,274,18)
	if visible(cam,balcony):
		for x in [4114,4348]:
			c.draw_line(Vector2(x,balcony.end.y),Vector2(x+16,267),Color("#71686c"),4)
			c.draw_rect(Rect2(x+13,264,8,6),Color("#90777a"))
	for x in Lamps:
		var basement: bool=x in [1850,2110,2434,2711,3004]
		var y:=346.0 if basement else 155.0
		if visible(cam,Rect2(float(x)-47,y,94,126)):
			piece(c,"glow",Rect2(float(x)-45,y+33,90,116),Color(1.0,0.72,0.44,0.52))
			native(c,"pendant",Vector2(float(x)-19,y))
	for x in Buckets:
		var position:=Vector2(float(x)-18,265)
		if visible(cam,Rect2(position,Vector2(37,35))):
			native(c,"bucket",position)
	for x in [1927,2214,2381,2671,2890]:
		if visible(cam,Rect2(x,396,44,104)):
			native(c,"pipe",Vector2(x,396))
	for x in [3500,3710,4200,4968,5350]:
		var roof_y:=150.0 if x<3950 else 120.0
		if visible(cam,Rect2(x,roof_y-100,75,100)):
			native(c,"chimney",Vector2(x,roof_y-100))
	for prop in F09.SUPPORTS:
		if visible(cam,prop.art):
			piece(c,String(prop.asset),prop.art)
	# Gantry ends are supported by actual slate roofs, above the rope axis.
	if visible(cam,Rect2(3860,-95,340,145)):
		for x in [3891,4171]:
			tiled(c,"wood",Rect2(x,-91,10,211 if x>4000 else 241),cam)
		tiled(c,"wood",Rect2(3868,-61,332,20),cam)
		c.draw_rect(Rect2(4016,-44,8,18),Color("#846f72"))
	for ventil in [Rect2(1667,294,62,16),Rect2(3040,294,62,16)]:
		if visible(cam,ventil):
			piece(c,"trapdoor",ventil)
	if visible(cam,Rect2(290,177,110,123)):
		Cast09.draw_checkpoint_idle(c,0,F09.TENANT,93.0,-1.0)
		plaque_sign(c,Rect2(278,169,120,21),cam,"MORADORA")
	if visible(cam,Rect2(5897,170,102,130)):
		Cast09.draw_ambient_worker(c,F09.LANDLORD,108.0,-1.0,Color("#d9c2af"))
		plaque_sign(c,Rect2(5887,165,120,21),cam,"SENHORIO")
	plaque_sign(c,Rect2(1534,228,125,21),cam,"GALERIA  ↓")
	plaque_sign(c,Rect2(2266,413,126,19),cam,"CAIXA  →  PLACA")
	plaque_sign(c,Rect2(2546,389,99,19),cam,"ARMÁRIO  ↑")
	plaque_sign(c,Rect2(3938,26,158,19),cam,"TRAVESSIA PELA CORDA")
	plaque_sign(c,Rect2(4230,208,118,19),cam,"ESCADA SEGURA  ↑")

func surface(c: CanvasItem,r: Rect2,ground: bool,cam: Vector2) -> void:
	if r.size.y<=1 or not visible(cam,r):
		return
	var key := ("brick" if r.position.y>390 else ("wood" if r.position.x<1700 else "stone")) if ground else ("iron" if r.position.y>180 else "slate")
	tiled(c,key,r,cam)
	c.draw_line(Vector2(maxf(cam.x-12,r.position.x),r.position.y),Vector2(minf(cam.x+651,r.end.x),r.position.y),Color("#bba489") if ground else Color("#a8b9c1"),1)

func machine(c: CanvasItem,r: Rect2,spec: Dictionary,cam: Vector2,_held: bool) -> void:
	if not visible(cam,Rect2(4719,74,158,68)):
		return
	c.draw_rect(Rect2(float(spec.min_x)-18,96,float(spec.max_x-spec.min_x)+104,5),Color("#6d686f"))
	c.draw_rect(Rect2(float(spec.min_x)-18,95,float(spec.max_x-spec.min_x)+104,1),Color("#b49a8c"))
	for x in [r.position.x+9,r.end.x-10]:
		c.draw_rect(Rect2(x,98,4,23),Color("#987e75"))
	surface(c,r,false,cam)

func station(c: CanvasItem,base: Vector2,index: int,active: bool,cam: Vector2,draw_valve:bool=true) -> void:
	if not visible(cam,Rect2(base-Vector2(72,92),Vector2(144,94))):
		return
	if index<2 and draw_valve:
		native(c,"valve",base-Vector2(28,62),Color("#b3d6ac") if active else Color.WHITE)
	var caption: String = F09.LABELS[index] if not active else ["VÁLVULA FECHADA","TELHADO VEDADO","VISTORIA FEITA"][index]
	plaque_sign(c,Rect2(base-Vector2(80,76 if index==2 else 88),Vector2(160,21)),cam,caption)
	c.draw_rect(Rect2(base.x-3,base.y-6,6,4),Color("#a5ce9b") if active else Color("#dfad69"))

func gate(c: CanvasItem,r: Rect2,opened: bool,cam: Vector2,label: String) -> void:
	if not visible(cam,r.grow(12)):
		return
	tiled(c,"brick",Rect2(r.position-Vector2(8,10),Vector2(r.size.x+16,r.size.y+10)),cam)
	c.draw_rect(r,Color("#302d38"))
	if not opened:
		for x in range(int(r.position.x)+6,int(r.end.x)-2,9):
			c.draw_rect(Rect2(x,r.position.y+3,4,r.size.y-4),Color("#7e858d"))
			c.draw_rect(Rect2(x,r.position.y+4,1,r.size.y-7),Color("#a6aaa0"))
	else:
		c.draw_rect(Rect2(r.position+Vector2(8,8),r.size-Vector2(16,8)),Color("#735e61"))
		c.draw_rect(Rect2(r.position+Vector2(11,r.size.y-3),Vector2(r.size.x-22,3)),Color("#b79275"))
	plaque_sign(c,Rect2(r.get_center().x-64,r.position.y-18,128,20),cam,label)

func roof_beam(c: CanvasItem,r: Rect2,cam: Vector2) -> void:
	if visible(cam,r):
		tiled(c,"wood",r,cam,Color("#cdab95"))
		c.draw_line(Vector2(r.position.x,r.end.y-1),r.end-Vector2(0,1),Color("#bd9e7d"),2)
		for x in [r.position.x+7,r.end.x-8]:
			c.draw_rect(Rect2(x,150,3,r.position.y-150),Color("#887778"))
		plaque_sign(c,Rect2(r.get_center().x-47,r.position.y+1,94,16),cam,"PASSE BAIXO")

func pressure(c: CanvasItem,r: Rect2,pressed: bool,cam: Vector2) -> void:
	if visible(cam,r):
		c.draw_rect(Rect2(r.position-Vector2(0,3),r.size+Vector2(0,3)),Color("#493747"))
		c.draw_rect(Rect2(r.position+Vector2(1,0 if pressed else -2),Vector2(r.size.x-2,3)),Color("#97bd93") if pressed else Color("#dca66d"))

func foliage_rain(c: CanvasItem,cam: Vector2,clock: float) -> void:
	# Exterior only, clipped to a few discrete lanes. Deliberately not a flood overlay.
	if cam.y>150.0:
		return
	var scatter := Vector2(floorf(cam.x/160.0)*160.0,-180)
	for i in range(31):
		var x:=scatter.x+float((i*67)%820)-70
		if x<320 or x>2965:
			var py: float=fposmod((clock*143.0+float(i*37)),386.0)+cam.y-17
			c.draw_line(Vector2(x,py),Vector2(x-4,py+12),Color(0.62,0.73,0.79,0.28),1)

static func drop_state(spec: Dictionary,clock: float) -> Dictionary:
	var age:=fposmod(clock+float(spec.offset),float(spec.period))
	var x:=float(spec.x)
	var source:=float(spec.source)
	var ground_y:=float(spec.floor)
	if age<1.30:
		return {"phase":"idle","position":Vector2(x,source)}
	if age<2.16:
		return {"phase":"warning","position":Vector2(x,source)}
	var falling:=age-2.16
	var y:=source+falling*falling*485.0
	if y>=ground_y-6:
		return {"phase":"settle","position":Vector2(x,ground_y-5)}
	return {"phase":"live","position":Vector2(x,y)}

static func hazard_hit(body: Rect2,feet: Vector2,clock: float,flags: Array) -> Vector2:
	for spec in F09.DRIPS:
		var section:=int(spec.section)
		if section>=0 and flags.size()>section and flags[section]:
			continue
		if absf(feet.y-float(spec.floor))>83.0 or absf(feet.x-float(spec.x))>40.0:
			continue
		var state:=drop_state(spec,clock)
		var pos: Vector2=state.position
		if state.phase=="live" and body.intersects(Rect2(pos-Vector2(11,6),Vector2(22,15))):
			return pos
	return Vector2.INF

func leaks(c: CanvasItem,cam: Vector2,clock: float,flags: Array) -> void:
	for spec in F09.DRIPS:
		var x:=float(spec.x)
		var src:=float(spec.source)
		var floor_y:=float(spec.floor)
		if not visible(cam,Rect2(x-33,src-37,66,floor_y-src+40)):
			continue
		var section:=int(spec.section)
		var dry: bool=section>=0 and flags.size()>section and bool(flags[section])
		c.draw_rect(Rect2(x-18,src-4,36,6),Color("#52606e"))
		c.draw_rect(Rect2(x-18,src-4,36,1),Color("#a2a397"))
		if floor_y>300.0:
			native(c,"bucket",Vector2(x-18,floor_y-35))
		if dry:
			c.draw_rect(Rect2(x-5,src-5,10,2),Color("#a9c9a6"))
			continue
		var s:=drop_state(spec,clock)
		if s.phase=="warning":
			for j in range(4):
				var py:=src+fposmod(clock*84.0+float(j*13),57.0)
				c.draw_rect(Rect2(x-7+j*4,roundf(py),2,6),Color("#b9d8d5"))
			c.draw_rect(Rect2(x-13,src-6,26,2),Color("#e4ad73"))
		elif s.phase=="live":
			var pos: Vector2=s.position
			c.draw_colored_polygon(PackedVector2Array([pos+Vector2(-9,6),pos+Vector2(-6,-1),pos+Vector2(-2,-14),pos+Vector2(4,-3),pos+Vector2(10,7),pos+Vector2(4,11),pos+Vector2(-4,11)]),Color("#739fae"))
			c.draw_line(pos+Vector2(-4,3),pos+Vector2(-2,-5),Color("#d1e3db"),2)
		elif s.phase=="settle":
			for j in range(5):
				var off: float=(float(j)-2.0)*(5.5+2.0*sin(clock*12.0))
				c.draw_rect(Rect2(roundf(x+off),floor_y-7-float(j%2)*3,3,2),Color("#94c1c4"))
