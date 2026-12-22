extends RefCounted
# Test-only controller: walk with real joystick events to a valid stance.
# The production game never moves the player automatically.
static func axis(game,value:float)->void:
	var e:=InputEventJoypadMotion.new()
	e.axis=JOY_AXIS_LEFT_X
	e.axis_value=value
	game._input(e)
static func vertical(game,value:float)->void:
	var e:=InputEventJoypadMotion.new()
	e.axis=JOY_AXIS_LEFT_Y
	e.axis_value=value
	game._input(e)
static func position_for(game,index:int,tick:Callable,preferred_side:float=-1.0)->bool:
	var lever:Vector3=game.lever_points[index]
	var reach:Vector2=game._context_action_range(index)
	var d:float=(reach.x+reach.y)/2.0 if reach.x>0 else 0.0
	var x:float=lever.x+preferred_side*d
	if not game._has_support(x,lever.y) or game._under_low_beam(x,lever.y):
		x=lever.x-preferred_side*d
	vertical(game,0.0)
	for i in range(220):
		if game.story_active:
			# Existing tutorial story event; continue as a player would dismiss it.
			game._finish_story()
		var gap:float=x-game.hero_pos.x
		if absf(gap)<=1.1:
			axis(game,0.0)
		else:
			axis(game,signf(gap)*clampf(absf(gap)/18.0,0.20,0.65))
		tick.call()
		if absf(gap)<=2.0 and game._context_action_index()==index:
			axis(game,0.0)
			return true
	axis(game,0.0)
	return game._context_action_index()==index
