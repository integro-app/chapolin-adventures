extends RefCounted
# CA-HERO-MOTION-002 — original atlas registration, isolated F02 candidate.
# No physics constants, sprites, attack events or hitboxes modified.
const CELLS := {"idle":Vector2(54,101),"walk":Vector2(48,90),"run":Vector2(80,112)}
# Measured alpha>=128 bounding bottom (inclusive) in all 24 original frames.
const SOLE_Y := {"idle":[98,98,98,98,98,98,98,98],"walk":[87,86,87,87,87,87,87,87],"run":[107,107,107,107,107,107,107,107]}
# Median torso-band centroid (43–60% of cell); preserve idle's subtle sway.
# Small corrections only; never rescale anatomy or change physical position.
const ROOT_X := {"idle":[0,0,0,0,0,0,0,0],"walk":[0,-2,0,2,-1,-1,1,1],"run":[0,1,-3,-1,2,-1,3,4]}
# Candidate cadence: 11.875 and 14.5 fps at approved 190/290 u/s.
# Full foot-plant fidelity still needs authored contact poses and playtest.
const DISTANCE := {"walk":128.0,"run":160.0}
const EPSILON := 0.01
static func gait(state: String) -> bool:
	return state in ["walk","run"]
static func enabled(stage: int,reference: bool) -> bool:
	return stage in [2,3] and not reference
static func matches(state: String,cell: Vector2,frames: int) -> bool:
	return CELLS.has(state) and cell==CELLS[state] and frames==8
static func advance(phase: float,distance: float,state: String,body_scale: float=1.0) -> float:
	if not gait(state) or absf(distance)<=EPSILON:
		return phase
	return fposmod(phase+absf(distance)/maxf(1.0,float(DISTANCE[state])*body_scale),1.0)
static func frame(phase: float) -> int:
	return clampi(floori(fposmod(phase,1.0)*8.0),0,7)
static func stopped_pose(state: String,distance: float) -> String:
	return "idle" if gait(state) and absf(distance)<=EPSILON else state
static func travel_facing(distance: float,fallback: int) -> int:
	return fallback if absf(distance)<=EPSILON else (1 if distance>0.0 else -1)
static func offset(state: String,index: int,cell: Vector2,draw_height: float) -> Vector2:
	if not matches(state,cell,8):
		return Vector2.ZERO
	var i: int = clampi(index,0,7)
	var s: float = draw_height/cell.y
	return Vector2(float(ROOT_X[state][i]),cell.y-float(SOLE_Y[state][i])-1.0)*s
static func preview_fps(state: String,original: float) -> float:
	if not gait(state):
		return original
	return (190.0 if state=="walk" else 290.0)*8.0/float(DISTANCE[state])
