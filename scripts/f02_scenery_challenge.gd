extends RefCounted
# Optional one-way stage scenery. Timers are local to a life, never to loot.
const DECKS := [Rect2(1930,62,90,14),Rect2(3170,475,40,14)]
const WARNING_TIME := 0.85
const RECOVERY_TIME := 3.5
const CURTAIN_PANEL := 1
const CURTAIN := Rect2(4515,140,70,105)

static func draw_deck(canvas: CanvasItem,rect: Rect2,age: float) -> void:
	var shake: float=sin(age*48.0)*1.6 if age>0.0 else 0.0
	var r:=Rect2(rect.position+Vector2(shake,0),rect.size)
	canvas.draw_rect(r,Color("#392b28"))
	canvas.draw_rect(r.grow(-2),Color("#b4804e"))
	canvas.draw_line(r.position+Vector2(0,2),r.position+Vector2(r.size.x,2),Color("#e7bc80"),2)
	var count: int=maxi(1,ceili(r.size.x/18.0))
	for i in range(count):
		var x: float=r.position.x+r.size.x*float(i)/float(count)
		canvas.draw_line(Vector2(x+2,r.position.y+2),Vector2(x+7,r.end.y-2),Color("#664331"),1)
	if age>0.0:
		var c:=r.get_center()
		canvas.draw_line(c-Vector2(4,6),c+Vector2(2,0),Color("#442922"),2)
		canvas.draw_line(c+Vector2(2,0),c-Vector2(2,-6),Color("#442922"),2)
		canvas.draw_string(ThemeDB.fallback_font,c+Vector2(-4,-9),"!",HORIZONTAL_ALIGNMENT_LEFT,-1,12,Color("#ffcc70"))

static func draw_curtain(canvas: CanvasItem,opened: bool) -> void:
	var r: Rect2=CURTAIN
	canvas.draw_line(r.position+Vector2(-5,0),Vector2(r.end.x+5,r.position.y),Color("#b49a73"),4)
	var width: float=12.0 if opened else r.size.x
	var cloth:=Rect2(r.position,Vector2(width,r.size.y))
	canvas.draw_rect(cloth,Color("#4b2536"))
	for i in range(ceili(width/8.0)):
		var x: float=r.position.x+float(i)*8.0
		canvas.draw_rect(Rect2(x,r.position.y+3,minf(4.0,cloth.end.x-x),r.size.y-6),Color("#a44a59"))
	canvas.draw_line(cloth.position+Vector2(0,cloth.size.y-4),cloth.end-Vector2(0,4),Color("#c49257"),2)
	if not opened:
		canvas.draw_line(Vector2(r.end.x-6,r.position.y+14),Vector2(r.end.x-6,r.end.y-8),Color("#e1b969"),1)
