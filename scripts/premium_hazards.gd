extends RefCounted
# CA-ART-HAZARD-001: recortes raster das duas folhas aprovadas.
# Somente desenho, sem novos colisores, temporizadores ou regras.
const ATLAS = preload("res://assets/stage/ca_art_hazard_001/mechanisms.webp")
const REGIONS := {
	"deck": Rect2(3, 3, 126, 46),
	"wood_deck": Rect2(135, 3, 142, 36),
	"rail_cart": Rect2(283, 3, 116, 35),
	"ladder": Rect2(405, 3, 60, 141),
	"ladder_metal": Rect2(471, 3, 60, 143),
	"rope": Rect2(537, 3, 19, 112),
	"rope_knot": Rect2(562, 3, 23, 25),
	"chain": Rect2(591, 3, 24, 139),
	"lever_off": Rect2(621, 3, 90, 112),
	"lever_on": Rect2(717, 3, 114, 67),
	"plate_off": Rect2(837, 3, 120, 55),
	"plate_on": Rect2(3, 152, 100, 60),
	"crate": Rect2(109, 152, 108, 83),
	"fragile": Rect2(223, 152, 114, 83),
	"fragment": Rect2(343, 152, 122, 84),
	"barrel": Rect2(471, 152, 103, 85),
	"barrel_roll": Rect2(580, 152, 98, 83),
	"gate_bars": Rect2(684, 152, 101, 76),
	"gate_header": Rect2(791, 152, 165, 39),
	"gate_open": Rect2(3, 243, 151, 124),
	"wood_door_closed": Rect2(160, 243, 122, 134),
	"wood_door_open": Rect2(288, 243, 120, 135),
	"spikes": Rect2(414, 243, 136, 71),
	"spikes_retracted": Rect2(556, 243, 145, 74),
	"ceiling_spikes": Rect2(707, 243, 142, 92),
	"floor_break": Rect2(855, 243, 142, 82),
	"floor_collapse": Rect2(3, 384, 152, 94),
	"suspended": Rect2(161, 384, 122, 90),
	"suspended_break": Rect2(289, 384, 112, 120),
	"saw": Rect2(407, 384, 104, 113),
	"pendulum": Rect2(517, 384, 58, 138),
	"conveyor": Rect2(581, 384, 252, 48),
	"lift": Rect2(839, 384, 90, 151),
	"secret_bookcase": Rect2(3, 541, 148, 138),
	"secret_open": Rect2(157, 541, 149, 139),
	"secret_wall": Rect2(312, 541, 117, 133),
	"secret_revealed": Rect2(435, 541, 122, 137),
	"bridge": Rect2(563, 541, 235, 104),
	"bridge_broken": Rect2(3, 686, 256, 105),
	"tilt": Rect2(265, 686, 135, 54),
}
const READY := Color("#79c993")
const WAITING := Color("#e0a96f")
const MAX_DRAW_SEGMENTS := 256

# CA-FIX-FREEZE-001: qualquer repeticao visual tem limite finito.
static func segment_count(length: float, spacing: float) -> int:
	if not is_finite(length) or not is_finite(spacing) or length <= 0.0 or spacing <= 0.0:
		return 0
	return ceili(minf(length / spacing, float(MAX_DRAW_SEGMENTS)))

static func region(key: String) -> Rect2:
	return REGIONS.get(key, Rect2())

static func draw_piece(canvas: CanvasItem, key: String, dest: Rect2, tint: Color = Color.WHITE) -> void:
	var src: Rect2 = region(key)
	if dest.size.x > 0.0 and dest.size.y > 0.0 and src.size.x > 0.0:
		canvas.draw_texture_rect_region(ATLAS, dest, src, tint, false, true)

static func draw_ladder(canvas: CanvasItem, ladder: Rect2, spacing: float) -> void:
	# Aproveita madeira da prancha; degraus na cadencia fisica original.
	if spacing <= 0.0 or ladder.size.x <= 8.0:
		return
	var rail_src := Rect2(409, 3, 9, 140)
	var rung_src := Rect2(419, 15, 32, 11)
	for x in [ladder.position.x, ladder.end.x - 4.0]:
		canvas.draw_texture_rect_region(ATLAS, Rect2(float(x), ladder.position.y, 4.0, ladder.size.y), rail_src, Color.WHITE, false, true)
	for i in range(segment_count(ladder.size.y, spacing)):
		var offset := float(i) * spacing
		var h: float = minf(3.5, ladder.size.y - offset)
		canvas.draw_texture_rect_region(ATLAS, Rect2(ladder.position.x + 3.0, ladder.position.y + offset, ladder.size.x - 6.0, h), rung_src, Color.WHITE, false, true)

static func draw_gate(canvas: CanvasItem, gate: Rect2, opened: bool) -> void:
	# CA-FIX-FREEZE-003: usa primitivas de CanvasItem, sem atlas, sem
	# repeticao dependente da altura, sem carregamento e sem alocacao de imagem.
	# A geometria da grade continua sendo exatamente Stage.puzzle_gates().
	var header := Rect2(gate.position.x - 4.0, gate.position.y - 5.0, gate.size.x + 8.0, 8.0)
	canvas.draw_rect(header, Color("#4c3433"))
	canvas.draw_rect(Rect2(header.position.x, header.position.y, 5.0, gate.size.y + 5.0), Color("#856650"))
	canvas.draw_rect(Rect2(gate.end.x - 1.0, header.position.y, 5.0, gate.size.y + 5.0), Color("#856650"))
	if not opened:
		canvas.draw_rect(gate, Color("#513a39"))
		for i in range(3):
			var bar_x := gate.position.x + gate.size.x * (float(i) + 0.5) / 3.0
			canvas.draw_line(Vector2(bar_x, gate.position.y + 2.0), Vector2(bar_x, gate.end.y), Color("#baa27e"), 3.0)
		canvas.draw_line(Vector2(gate.position.x, gate.position.y + 40.0), Vector2(gate.end.x, gate.position.y + 40.0), Color("#76564c"), 5.0)
	canvas.draw_circle(Vector2(gate.get_center().x, gate.position.y - 10.0), 4.0, READY if opened else WAITING)

static func draw_lever(canvas: CanvasItem, base: Vector2, activated: bool) -> void:
	# Mesmo ponto de apoio, sem deslocamento do objeto interativo.
	var dest := Rect2(base.x - 19.0, base.y - 46.0, 38.0, 46.0)
	if activated:
		dest = Rect2(base.x - 19.0, base.y - 29.0, 38.0, 29.0)
	draw_piece(canvas, "lever_on" if activated else "lever_off", dest)
	canvas.draw_circle(base + Vector2(0.0, -6.0), 2.5, READY if activated else WAITING)

static func draw_plate(canvas: CanvasItem, plate: Rect2, pressed: bool) -> void:
	draw_piece(canvas, "plate_on" if pressed else "plate_off", plate)
	canvas.draw_line(plate.position, Vector2(plate.end.x, plate.position.y), READY if pressed else WAITING, 1.0)

static func draw_panel(canvas: CanvasItem, bounds: Rect2) -> void:
	for i in range(segment_count(bounds.size.y, 20.0)):
		var offset := float(i) * 20.0
		var h: float = minf(20.0, bounds.size.y - offset)
		var src: Rect2 = region("wood_deck")
		src.size.y *= h / 20.0
		canvas.draw_texture_rect_region(ATLAS, Rect2(bounds.position.x, bounds.position.y + offset, bounds.size.x, h), src, Color(0.88, 0.83, 0.86), false, true)

static func draw_pit(canvas: CanvasItem, left: float, right: float) -> void:
	# Espinhos cenograficos no fundo do vao ja mortal; nunca acima do piso.
	var src: Rect2 = region("spikes")
	for i in range(segment_count(right - left - 14.0, 64.0)):
		var x := left + 7.0 + float(i) * 64.0
		var width: float = minf(64.0, right - 7.0 - x)
		var partial := Rect2(src.position, Vector2(src.size.x * width / 64.0, src.size.y))
		canvas.draw_texture_rect_region(ATLAS, Rect2(x, 337.0, width, 23.0), partial, Color(0.76, 0.70, 0.82, 0.92), false, true)

static func barrel_frame(clock: float) -> String:
	return "barrel" if posmod(floori(maxf(clock, 0.0) * 7.0), 2) == 0 else "barrel_roll"

static func draw_barrel(canvas: CanvasItem, center: Vector2, radius: float, clock: float) -> void:
	draw_piece(canvas, barrel_frame(clock), Rect2(center - Vector2.ONE * radius, Vector2.ONE * radius * 2.0))
