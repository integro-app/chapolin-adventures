extends RefCounted
const BootTexture = preload("res://scripts/safe_texture.gd")
# CA-HUD-VISUAL-001B: recortes raster do mockup aprovado.
# Coordenadas logicas 640x360; hitboxes e desenho usam os mesmos retangulos.
static var ATLAS: Texture2D = BootTexture.load_or_placeholder("res://assets/hud/v5/premium_atlas.webp",Vector2i(512,326))
const REGIONS := {
	"portrait": Rect2(0, 0, 130, 141),
	"heart": Rect2(132, 0, 46, 45),
	"empty": Rect2(180, 0, 46, 45),
	"bar": Rect2(230, 0, 230, 54),
	"bar_empty": Rect2(230, 56, 230, 54),
	"hammer": Rect2(0, 144, 96, 97),
	"horn": Rect2(100, 144, 98, 97),
	"nano": Rect2(202, 144, 98, 97),
	"collect": Rect2(302, 144, 207, 79),
	"pause": Rect2(0, 244, 90, 79),
	"menu": Rect2(94, 244, 90, 79),
	"plate": Rect2(188, 244, 207, 79),
}
const PORTRAIT := Rect2(7.0, 1.0, 45.0, 49.0)
const LIFE_RECT := Rect2(117.0, 7.0, 39.0, 17.0)
const BAR := Rect2(54.0, 26.0, 102.0, 24.0)
const HAMMER_RECT := Rect2(163.0, 5.0, 40.0, 40.0)
const HORN_RECT := Rect2(207.0, 5.0, 40.0, 40.0)
const NANO_RECT := Rect2(251.0, 5.0, 40.0, 40.0)
const MEDAL_RECT := Rect2(414.0, 6.0, 53.0, 29.0)
const COLLECT_RECT := Rect2(471.0, 6.0, 78.0, 29.0)
const MENU_RECT := Rect2(553.0, 4.0, 39.0, 34.0)
const PAUSE_RECT := Rect2(596.0, 4.0, 39.0, 34.0)

static func region(key: String) -> Rect2:
	return REGIONS.get(key, Rect2())

static func heart_rect(index: int) -> Rect2:
	return Rect2(55.0 + float(index) * 20.0, 5.0, 19.0, 19.0)

static func recharge(unlocked: bool, cooldown: float, duration: float) -> float:
	if not unlocked:
		return 0.0
	return 1.0 - clampf(cooldown / maxf(duration, 0.001), 0.0, 1.0)

static func draw_piece(canvas: CanvasItem, key: String, dest: Rect2, tint: Color = Color.WHITE) -> void:
	var src: Rect2 = region(key)
	if src.size.x > 0.0:
		canvas.draw_texture_rect_region(ATLAS, dest, src, tint, false, true)

static func draw_charge(canvas: CanvasItem, fraction: float) -> void:
	draw_piece(canvas, "bar_empty", BAR)
	var fill_width: float = 157.0 * clampf(fraction, 0.0, 1.0)
	if fill_width <= 0.0:
		return
	var src := Rect2(288.0, 13.0, fill_width, 24.0)
	var scale_factor := BAR.size / Vector2(230.0, 54.0)
	var dest := Rect2(BAR.position + Vector2(58.0, 13.0) * scale_factor, src.size * scale_factor)
	canvas.draw_texture_rect_region(ATLAS, dest, src, Color.WHITE, false, true)
