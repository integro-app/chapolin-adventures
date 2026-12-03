extends RefCounted
# Isolated art laboratory. PNGs are original native-size raster assets.
const ROOT := "res://assets/art/reference_001/"
const WIDTH := 1250.0
const SIZES := {"studio_far":Vector2i(1536,512),"studio_mid":Vector2i(1536,512),"studio_near":Vector2i(1536,512),"floor_wood_0":Vector2i(64,60),"floor_wood_1":Vector2i(64,60),"floor_wood_2":Vector2i(64,60),"deck_wood_0":Vector2i(64,18),"deck_wood_1":Vector2i(64,18),"deck_wood_2":Vector2i(64,18),"ladder_unit":Vector2i(22,12),"lift_cabin":Vector2i(80,132),"lift_deck":Vector2i(80,14),"crate":Vector2i(34,34)}
const Living = preload("res://scripts/f02_living.gd")
var textures: Dictionary = {}
var missing: Array[String] = []
var ready := false
func load_all() -> void:
	textures.clear()
	missing.clear()
	for key in SIZES:
		var path: String = ROOT+String(key)+".png"
		var img := Image.load_from_file(path)
		if img==null or img.is_empty() or img.get_size()!=SIZES[key]:
			missing.append(String(key))
			continue
		textures[key]=ImageTexture.create_from_image(img)
	ready=missing.is_empty()

static func source_window(camera_x: float,camera_y: float,speed: float,base_y: float) -> Rect2:
	return Rect2(roundf(clampf(camera_x*speed,0.0,896.0)),roundf(clampf(base_y+camera_y*speed,0.0,152.0)),640,360)

func background(canvas: CanvasItem,camera_x: float,camera_y: float) -> void:
	# Screen-space independent layers; one source texel per logical pixel.
	# The gameplay camera transform is restored by main after this pass.
	canvas.draw_set_transform(Vector2.ZERO,0.0,Vector2.ONE)
	canvas.draw_texture_rect_region(textures["studio_far"],Rect2(0,0,640,360),source_window(camera_x,camera_y,0.12,76),Color.WHITE,false,true)
	canvas.draw_texture_rect_region(textures["studio_mid"],Rect2(0,0,640,360),source_window(camera_x,camera_y,0.26,76),Color.WHITE,false,true)
	canvas.draw_texture_rect_region(textures["studio_near"],Rect2(0,0,640,360),source_window(camera_x,camera_y,0.44,0),Color.WHITE,false,true)
	# Low-opacity local beams, behind all actors and UI.
	for x in [146.0,516.0,876.0,1266.0]:
		var sx: float = x-camera_x*0.44
		if sx< -80.0 or sx>720.0:
			continue
		canvas.draw_colored_polygon(PackedVector2Array([Vector2(sx-7,86),Vector2(sx+10,86),Vector2(sx+67,300),Vector2(sx-44,300)]),Color(0.98,0.80,0.51,0.045))

func draw_surface(canvas: CanvasItem,surface: Rect2,is_floor: bool,camera: float) -> void:
	var h: float = 60.0 if is_floor else 18.0
	var first: int = maxi(0,floori((camera-160.0-surface.position.x)/64.0))
	var last: int = mini(ceili(surface.size.x/64.0),ceili((camera+800.0-surface.position.x)/64.0))
	if not is_floor and surface.position.y>=210.0 and surface.position.y<300.0:
		# Structural braces below low decks, in muted colors. No collision.
		var support_h: float = 300.0-surface.end.y
		if support_h>0.0:
			for x in [surface.position.x+8.0,surface.end.x-12.0]:
				canvas.draw_rect(Rect2(x,surface.end.y,5,support_h),Color("#51404a"))
				canvas.draw_line(Vector2(x+1,surface.end.y),Vector2(x+1,300),Color("#79543c"),1)
	for i in range(first,last):
		var x: float = surface.position.x+float(i)*64.0
		var w: float = minf(64.0,surface.end.x-x)
		if w<=0.0:
			continue
		var key: String = ("floor_wood_" if is_floor else "deck_wood_")+str(i%3)
		canvas.draw_texture_rect_region(textures[key],Rect2(x,surface.position.y,w,minf(h,surface.size.y)),Rect2(0,0,w,minf(h,surface.size.y)),Color.WHITE,false,true)

func draw_ladder(canvas: CanvasItem,rect: Rect2) -> void:
	var y: float = rect.position.y
	while y<rect.end.y:
		var source_y: float = fposmod(y,12.0)
		var h: float = minf(12.0-source_y,rect.end.y-y)
		canvas.draw_texture_rect_region(textures["ladder_unit"],Rect2(rect.position.x,y,22,h),Rect2(0,source_y,22,h),Color.WHITE,false,true)
		y+=h

func draw_machine(canvas: CanvasItem,rect: Rect2,spec: Dictionary) -> void:
	if String(spec["axis"])=="y":
		var top: float = float(spec["min_y"])
		var bottom: float = float(spec["max_y"])
		for x in [rect.position.x+2.0,rect.end.x-5.0]:
			canvas.draw_rect(Rect2(x,top-143,3,bottom-top+157),Color("#373f4d"))
		var pulley := Vector2(rect.get_center().x,top-145)
		canvas.draw_line(pulley,Vector2(pulley.x,rect.position.y-132),Color("#798795"),2)
		Living.gear(canvas,pulley,9.0,rect.position.y/7.0)
		canvas.draw_texture(textures["lift_cabin"],rect.position-Vector2(0,132))
		canvas.draw_texture(textures["lift_deck"],rect.position)
	else:
		canvas.draw_line(Vector2(float(spec["min_x"]),rect.position.y-36),Vector2(float(spec["max_x"])+80,rect.position.y-36),Color("#798795"),3)
		canvas.draw_line(Vector2(rect.get_center().x,rect.position.y-36),Vector2(rect.get_center().x,rect.position.y),Color("#798795"),2)
		canvas.draw_texture(textures["lift_deck"],rect.position)

func draw_crate(canvas: CanvasItem,rect: Rect2) -> void:
	canvas.draw_texture(textures["crate"],rect.position)
