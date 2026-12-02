extends RefCounted
# CA-F01-STORY-001. Presentation-only shots; never move the gameplay camera.
const TEXT_RATE := 42.0
const INPUT_GUARD := 0.18
const NEXT_TITLE := "O SHOW DEVE CONTINUAR"

static func visible_line(line: String, age: float, preceding: int = 0) -> String:
	var count: int = clampi(floori(maxf(age-0.12,0.0)*TEXT_RATE)-preceding,0,line.length())
	return line.substr(0,count)

static func reveal_seconds(page: Dictionary) -> float:
	return 0.12+float(String(page.get("line1","")).length()+String(page.get("line2","")).length())/TEXT_RATE

static func shot_origin(scene_id: String) -> float:
	match scene_id:
		"checkpoint": return 2670.0
		"rescue": return 4160.0
	return 0.0

static func scene_label(scene_id: String) -> String:
	match scene_id:
		"checkpoint": return "ATO III  /  A ARMADILHA"
		"rescue": return "ATO FINAL  /  O RESGATE"
	return "EPISÓDIO 01  /  QUEM PODERÁ ME DEFENDER?"

static func entrance_offset(age: float) -> float:
	var p: float = clampf(age/0.65,0.0,1.0)
	return 120.0*(1.0-smoothstep(0.0,1.0,p))

static func curtain_width(age: float) -> float:
	return 320.0*(1.0-smoothstep(0.0,0.65,age))
