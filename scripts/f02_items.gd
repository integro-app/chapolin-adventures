extends RefCounted
const BootTexture = preload("res://scripts/safe_texture.gd")
# CA-ITEM-SYSTEM-001. F02 candidate; pure loot/atlas logic.
const CELL := 28
const FRAMES := 8
const FPS := 10.0
static var COIN: Texture2D = BootTexture.load_texture("res://assets/art/items/ca_item_system_001/coin_spin.png")
static var LIFE: Texture2D = BootTexture.load_texture("res://assets/art/items/ca_item_system_001/life_spin.png")
# Existing mission reels and two food pickups; three optional surprise barrels.
# [feet_x, feet_y, reward group, index]. Stable indices, never reroll on respawn.
const BARRELS := [
	[1290,110,"film",0], [5000,40,"film",1],
	[2400,300,"pickup",2], [4435,300,"pickup",4],
	[380,300,"pickup",5], [1740,300,"pickup",6], [3620,300,"pickup",7]
]
const RANDOM_FIRST := 5
static func refresh_textures() -> void:
	if COIN == null:
		COIN=BootTexture.load_texture("res://assets/art/items/ca_item_system_001/coin_spin.png")
	if LIFE == null:
		LIFE=BootTexture.load_texture("res://assets/art/items/ca_item_system_001/life_spin.png")

static func bounds(index: int) -> Rect2:
	var spec: Array = BARRELS[index]
	return Rect2(float(spec[0])-17.0,float(spec[1])-40.0,34.0,40.0)
static func reward_available(broken: Array[bool], group: String, index: int) -> bool:
	for i in range(BARRELS.size()):
		var spec: Array = BARRELS[i]
		if String(spec[2])==group and int(spec[3])==index:
			return i<broken.size() and broken[i]
	return true
static func random_kind(rng: RandomNumberGenerator) -> int:
	var roll: int = rng.randi_range(0,99)
	if roll<35: return 4 # common sandwich
	if roll<45: return 5 # full heal
	if roll<50: return 6 # extra life
	if roll<60: return 1 # hammer
	if roll<70: return 2 # horn
	if roll<80: return 7 # nano
	return 8 # 10 CH coins
static func frame(clock: float, x: float) -> int:
	return posmod(floori(clock*FPS+x*0.025),FRAMES)
static func draw_spin(canvas: CanvasItem, pos: Vector2, clock: float, life: bool = false, size: float = 28.0, tint: Color = Color.WHITE) -> void:
	var tex: Texture2D = LIFE if life else COIN
	if tex == null:
		# Distinct fallback symbols preserve the collectible meaning even without an atlas.
		var spin: float = maxf(0.22,absf(cos(float(frame(clock,pos.x))*TAU/float(FRAMES))))
		var w: float = size*0.72*spin
		var h: float = size*0.72
		var outline: Rect2=Rect2(pos-Vector2(w,h)*0.5,Vector2(w,h))
		canvas.draw_rect(outline,Color("#8c4d2b"))
		canvas.draw_rect(outline.grow(-1),Color("#d94b51") if life else Color("#e8b84e"))
		if spin>0.55:
			canvas.draw_string(ThemeDB.fallback_font,pos+Vector2(-5,3),"+" if life else "CH",HORIZONTAL_ALIGNMENT_LEFT,-1,8,Color("#fff2be"))
		return
	var region := Rect2(float(frame(clock,pos.x)*CELL),0,CELL,CELL)
	canvas.draw_texture_rect_region(tex,Rect2(pos-Vector2.ONE*size*0.5,Vector2.ONE*size),region,tint,false,true)
static func draw_barrel(canvas: CanvasItem, rect: Rect2) -> void:
	# Blockout prop, wood/hoops; does not masquerade as a solid platform.
	canvas.draw_rect(rect.grow(-1),Color("#432d25"))
	canvas.draw_rect(Rect2(rect.position+Vector2(3,2),Vector2(28,36)),Color("#a76b39"))
	for dx in [7.0,14.0,22.0,29.0]:
		canvas.draw_line(rect.position+Vector2(dx,4),rect.position+Vector2(dx,36),Color("#70472e"),2)
	for dy in [7.0,29.0]:
		canvas.draw_rect(Rect2(rect.position+Vector2(1,dy),Vector2(32,5)),Color("#57545a"))
		canvas.draw_line(rect.position+Vector2(2,dy),rect.position+Vector2(32,dy),Color("#b8a18a"),1)
	canvas.draw_string(ThemeDB.fallback_font,rect.position+Vector2(11,25),"?",HORIZONTAL_ALIGNMENT_LEFT,-1,13,Color("#ffe7a5"))
