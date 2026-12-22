extends RefCounted
# F02 presentation and combat tuning. No changes to the hero's physics constants.
const WALL_SPEED := 0.24
const FEATURE_SPEED := 0.16
const LIFT_CLEARANCE := 132.0

static func lift_cabin(deck: Rect2) -> Rect2:
	return Rect2(deck.position-Vector2(0,LIFT_CLEARANCE),Vector2(deck.size.x,LIFT_CLEARANCE+deck.size.y))

static func ladder(canvas: CanvasItem,rect: Rect2) -> void:
	# Continuous rails and globally aligned rungs; transparent gaps, no repeated opaque atlas.
	var x: float = rect.position.x
	var r: float = rect.end.x
	var top: float = rect.position.y
	var bottom: float = rect.end.y
	for rail in [x+1.0,r-5.0]:
		canvas.draw_rect(Rect2(rail,top,4,rect.size.y),Color("#48333a"))
		canvas.draw_rect(Rect2(rail+1,top,2,rect.size.y),Color("#b58b65"))
		canvas.draw_rect(Rect2(rail+1,top,1,rect.size.y),Color("#ddbd8e"))
	var first: int = ceili((top+2.0)/12.0)
	var last: int = floori((bottom-3.0)/12.0)
	for i in range(first,last+1):
		var y: float = float(i)*12.0
		canvas.draw_rect(Rect2(x+4,y,r-x-8,3),Color("#674b43"))
		canvas.draw_rect(Rect2(x+4,y,r-x-8,1),Color("#c7a17b"))
		canvas.draw_rect(Rect2(x+4,y+1,2,2),Color("#8e6d59"))

static func profile(base: Dictionary,kind: String,index: int) -> Dictionary:
	var p: Dictionary = base.duplicate()
	if kind=="capanga_leve":
		p["walk_speed"]=34.0+float(index%3)*5.0
		p["chase_speed"]=66.0+float(index%3)*4.0
		p["alert_range"]=118.0+float(index%3)*12.0
		p["attack_range"]=32.0
		p["attack_windup"]=0.58 if index in [2,7] else 0.46
		p["attack_cooldown"]=1.35
		p["post_attack_recovery"]=0.45
		p["attack_hit_height"]=56.0
		p["attack_hit_bottom_offset"]=25.0
		p["preferred_range"]=29.0
	else:
		p["walk_speed"]=30.0+float(index%3)*3.0
		p["chase_speed"]=49.0
		p["alert_range"]=150.0
		p["attack_range"]=42.0
		p["attack_windup"]=0.74
		p["attack_cooldown"]=1.85
		p["post_attack_recovery"]=0.62
		p["attack_hit_height"]=72.0
		p["attack_hit_bottom_offset"]=4.0
		p["preferred_range"]=38.0
	# Keep the same actor IDs, HP, damage and cast atlas mapping.
	p["role"]="patrol"
	if index==0:
		# First encounter: teach the attack tell and counter without weakening later actors.
		p["attack_windup"]=0.64
		p["post_attack_recovery"]=0.64
		p["chase_speed"]=60.0
		p["attack_cooldown"]=1.55
	if index in [2,7]:
		p["role"]="ambush"
		p["attack_windup"]=0.65
		p["post_attack_recovery"]=0.62
	elif index in [4,5,10]:
		p["role"]="skittish"
		p["chase_speed"]=58.0
		p["attack_windup"]=0.52
		p["post_attack_recovery"]=0.65
		p["retreat_speed"]=44.0
		p["retreat_range"]=58.0
	elif index in [8,11]:
		p["role"]="guard"
		p["walk_speed"]=26.0
		p["chase_speed"]=44.0
		p["attack_range"]=48.0
		p["attack_windup"]=0.86
		p["post_attack_recovery"]=0.82
		p["attack_cooldown"]=2.05
		p["preferred_range"]=42.0
	# A última sessão mistura defesa atrás da carga e punição legível.
	if index==11:
		p["chase_speed"]=53.0
		p["attack_windup"]=0.79
		p["post_attack_recovery"]=0.94
	return p

# A waist-level obstacle blocks melee sight across its solid span.
static func lane_clear(a: Vector2,b: Vector2,barriers: Array[Rect2]) -> bool:
	var lo: float=minf(a.x,b.x)
	var hi: float=maxf(a.x,b.x)
	if hi-lo<0.1:
		return true
	var waist: float=a.y-32.0
	for rect in barriers:
		if waist>=rect.position.y and waist<rect.end.y and rect.position.x<hi and rect.end.x>lo:
			return false
	return true

static func clamp_patrol_x(feet: Vector2,target: float,half_width: float,barriers: Array[Rect2]) -> float:
	var result: float=target
	for rect in barriers:
		if feet.y<=rect.position.y+1.0 or feet.y-65.0>=rect.end.y:
			continue
		if target>feet.x and feet.x+half_width<=rect.position.x+0.01 and result+half_width>rect.position.x:
			result=minf(result,rect.position.x-half_width)
		elif target<feet.x and feet.x-half_width>=rect.end.x-0.01 and result-half_width<rect.end.x:
			result=maxf(result,rect.end.x+half_width)
	return result

static func same_lane(hero: Vector2,enemy: Vector2) -> bool:
	return absf(hero.y-enemy.y)<=28.0

static func ledge_points(surfaces: Array[Rect2],world_width: float) -> Array[Vector3]:
	var result: Array[Vector3] = []
	for rect in surfaces:
		if rect.size.x<44.0:
			continue
		if rect.position.x>12.0:
			result.append(Vector3(rect.position.x,rect.position.y,1))
		if rect.end.x<world_width-12.0:
			result.append(Vector3(rect.end.x,rect.position.y,-1))
	return result

static func lift_grip_index(edge: Vector2,side: int,rects: Array[Rect2]) -> int:
	for i in range(rects.size()):
		var rect: Rect2 = rects[i]
		var x: float = rect.position.x if side==1 else rect.end.x
		if edge.distance_to(Vector2(x,rect.position.y))<0.1:
			return i
	return -1
