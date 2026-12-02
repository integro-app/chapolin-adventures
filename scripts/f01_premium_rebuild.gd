extends RefCounted
const Living = preload("res://scripts/f01_living.gd")
# CA-F01-REBUILD-001. All artwork is loaded once; no per-frame image decoding.
# The art pack is distributed independently of code to preserve native resolution.
# Existing Stage geometry is the only authority for all collisions.
const ROOT := "res://assets/stage/ca_f01_rebuild_001/"
const FLOOR_KEYS := ["floor_a", "floor_b", "floor_c", "floor_d", "floor_e"]
const DECK_KEYS := ["deck_a", "deck_b", "deck_c", "deck_d"]
const CORE := [
	"floor_a", "floor_b", "floor_c", "floor_d", "floor_e", "deck_a", "deck_b",
	"deck_c", "deck_d", "support_x", "support_side", "post", "wall_ochre", "wall_rose",
	"wall_blue", "wall_purple", "wall_green", "brick_red", "brick_blue", "brick_rose",
	"roof_a", "roof_b", "roof_c", "door_green", "door_blue", "door_wood", "door_open",
	"window_red", "window_yellow", "window_small", "shutters_red", "shutters_gold",
	"balcony_double", "balcony_iron", "balcony_rail", "arch", "awning_red", "awning_yellow",
	"awning_blue", "bunting_large", "laundry_small", "vine", "vine_b", "flowerbox", "lamp",
	"lamp_double", "barrel", "barrel_small", "crate", "cardboard_box", "cardboard_stack",
	"market", "market_empty", "plant_tin", "plant_red", "plant_small", "plant_ivy",
	"plant_hanging", "fruit_orange", "fruit_apple", "sack", "camera", "camera_small",
	"spotlight", "spotlight_front", "case", "case_medium", "cable", "cart", "handcart",
	"table", "bench", "sign_apple", "sign_banana", "curtain_l", "curtain_r",
	"curtain_swag", "sky", "skyline", "trees", "houses", "glow"
]
# Each entry: world x, width, height, facade, door, window, roof.
# Five visual sequences, four existing narrative acts. Background doors and roofs
# are scenery and have no collision. Walkable decks are rendered separately.
const BUILDINGS := [
	[0, 164, 195, "wall_ochre", "door_green", "shutters_red", "roof_a"],
	[164, 154, 157, "wall_rose", "door_wood", "window_red", "roof_b"],
	[318, 194, 220, "wall_blue", "door_blue", "window_small", "roof_b"],
	[640, 172, 185, "wall_purple", "door_blue", "balcony_iron", "roof_a"],
	[817, 245, 239, "wall_ochre", "door_green", "balcony_double", "roof_b"],
	[1080, 105, 187, "wall_blue", "door_blue", "window_red", "roof_a"],
	[1185, 180, 220, "wall_rose", "door_wood", "shutters_red", "roof_b"],
	[1365, 103, 172, "wall_blue", "door_blue", "window_small", "roof_c"],
	[1470, 174, 194, "wall_green", "door_wood", "window_yellow", "roof_a"],
	[1664, 111, 159, "wall_rose", "door_green", "window_small", "roof_c"],
	[2046, 192, 216, "wall_ochre", "door_green", "balcony_rail", "roof_a"],
	[2242, 189, 182, "wall_purple", "door_blue", "shutters_red", "roof_b"],
	[2440, 178, 232, "wall_blue", "door_wood", "balcony_iron", "roof_a"],
	[2620, 202, 207, "wall_rose", "door_green", "shutters_gold", "roof_b"],
	[2826, 239, 192, "wall_green", "door_blue", "window_yellow", "roof_b"],
	[3326, 202, 216, "wall_rose", "door_wood", "balcony_double", "roof_a"],
	[3532, 228, 100, "wall_ochre", "door_green", "shutters_red", "flat"],
	[3760, 155, 176, "wall_blue", "door_blue", "window_red", "roof_a"],
	[3918, 220, 222, "wall_purple", "door_wood", "balcony_iron", "roof_b"],
	[4142, 194, 232, "wall_green", "door_green", "window_yellow", "roof_a"],
	[4340, 190, 220, "wall_rose", "door_blue", "balcony_double", "roof_b"],
	[4534, 260, 250, "wall_ochre", "door_wood", "balcony_rail", "roof_b"]
]
# x center, feet y, height, asset. Hand placed, not randomized each frame.
const DRESSING := [
	[37,300,53,"plant_tin"],[180,300,80,"lamp"],[353,300,82,"market"],
	[418,300,34,"fruit_orange"],[460,300,40,"barrel"],[110,138,31,"bunting_large"],
	[680,300,49,"plant_ivy"],[715,133,41,"plant_hanging"],[800,300,63,"camera"],[860,300,36,"case_medium"],
	[1020,180,27,"plant_small"],[1120,300,65,"spotlight"],[1210,300,39,"barrel_small"],
	[1290,152,28,"laundry_small"],[1370,300,45,"cardboard_stack"],[1580,300,34,"case_medium"],
	[1710,300,75,"lamp_double"],[2108,300,42,"plant_red"],[2208,300,34,"barrel"],
	[2280,300,75,"lamp"],[2400,245,27,"plant_small"],[2540,300,70,"camera_small"],
	[2600,300,34,"cable"],[2700,300,38,"cardboard_box"],[2850,300,53,"plant_tin"],[2865,140,40,"plant_hanging"],
	[2940,300,60,"spotlight_front"],[3015,300,37,"case"],[3346,300,72,"lamp_double"],
	[3510,300,40,"barrel"],[3725,200,32,"plant_red"],[3800,300,41,"fruit_apple"],
	[3885,300,64,"market_empty"],[4105,300,45,"handcart"],[4215,300,47,"bench"],
	[4385,300,70,"lamp"],[4490,300,52,"plant_ivy"],[4480,125,39,"plant_hanging"],[4590,300,38,"plant_red"],
	[4778,300,32,"plant_small"],[395,130,37,"bunting_large"],[1180,103,30,"bunting_large"],
	[2258,125,34,"laundry_small"],[3685,102,36,"bunting_large"],[4318,133,34,"laundry_small"]
]
var textures: Dictionary = {}
var ready := false

func load_pack() -> bool:
	textures.clear()
	ready = false
	for key in CORE:
		var path: String = ROOT + String(key) + ".png"
		var tex: Texture2D = null
		if ResourceLoader.exists(path, "Texture2D"):
			tex = load(path) as Texture2D
		elif FileAccess.file_exists(path):
			var img := Image.load_from_file(path)
			if img != null and not img.is_empty():
				tex = ImageTexture.create_from_image(img)
		if tex == null or tex.get_width() <= 0 or tex.get_height() <= 0:
			textures.clear()
			print("CA-F01-REBUILD-001: pack ausente/incompleto, usando arte anterior aprovada. ", path)
			return false
		textures[String(key)] = tex
	ready = true
	print("CA-F01-REBUILD-001: arte HD carregada (", textures.size(), " texturas)")
	return true

func visible(x: float, width: float, camera: float, view: float) -> bool:
	return x + width >= camera - 240.0 and x <= camera + view + 240.0

func piece(canvas: CanvasItem, key: String, dest: Rect2, tint: Color = Color.WHITE) -> void:
	var tex: Texture2D = textures.get(key) as Texture2D
	if tex != null and dest.size.x > 0.0 and dest.size.y > 0.0:
		canvas.draw_texture_rect(tex, dest, false, tint)

func at_feet(canvas: CanvasItem, key: String, x: float, feet: float, h: float, tint: Color = Color.WHITE) -> void:
	var tex: Texture2D = textures.get(key) as Texture2D
	if tex == null:
		return
	var w: float = h * float(tex.get_width()) / float(tex.get_height())
	piece(canvas, key, Rect2(x - w * 0.5, feet - h, w, h), tint)

func band(canvas: CanvasItem, key: String, camera: float, view: float, y: float, h: float, tint: Color) -> void:
	var tex: Texture2D = textures.get(key) as Texture2D
	if tex == null:
		return
	var w: float = h * float(tex.get_width()) / float(tex.get_height())
	if w < 1.0:
		return
	var first: int = floori((camera - view) / w)
	var last: int = ceili((camera + view * 2.0) / w)
	# Bounds from viewport, never from all 4800 world units.
	for i in range(first, last + 1):
		canvas.draw_texture_rect(tex, Rect2(float(i) * w, y, w + 0.5, h), false, tint)

# Draw flexible cloth in a fixed number of bands. Top remains anchored;
# no transforms are changed on the shared canvas, and source rectangles stay positive.
func draw_flexible(canvas: CanvasItem, key: String, dest: Rect2, elapsed: float, seed: float, amplitude: float, tint: Color) -> void:
	var tex: Texture2D = textures.get(key) as Texture2D
	if tex == null:
		return
	var parts: int = 5
	var src_h: float = float(tex.get_height())
	var src_w: float = float(tex.get_width())
	for i in range(parts):
		var t: float = float(i) / float(parts)
		var next: float = float(i + 1) / float(parts)
		var weight: float = t * t
		var offset: float = Living.sway(elapsed, seed + t * 1.7, amplitude * weight, 1.8)
		var src := Rect2(0.0, t * src_h, src_w, (next - t) * src_h)
		var target := Rect2(dest.position + Vector2(offset, t * dest.size.y), Vector2(dest.size.x, (next - t) * dest.size.y))
		canvas.draw_texture_rect_region(tex, target, src, tint, false, true)

func flexible_at_feet(canvas: CanvasItem, key: String, x: float, feet: float, h: float, elapsed: float, amplitude: float, tint: Color) -> void:
	var tex: Texture2D = textures.get(key) as Texture2D
	if tex == null:
		return
	var w: float = h * float(tex.get_width()) / float(tex.get_height())
	draw_flexible(canvas, key, Rect2(x - w * 0.5, feet - h, w, h), elapsed, x * 0.017, amplitude, tint)

func draw_living_window(canvas: CanvasItem, key: String, x: float, feet: float, h: float, elapsed: float, hero_x: float, tint: Color) -> void:
	at_feet(canvas, key, x, feet, h, tint)
	# On selected ordinary windows, two small wooden leaves slide aside.
	# This overlays only the central glazing, never the flowers or stone sill.
	var tex: Texture2D = textures.get(key) as Texture2D
	if tex == null:
		return
	var w: float = h * float(tex.get_width()) / float(tex.get_height())
	var inner_w: float = w * 0.35
	var inner_h: float = h * 0.35
	var open: float = Living.shutter_open(elapsed, x * 0.021, absf(hero_x - x) < 110.0)
	var leaf: float = maxf(1.0, roundf(inner_w * 0.5 * (1.0 - open)))
	var y: float = feet - h * 0.74
	for left in [x - inner_w * 0.5, x + inner_w * 0.5 - leaf]:
		var panel := Rect2(float(left), y, leaf, inner_h)
		canvas.draw_rect(panel, Color("#6c5144") * tint)
		canvas.draw_rect(Rect2(panel.position, Vector2(panel.size.x, 1.0)), Color("#c59b6e") * tint)
		if leaf >= 3.0:
			for j in range(1, 4):
				var yy: float = y + inner_h * float(j) / 4.0
				canvas.draw_line(Vector2(panel.position.x + 1.0, yy), Vector2(panel.end.x - 1.0, yy), Color("#a47b55") * tint, 1.0)

func draw_set(canvas: CanvasItem, camera: float, view: float, elapsed: float, hero_x: float) -> void:
	# A darker midground distinguishes decorative elements from physical surfaces.
	var wall_tint := Color(0.86, 0.80, 0.82)
	var detail_tint := Color(0.88, 0.84, 0.86)
	for entry in BUILDINGS:
		var x: float = float(entry[0])
		var w: float = float(entry[1])
		var h: float = float(entry[2])
		if not visible(x, w, camera, view):
			continue
		var top: float = 300.0 - h
		piece(canvas, String(entry[3]), Rect2(x, top, w, h), wall_tint)
		# Roof and balcony artwork is behind characters and intentionally subdued.
		var roof_key: String = String(entry[6])
		if roof_key != "flat":
			var roof_tex: Texture2D = textures[roof_key]
			var rw: float = minf(w + 8.0, 140.0)
			var rh: float = rw * float(roof_tex.get_height()) / float(roof_tex.get_width())
			var count: int = maxi(1, ceili((w + 8.0) / rw))
			for n in range(count):
				piece(canvas, roof_key, Rect2(x - 4.0 + float(n) * (w + 8.0) / float(count), top - rh * 0.82, (w + 8.0) / float(count), rh), wall_tint)
		at_feet(canvas, String(entry[4]), x + w * 0.31, 300.0, minf(128.0, h - 6.0), detail_tint)
		var window_key: String = String(entry[5])
		var window_x: float = x + w * 0.69
		var window_feet: float = top + minf(104.0, h * 0.55)
		var window_h: float = minf(81.0, h * 0.45)
		if window_key in ["window_red", "window_yellow"]:
			draw_living_window(canvas, window_key, window_x, window_feet, window_h, elapsed, hero_x, detail_tint)
		else:
			at_feet(canvas, window_key, window_x, window_feet, window_h, detail_tint)
		if w > 190.0:
			flexible_at_feet(canvas, "vine_b", x + w - 13.0, top + 103.0, 82.0, elapsed, 2.0, detail_tint)
	for entry in DRESSING:
		var x: float = float(entry[0])
		if not visible(x - 130.0, 260.0, camera, view):
			continue
		var key: String = String(entry[3])
		var h: float = float(entry[2])
		var feet: float = float(entry[1])
		if key.begins_with("lamp"):
			var light_center := Vector2(x, feet - h + 12.0)
			var flicker: float = Living.lamp_pulse(elapsed, x * 0.017)
			piece(canvas, "glow", Rect2(light_center - Vector2(56,56), Vector2(112,112)), Color(1,1,1,flicker))
		if key in ["bunting_large", "laundry_small", "plant_hanging"]:
			flexible_at_feet(canvas, key, x, feet, h, elapsed, 3.0, detail_tint)
		else:
			at_feet(canvas, key, x, feet, h, detail_tint)
		if key in ["spotlight", "spotlight_front"]:
			var light_center := Vector2(x, feet - h + 12.0)
			piece(canvas, "glow", Rect2(light_center - Vector2(27,27), Vector2(54,54)), Color(1,1,1,Living.lamp_pulse(elapsed,x*0.021)*0.65))
		elif key in ["camera", "camera_small"]:
			# Small studio tally light, not a gameplay marker.
			var on_air: float = 0.52 + 0.35 * sin(elapsed * 1.3 + x * 0.01)
			canvas.draw_rect(Rect2(x - 1.0, feet - h + 8.0, 2.0, 2.0), Color(0.94,0.27,0.17,on_air))

func draw_support(canvas: CanvasItem, surface: Rect2) -> void:
	var height: float = 300.0 - surface.end.y
	if height <= 6.0:
		return
	var w: float = minf(surface.size.x, height * 0.78)
	for x in [surface.position.x, surface.end.x - w]:
		piece(canvas, "support_x", Rect2(float(x), surface.end.y, w, height), Color(0.71,0.64,0.66))

func draw_surface(canvas: CanvasItem, surface: Rect2, floor_tile: bool, camera: float, view: float) -> void:
	var names: Array = FLOOR_KEYS if floor_tile else DECK_KEYS
	var step: float = 64.0 if floor_tile else 82.0
	var left: float = maxf(surface.position.x, camera - 240.0)
	var right: float = minf(surface.end.x, camera + view + 240.0)
	if right <= left:
		return
	var first: int = floori((left - surface.position.x) / step)
	var last: int = ceili((right - surface.position.x) / step)
	for i in range(first, last):
		var x: float = surface.position.x + float(i) * step
		var w: float = minf(step, surface.end.x - x)
		if w <= 0.0:
			continue
		var key: String = String(names[posmod(i + floori(surface.position.x / step), names.size())])
		var tex: Texture2D = textures[key]
		var src := Rect2(0.0, 0.0, float(tex.get_width()) * w / step, float(tex.get_height()))
		canvas.draw_texture_rect_region(tex, Rect2(x, surface.position.y, w, surface.size.y), src, Color.WHITE, false, true)
	canvas.draw_line(Vector2(left, surface.position.y), Vector2(right, surface.position.y), Color("#f4d5a2"), 1.0)

func draw_curtains(canvas: CanvasItem, camera: float, view: float, world_width: float, elapsed: float) -> void:
	# Only at the exterior ends; never overlays the playable corridor or HUD.
	if visible(-88.0, 106.0, camera, view):
		draw_flexible(canvas, "curtain_l", Rect2(-88.0,-20.0,106.0,216.0), elapsed, 1.0, 3.0, Color.WHITE)
	if visible(world_width - 18.0, 106.0, camera, view):
		draw_flexible(canvas, "curtain_r", Rect2(world_width - 18.0,-20.0,106.0,216.0), elapsed, 4.0, 3.0, Color.WHITE)

func draw_exit(canvas: CanvasItem, door: Rect2, opened: bool) -> void:
	if opened:
		piece(canvas, "glow", Rect2(door.position - Vector2(35,24), door.size + Vector2(70,48)), Color(1,1,1,0.9))
	piece(canvas, "door_open" if opened else "door_green", door)

func draw_attached_platform(canvas: CanvasItem, surface: Rect2, kind: String, camera: float, view: float) -> void:
	var tint := Color(0.82, 0.75, 0.76)
	if kind == "terrace" or kind == "balcony":
		var rail_h := 22.0
		piece(canvas, "balcony_rail", Rect2(surface.position.x + 4.0, surface.position.y - rail_h, surface.size.x - 8.0, rail_h), tint)
		if kind == "balcony":
			var bracket_h: float = minf(36.0, 300.0 - surface.end.y)
			for x in [surface.position.x + 5.0, surface.end.x - 24.0]:
				piece(canvas, "support_side", Rect2(float(x), surface.end.y, 19.0, bracket_h), tint)
	else:
		draw_support(canvas, surface)
		var h: float = 300.0 - surface.end.y
		if surface.size.x > 135.0 and h > 6.0:
			piece(canvas, "post", Rect2(surface.get_center().x - 5.0, surface.end.y, 10.0, h), tint)
	draw_surface(canvas, surface, false, camera, view)

func draw_impulse(canvas: CanvasItem, surface: Rect2, kind: String, pulse: float, side: float) -> void:
	var center: Vector2 = surface.get_center()
	if kind != "seesaw":
		for x in [surface.position.x + 3.0, surface.end.x - 9.0]:
			piece(canvas, "post", Rect2(float(x), surface.end.y, 6.0, 300.0 - surface.end.y), Color(0.87,0.78,0.72))
		var compressed: float = pulse * 5.0
		piece(canvas, kind, Rect2(surface.position + Vector2(0.0, compressed), Vector2(surface.size.x, surface.size.y - compressed)))
		canvas.draw_line(surface.position, Vector2(surface.end.x, surface.position.y), Color("#f9d99c"), 1.0)
		return
	var pivot := Vector2(center.x, 291.0)
	canvas.draw_colored_polygon(PackedVector2Array([pivot + Vector2(-15,9), pivot + Vector2(15,9), Vector2(center.x,surface.end.y - 2.0)]), Color("#6b493a"))
	canvas.draw_circle(Vector2(center.x,surface.end.y - 2.0), 5.0, Color("#e2b475"))
	var tilt: float = 8.0 * pulse * side
	var l := surface.position - Vector2(0.0,tilt)
	var r := Vector2(surface.end.x,surface.position.y + tilt)
	if pulse <= 0.001:
		piece(canvas, "deck_a", surface)
	else:
		canvas.draw_colored_polygon(PackedVector2Array([l,r,r+Vector2(0,surface.size.y),l+Vector2(0,surface.size.y)]), Color("#b77844"))
		canvas.draw_line(l+Vector2(0,4),r+Vector2(0,4),Color("#eac58c"),2.0)
		canvas.draw_line(l+Vector2(0,9),r+Vector2(0,9),Color("#684333"),2.0)
	canvas.draw_line(l,r,Color("#ffe0a5"),2.0)
