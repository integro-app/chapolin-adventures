extends RefCounted
# CA-F02-CINEMATIC-002: presentation-only, fixed world coordinates.
# No per-frame nodes, random allocation, timers or collision geometry.
const SFX := ["studio_motor","studio_dock","studio_impact","studio_projector"]
const RATE := 22050
const LIMIT := 0.24
const LAMPS := [Vector3(320,36,300),Vector3(1050,30,300),Vector3(1875,-238,-56),Vector3(2170,-180,62),Vector3(2700,28,300),Vector3(3010,365,600),Vector3(4475,32,300),Vector3(5095,-170,40)]

static func visible(x: float,y: float,w: float,h: float,camera: float,camera_y: float) -> bool:
	return Rect2(x,y,w,h).intersects(Rect2(camera-180.0,camera_y-120.0,1000,600))

static func beam_tip(clock: float,index: int) -> float:
	return sin(clock*0.65+float(index)*1.7)*36.0

static func gear(canvas: CanvasItem,c: Vector2,r: float,angle: float) -> void:
	canvas.draw_circle(c,r+2.0,Color("#40323c"))
	for i in range(8):
		var a: float = angle+TAU*float(i)/8.0
		var d := Vector2(cos(a),sin(a))
		canvas.draw_line(c+d*(r-1.0),c+d*(r+2.0),Color("#bd946a"),3.0)
	canvas.draw_circle(c,r,Color("#8a6754"))
	canvas.draw_arc(c,r-1.0,PI,TAU,16,Color("#d3ad7e"),1.0)
	for i in range(3):
		var a: float = angle+TAU*float(i)/3.0
		var d := Vector2(cos(a),sin(a))
		canvas.draw_line(c+d*2.0,c+d*(r-2.0),Color("#d5b58f"),1.5)
	canvas.draw_circle(c,2.0,Color("#4b3940"))

static func draw_curtain(canvas: CanvasItem,art,x: float,clock: float) -> void:
	# Hang the fabric in the background, away from collision decks.
	var tex: Texture2D = art.textures.get("curtain_open") as Texture2D
	var y := -7.0
	var w := 104.0
	var h := 162.0
	if tex!=null:
		# Horizontal source strips keep the top fixed, sway increases near the hem.
		for i in range(12):
			var shift: float = sin(clock*1.3+float(i)*0.28+x*0.003)*4.0*float(i)/11.0
			canvas.draw_texture_rect_region(tex,Rect2(x-w*0.5+shift,y+float(i)*h/12.0,w,h/12.0+0.4),Rect2(0,float(i)*tex.get_height()/12.0,tex.get_width(),float(tex.get_height())/12.0),Color(0.66,0.54,0.56),false,true)
	else:
		for side in [-1.0,1.0]:
			var pts := PackedVector2Array([Vector2(x+side*8,y),Vector2(x+side*52,y),Vector2(x+side*48+beam_tip(clock,2)*0.12,y+h),Vector2(x+side*34+beam_tip(clock,2)*0.12,y+h)])
			canvas.draw_colored_polygon(pts,Color("#57323e"))
			for i in range(3):
				var xx: float = x+side*(14.0+float(i)*12.0)
				canvas.draw_line(Vector2(xx,y),Vector2(x+side*(33.0+float(i)*6.0)+beam_tip(clock,2)*0.12,y+h),Color("#7b4549"),2.0)
	canvas.draw_rect(Rect2(x-56,y-4,112,5),Color("#73564e"))

static func draw_background(canvas: CanvasItem,art,camera: float,camera_y: float,clock: float,lights: Array[bool],legacy_lamps: bool=true) -> void:
	for x in [750.0,1650.0,2600.0,3800.0,4760.0]:
		if art.depth_ready:
			continue # curated depth pack already owns curtains
		if art.scenic_ready and (x==4760.0 or (art.has("sc_wall_backstage") and art.textures["sc_wall_backstage"].get_width()>art.textures["sc_wall_backstage"].get_height()*4)):
			continue # New theater already has a curtain; do not double it.
		if visible(x-60,-15,120,180,camera,camera_y):
			draw_curtain(canvas,art,x,clock)
	if not legacy_lamps:
		return
	for i in range(LAMPS.size()):
		var lamp: Vector3 = LAMPS[i]
		if not visible(lamp.x-125,lamp.y-32,250,lamp.z-lamp.y+40,camera,camera_y):
			continue
		var on: bool = true
		if i==2 or i==3:
			on=lights.size()>i and lights[i]
		var tint := Color("#edc28d") if on else Color("#77656d")
		var lens := Vector2(lamp.x,lamp.y)
		if not art.piece(canvas,"cin_stage_lamp",Rect2(lens-Vector2(13,29),Vector2(26,39)),Color(0.78,0.72,0.72) if on else Color(0.38,0.36,0.40)):
			canvas.draw_rect(Rect2(lens-Vector2(10,12),Vector2(20,14)),Color("#493b45"))
		canvas.draw_circle(lens,3.0,tint)
		if not on:
			continue
		var tip: float = lamp.x+beam_tip(clock,i)
		var alpha: float = 0.047+sin(clock*1.1+float(i))*0.009
		canvas.draw_colored_polygon(PackedVector2Array([lens-Vector2(4,0),lens+Vector2(4,0),Vector2(tip+65,lamp.z),Vector2(tip-65,lamp.z)]),Color(1.0,0.79,0.48,alpha))
		canvas.draw_circle(lens,9.0,Color(1.0,0.77,0.42,0.08))
		# Five motes per visible beam, behind the player; deterministic and subdued.
		for k in range(5):
			var u: float = fposmod(float(k)*0.237+clock*0.035+float(i)*0.13,1.0)
			var xx: float = lerpf(lamp.x,tip,u)+sin(float(k)*2.7+clock*0.5)*u*45.0
			var yy: float = lerpf(lamp.y+8.0,lamp.z-6.0,u)
			canvas.draw_circle(Vector2(roundf(xx),roundf(yy)),1.0,Color(0.98,0.84,0.61,0.12+u*0.10))

static func draw_projector(canvas: CanvasItem,art,clock: float,on: bool) -> void:
	# Sprite from CINEMATIC 001 has a baked beam; crop body and generate the beam separately.
	var body := Rect2(4794,199,66,74)
	var tex: Texture2D = art.textures.get("cin_projector") as Texture2D if art!=null else null
	if tex!=null:
		canvas.draw_texture_rect_region(tex,body,Rect2(0,0,float(tex.get_width())*0.68,tex.get_height()),Color(0.90,0.85,0.80),false,true)
	else:
		canvas.draw_rect(Rect2(4805,233,37,40),Color("#49434c"))
		canvas.draw_rect(Rect2(4808,236,31,32),Color("#806b5d"))
		canvas.draw_rect(Rect2(4840,235,15,10),Color("#a18a6c"))
	var spin: float = clock*4.1 if on else 0.0
	gear(canvas,Vector2(4815,213),11.0,spin)
	gear(canvas,Vector2(4843,213),11.0,-spin)
	canvas.draw_circle(Vector2(4859,239),4.0,Color("#f7d897") if on else Color("#7a6760"))
	if not on:
		return
	var glow: float = 0.08+0.012*sin(clock*11.0)
	canvas.draw_colored_polygon(PackedVector2Array([Vector2(4859,234),Vector2(4885,78),Vector2(4885,201),Vector2(4859,245)]),Color(1.0,0.89,0.62,glow))
	canvas.draw_circle(Vector2(4859,239),11.0,Color(1,0.79,0.42,0.08))
	# Dust travels through the projection cone, never in front of the hero.
	for i in range(8):
		var u: float = fposmod(float(i)*0.137+clock*0.08,1.0)
		var yy: float = lerpf(240.0,86.0+float(i%4)*33.0,u)
		canvas.draw_circle(Vector2(4859+u*26.0,yy),1.0,Color(1,0.92,0.69,0.23))
	# Slow film scratches confined to the frame; no flashing/full-screen strobe.
	for i in range(3):
		var xx: float = 4900.0+fposmod(clock*16.0+float(i)*69.0,220.0)
		canvas.draw_line(Vector2(xx,89),Vector2(xx,192),Color(0.48,0.40,0.31,0.10),1.0)

static func crossed_period(before: float,after: float,period: float,offset: float,at: float) -> bool:
	if period<=0.0 or after<=before:
		return false
	return floori((before+offset-at)/period)<floori((after+offset-at)/period)

static func machine_event(spec: Dictionary,before: float,after: float) -> String:
	var vertical: bool = String(spec.get("axis","x"))=="y"
	var dist: float = absf(float(spec.get("max_y",spec["y"]))-float(spec.get("min_y",spec["y"]))) if vertical else absf(float(spec["max_x"])-float(spec["min_x"]))
	var travel: float = maxf(0.1,dist/maxf(1.0,float(spec["speed"])))
	var dwell: float = maxf(0.2,float(spec.get("dwell",1.0)))
	var period: float = 2.0*(travel+dwell)
	var offset: float = float(spec.get("offset",0.0))
	if crossed_period(before,after,period,offset,dwell+travel) or crossed_period(before,after,period,offset,period):
		return "studio_dock"
	if crossed_period(before,after,period,offset,dwell) or crossed_period(before,after,period,offset,2.0*dwell+travel):
		return "studio_motor"
	return ""

static func nearby(c: Vector2,hero: Vector2) -> bool:
	return absf(c.x-hero.x)<=175.0 and absf(c.y-hero.y)<=160.0

static func sound(name: String) -> AudioStreamWAV:
	# Original synthesized foley, short mono PCM, generated only at setup.
	var duration: float = 0.36 if name=="studio_motor" else (0.52 if name=="studio_projector" else 0.20)
	var n: int = roundi(duration*RATE)
	var pcm := PackedByteArray()
	pcm.resize(n*2)
	var phase := 0.0
	var noise_seed := 23
	for i in range(n):
		var t: float = float(i)/RATE
		var u: float = t/duration
		var attack: float = minf(1.0,t/0.012)
		var fade: float = minf(1.0,(duration-t)/0.06)
		noise_seed=(noise_seed*16807)%2147483647
		var noise: float = float(noise_seed)/2147483647.0*2.0-1.0
		var hz: float = 78.0+u*36.0 if name=="studio_motor" else (95.0+u*27.0 if name=="studio_projector" else 175.0*(1.0-u)+43.0)
		phase+=TAU*hz/RATE
		var sample: float = 0.0
		if name=="studio_motor":
			sample=sin(phase)*0.32+sin(phase*3.0)*0.09+noise*0.12
		elif name=="studio_projector":
			sample=(sin(phase)*0.20+noise*0.24)*(0.58+0.42*sin(t*TAU*18.0))
		else:
			var decay: float = exp(-u*4.0)
			sample=(sin(phase)*0.30+noise*(0.42 if name=="studio_impact" else 0.16)+sin(phase*4.1)*0.10)*decay
		pcm.encode_s16(i*2,roundi(clampf(sample*attack*fade,-1.0,1.0)*18000.0))
	var wav := AudioStreamWAV.new()
	wav.format=AudioStreamWAV.FORMAT_16_BITS
	wav.mix_rate=RATE
	wav.stereo=false
	wav.data=pcm
	return wav
