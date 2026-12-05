extends RefCounted
const BootTexture = preload("res://scripts/safe_texture.gd")
# CA-W01-ENV-001: recortes das pranchas Cidade de Papelao Premium.
# Arte modular, sem entidades embutidas, independente da fisica do tutorial.
# Coordenadas virtuais 256x160 / 256x112: a textura pode ser substituida
# por versao de maior resolucao sem mudar a geometria ou o codigo.
static var ATLAS: Texture2D = BootTexture.load_or_placeholder("res://assets/stage/ca_w01_env_001/atlas.webp",Vector2i(256,160))
static var PARALLAX: Texture2D = BootTexture.load_or_placeholder("res://assets/stage/ca_w01_env_001/parallax.webp",Vector2i(256,112))
const REGIONS := {
	"floor": Rect2(0, 0, 40, 42),
	"deck": Rect2(42, 0, 64, 20),
	"ochre": Rect2(108, 0, 40, 42),
	"blue": Rect2(150, 0, 40, 42),
	"rose": Rect2(192, 0, 40, 42),
	"roof": Rect2(0, 44, 64, 24),
	"door": Rect2(66, 44, 34, 48),
	"window": Rect2(102, 44, 30, 36),
	"shutters": Rect2(134, 44, 44, 36),
	"crate": Rect2(180, 44, 36, 34),
	"barrel": Rect2(218, 44, 30, 40),
	"lamp": Rect2(0, 72, 18, 58),
	"scaffold": Rect2(20, 72, 36, 66),
	"balcony": Rect2(58, 94, 72, 60),
	"flower_window": Rect2(132, 94, 62, 60),
	"awning": Rect2(196, 94, 60, 60)
}
const LAYERS := [
	Rect2(0, 0, 256, 66),
	Rect2(0, 66, 256, 30),
	Rect2(0, 96, 256, 16)
]
# x, largura, altura, cor, janela. Fachadas atras do plano jogavel.
# Nenhuma fachada cria colisao; topos funcionais sao desenhados a partir de Stage.
const FACADES := [
	[22, 198, 172, "rose", "window"], [225, 146, 221, "ochre", "flower_window"],
	[374, 136, 145, "blue", "awning"], [650, 198, 185, "rose", "balcony"],
	[855, 230, 212, "ochre", "shutters"], [1120, 230, 157, "blue", "window"],
	[1370, 220, 185, "rose", "balcony"], [1602, 164, 155, "ochre", "window"],
	[2050, 184, 175, "blue", "awning"], [2240, 200, 215, "rose", "flower_window"],
	[2450, 180, 158, "ochre", "shutters"], [2640, 180, 202, "blue", "balcony"],
	[2830, 220, 172, "rose", "window"], [3330, 210, 195, "ochre", "flower_window"],
	[3550, 180, 217, "rose", "balcony"], [3740, 165, 160, "blue", "shutters"],
	[3915, 200, 185, "ochre", "awning"], [4130, 215, 204, "rose", "window"],
	[4360, 190, 160, "blue", "shutters"], [4565, 222, 214, "ochre", "balcony"]
]
const PROPS := [
	[180, 300, 94, "lamp"], [350, 300, 41, "barrel"], [670, 300, 90, "lamp"],
	[850, 300, 42, "barrel"], [1100, 300, 120, "scaffold"],
	[1370, 300, 86, "lamp"], [1730, 300, 44, "barrel"],
	[2180, 300, 94, "lamp"], [2420, 300, 104, "scaffold"],
	[2595, 300, 36, "barrel"], [2860, 300, 92, "lamp"],
	[3350, 300, 42, "barrel"], [3580, 300, 101, "scaffold"],
	[3920, 300, 90, "lamp"], [4230, 300, 42, "barrel"],
	[4485, 300, 94, "lamp"]
]
static func region(key: String) -> Rect2:
	return REGIONS.get(key, Rect2())

static func scaled_source(texture: Texture2D, source: Rect2, virtual_size: Vector2) -> Rect2:
	var factor: Vector2 = texture.get_size() / virtual_size
	return Rect2(source.position * factor, source.size * factor)

static func draw_piece(canvas: CanvasItem, key: String, dest: Rect2, tint: Color = Color.WHITE) -> void:
	var src: Rect2 = region(key)
	if src.size.x <= 0.0 or dest.size.x <= 0.0 or dest.size.y <= 0.0:
		return
	canvas.draw_texture_rect_region(ATLAS, dest, scaled_source(ATLAS, src, Vector2(256, 160)), tint, false, true)

static func visible(x: float, width: float, camera_x: float, view_width: float) -> bool:
	return x + width >= camera_x - 240.0 and x <= camera_x + view_width + 240.0

static func draw_layer(canvas: CanvasItem, index: int, camera_x: float, view_width: float, y: float, width: float, height: float, tint: Color) -> void:
	var src: Rect2 = scaled_source(PARALLAX, LAYERS[index], Vector2(256, 112))
	var first: int = floori((camera_x - view_width) / width)
	var last: int = ceili((camera_x + view_width * 2.0) / width)
	for i in range(first, last + 1):
		# Faixas repetidas em coordenadas do mundo, sem modificar a camera.
		canvas.draw_texture_rect_region(PARALLAX, Rect2(float(i) * width, y, width, height), src, tint, false, true)

static func draw_surface(canvas: CanvasItem, surface: Rect2, is_floor: bool, camera_x: float, view_width: float) -> void:
	var step: float = 48.0 if is_floor else 64.0
	var key: String = "floor" if is_floor else "deck"
	var left: float = maxf(surface.position.x, camera_x - 240.0)
	var right: float = minf(surface.end.x, camera_x + view_width + 240.0)
	if right <= left:
		return
	var x: float = surface.position.x + floorf((left - surface.position.x) / step) * step
	while x < right:
		var w: float = minf(step, surface.end.x - x)
		var src: Rect2 = region(key)
		src.size.x *= w / step
		canvas.draw_texture_rect_region(ATLAS, Rect2(x, surface.position.y, w, surface.size.y), scaled_source(ATLAS, src, Vector2(256, 160)), Color.WHITE, false, true)
		x += step
	canvas.draw_line(Vector2(left, surface.position.y), Vector2(right, surface.position.y), Color("#f7d9a8"), 1.0)

static func draw_facades(canvas: CanvasItem, camera_x: float, view_width: float) -> void:
	var tint := Color(0.78, 0.73, 0.75, 1.0)
	for item in FACADES:
		var x: float = float(item[0])
		var w: float = float(item[1])
		var h: float = float(item[2])
		if not visible(x, w, camera_x, view_width):
			continue
		var top: float = 300.0 - h
		# Paredes e telhados na cenografia de fundo, sem borda clara de colisao.
		var xx: float = 0.0
		while xx < w:
			var yy: float = 0.0
			var tile_w: float = minf(64.0, w - xx)
			while yy < h:
				var tile_h: float = minf(64.0, h - yy)
				draw_piece(canvas, String(item[3]), Rect2(x + xx, top + yy, tile_w, tile_h), tint)
				yy += tile_h
			xx += tile_w
		draw_piece(canvas, "roof", Rect2(x - 3.0, top - 16.0, w + 6.0, 23.0), tint)
		var door_w: float = 74.0
		draw_piece(canvas, "door", Rect2(x + 12.0, 300.0 - 125.0, door_w, 125.0), tint)
		var detail: String = String(item[4])
		var detail_h: float = minf(82.0, h * 0.44)
		var src: Rect2 = region(detail)
		var detail_w: float = minf(w - 20.0, detail_h * src.size.x / src.size.y)
		draw_piece(canvas, detail, Rect2(x + w - detail_w - 10.0, top + 24.0, detail_w, detail_h), tint)
	for item in PROPS:
		var x: float = float(item[0])
		var h: float = float(item[2])
		var key: String = String(item[3])
		var src: Rect2 = region(key)
		var w: float = h * src.size.x / src.size.y
		if visible(x - w * 0.5, w, camera_x, view_width):
			draw_piece(canvas, key, Rect2(x - w * 0.5, float(item[1]) - h, w, h), Color(0.87, 0.82, 0.79))
