extends RefCounted
# Feedback cinematografico de baixo custo para Android.
# Particulas em coordenadas do mundo; nenhuma delas altera fisica ou colisao.
const PARTICLE_LIFETIME := 0.50
const LABEL_LIFETIME := 1.30
const PARTICLE_LIMIT := 80
const LABEL_LIMIT := 4
const TRAIL_LIMIT := 20
const RING_LIMIT := 12
var rings: Array[Dictionary] = []

var sparks: Array[Dictionary] = []
var labels: Array[Dictionary] = []
var clock := 0.0
var trail_clock := 0.0
var combat_caption := ""
var combat_caption_life := 0.0

func reset() -> void:
	sparks.clear()
	rings.clear()
	labels.clear()
	clock = 0.0
	trail_clock = 0.0
	clear_combat_caption()

func show_combat_caption(value: String) -> void:
	combat_caption = value
	combat_caption_life = LABEL_LIFETIME

func clear_combat_caption() -> void:
	combat_caption = ""
	combat_caption_life = 0.0

# Poeira de corrida sem alocacao excessiva nem efeito na colisao.
func footstep(origin: Vector2, speed: float, delta: float) -> void:
	trail_clock = maxf(0.0, trail_clock - delta)
	if absf(speed) < 95.0 or trail_clock > 0.0 or sparks.size() >= TRAIL_LIMIT:
		return
	trail_clock = 0.09 if absf(speed) > 220.0 else 0.16
	var direction := signf(speed)
	for i in range(2):
		sparks.append({"position": origin + Vector2(-direction * (5.0 + float(i) * 3.0), -2.0), "velocity": Vector2(-direction * (35.0 + float(i) * 12.0), -22.0), "life": 0.25, "color": Color("#b8a38e"), "size": 2.0})

func burst(origin: Vector2, kind: String, text: String = "") -> void:
	var color := Color("#e6cda2")
	match kind:
		"hurt":
			color = Color("#f06d7e")
		"horn":
			color = Color("#87d7ef")
		"nano":
			color = Color("#9cdaa9")
		"medal", "pickup", "checkpoint", "secret":
			color = Color("#ffe097")
		"enemy":
			color = Color("#e8b5a0")
		"wood":
			color = Color("#cf9871")
		"jump", "land", "ledge":
			color = Color("#d6bea5")

	if kind == "spring":
		color = Color("#f9d38b")
	var amount: int = 12 if kind in ["checkpoint","wood","spring"] else 7
	if kind in ["land","spring","enemy","wood","horn","nano","checkpoint"]:
		rings.append({"position":origin,"kind":kind,"life":0.32,"color":color})
		if rings.size() > RING_LIMIT:
			rings.pop_front()
	for i in range(amount):
		var angle: float = float(i) * TAU / float(amount) + clock * 0.4
		var strength: float = 53.0 + float(i % 4) * 19.0
		var velocity := Vector2(cos(angle) * strength, sin(angle) * strength - 28.0)
		if kind in ["land","jump","spring"]:
			velocity = Vector2(cos(angle)*strength,-absf(sin(angle))*strength*0.45-12.0)
		sparks.append({
			"position": origin,
			"velocity": velocity,
			"life": PARTICLE_LIFETIME,
			"kind": kind,
			"size": float(2+i%3),
			"color": color
		})
	while sparks.size() > PARTICLE_LIMIT:
		sparks.pop_front()

	if not text.is_empty():
		labels.append({
			"position": origin + Vector2(0.0, -39.0),
			"life": LABEL_LIFETIME,
			"text": text,
			"color": color
		})
		while labels.size() > LABEL_LIMIT:
			labels.pop_front()

# F02 destruction detail: tiny bounded ballistic fragments, no collision or extra Nodes.
func scenery_fragments(origin: Vector2,cloth: bool=false) -> void:
	for i in range(9):
		var direction: float=-1.0 if i%2==0 else 1.0
		var speed: float=45.0+float(i%4)*23.0
		sparks.append({"position":origin+Vector2(float(i%3-1)*5.0,float(i%4-2)*4.0),"velocity":Vector2(direction*speed,-48.0-float(i%5)*17.0),"life":0.44+float(i%3)*0.03,"kind":"cloth_fragment" if cloth else "wood_fragment","size":float(3+i%3),"color":Color("#a44a59") if cloth else Color("#c08d58"),"rotation":float(i)*0.65,"spin":direction*(3.0+float(i%4))})
	while sparks.size()>PARTICLE_LIMIT:
		sparks.pop_front()

func tick(delta: float) -> void:
	clock += delta
	combat_caption_life = maxf(0.0, combat_caption_life - delta)
	if combat_caption_life <= 0.0:
		combat_caption = ""
	for i in range(rings.size()-1,-1,-1):
		var ring: Dictionary = rings[i]
		ring["life"] = float(ring["life"])-delta
		if float(ring["life"]) <= 0.0:
			rings.remove_at(i)
		else:
			rings[i] = ring
	for i in range(sparks.size() - 1, -1, -1):
		var spark: Dictionary = sparks[i]
		var life: float = float(spark["life"]) - delta
		if life <= 0.0:
			sparks.remove_at(i)
			continue
		var velocity: Vector2 = spark["velocity"]
		spark["position"] = Vector2(spark["position"]) + velocity * delta
		spark["velocity"] = velocity * maxf(0.0, 1.0 - 2.4 * delta) + Vector2(0.0, 140.0 * delta)
		spark["life"] = life
		if spark.has("rotation"):
			spark["rotation"]=float(spark["rotation"])+float(spark["spin"])*delta
		sparks[i] = spark

	for i in range(labels.size() - 1, -1, -1):
		var msg: Dictionary = labels[i]
		var life: float = float(msg["life"]) - delta
		if life <= 0.0:
			labels.remove_at(i)
			continue
		msg["position"] = Vector2(msg["position"]) + Vector2(0.0, -13.0 * delta)
		msg["life"] = life
		labels[i] = msg

func draw_on(canvas: CanvasItem) -> void:
	# Bounded impact waves. No persistent scene objects.
	for ring in rings:
		var pos: Vector2 = ring["position"]
		var kind: String = ring["kind"]
		var tint: Color = ring["color"]
		var p: float = 1.0-clampf(float(ring["life"])/0.32,0.0,1.0)
		tint.a = (1.0-p)*0.62
		var radius: float = 7.0+p*35.0
		if kind in ["land","spring"]:
			for side in [-1.0,1.0]:
				var start := pos+Vector2(float(side)*radius*0.5,-1.0)
				canvas.draw_line(start,pos+Vector2(float(side)*radius,-3.0-p*6.0),tint,2.0)
		else:
			canvas.draw_arc(pos,radius,0.0,TAU,16,tint,1.5,false)
	for spark in sparks:
		var pos: Vector2 = spark["position"]
		var tint: Color = spark["color"]
		var alpha: float = clampf(float(spark["life"]) / PARTICLE_LIFETIME, 0.0, 1.0)
		var size := float(spark.get("size", 4.0))
		var kind: String = String(spark.get("kind","dust"))
		var p: Vector2 = pos.round()
		if kind in ["wood_fragment","cloth_fragment"]:
			var angle: float=float(spark.get("rotation",0.0))
			var axis:=Vector2(cos(angle),sin(angle))*size
			var normal:=Vector2(-axis.y,axis.x)*0.28
			canvas.draw_colored_polygon(PackedVector2Array([p-axis-normal,p+axis-normal,p+axis+normal,p-axis+normal]),Color(tint.r,tint.g,tint.b,alpha))
		elif kind in ["enemy","medal","pickup","checkpoint","horn","nano","spring","secret"]:
			canvas.draw_line(p-Vector2(size,0),p+Vector2(size,0),Color(tint.r,tint.g,tint.b,alpha),1.0)
			canvas.draw_line(p-Vector2(0,size),p+Vector2(0,size),Color(tint.r,tint.g,tint.b,alpha),1.0)
		else:
			canvas.draw_rect(Rect2(p-Vector2.ONE*size*0.5,Vector2.ONE*size),Color(tint.r,tint.g,tint.b,alpha*0.85))

	for msg in labels:
		var pos: Vector2 = msg["position"]
		var caption: String = msg["text"]
		var tint: Color = msg["color"]
		var alpha: float = clampf(float(msg["life"]) / LABEL_LIFETIME, 0.0, 1.0)
		var width: float = maxf(58.0, ThemeDB.fallback_font.get_string_size(caption, HORIZONTAL_ALIGNMENT_LEFT, -1, 11).x + 16.0)
		canvas.draw_rect(Rect2(pos.x - width * 0.5, pos.y - 18.0, width, 23.0), Color(0.07, 0.08, 0.15, alpha * 0.83))
		canvas.draw_rect(Rect2(pos.x - width * 0.5, pos.y - 18.0, 3.0, 23.0), Color(tint.r, tint.g, tint.b, alpha))
		canvas.draw_string(ThemeDB.fallback_font, Vector2(pos.x - width * 0.5 + 8.0, pos.y - 3.0), caption, HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color(1.0, 0.96, 0.87, alpha))
