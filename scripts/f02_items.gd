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
	[2430,300,"pickup",2], [4425,300,"pickup",4],
	[375,300,"pickup",5], [1848,300,"pickup",6], [3620,300,"pickup",7]
]
const RANDOM_FIRST := 5
const BARREL_WIDTH := 48.0
const BARREL_HEIGHT := 56.0
static func refresh_textures() -> void:
	if COIN == null:
		COIN=BootTexture.load_texture("res://assets/art/items/ca_item_system_001/coin_spin.png")
	if LIFE == null:
		LIFE=BootTexture.load_texture("res://assets/art/items/ca_item_system_001/life_spin.png")

static func bounds(index: int) -> Rect2:
	var spec: Array = BARRELS[index]
	return Rect2(float(spec[0])-BARREL_WIDTH*0.5,float(spec[1])-BARREL_HEIGHT,BARREL_WIDTH,BARREL_HEIGHT)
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
	# Provisional art follows the exact solid collision rectangle.
	canvas.draw_rect(rect,Color("#432d25"))
	canvas.draw_rect(rect.grow(-3.0),Color("#a76b39"))
	for u in [0.20,0.40,0.60,0.80]:
		var x: float=rect.position.x+rect.size.x*float(u)
		canvas.draw_line(Vector2(x,rect.position.y+4),Vector2(x,rect.end.y-4),Color("#70472e"),2)
	for u in [0.16,0.73]:
		var y: float=rect.position.y+rect.size.y*float(u)
		canvas.draw_rect(Rect2(rect.position.x+1,y,rect.size.x-2,7),Color("#57545a"))
		canvas.draw_line(Vector2(rect.position.x+2,y),Vector2(rect.end.x-2,y),Color("#b8a18a"),1)
	canvas.draw_line(rect.position+Vector2(1,1),Vector2(rect.end.x-1,rect.position.y+1),Color("#d8b17c"),2)
	canvas.draw_string(ThemeDB.fallback_font,rect.position+Vector2(rect.size.x*0.5-5,rect.size.y*0.55),"?",HORIZONTAL_ALIGNMENT_LEFT,-1,16,Color("#ffe7a5"))
