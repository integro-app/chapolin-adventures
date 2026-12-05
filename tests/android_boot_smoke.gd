extends SceneTree
const Safe = preload("res://scripts/safe_texture.gd")
const Items = preload("res://scripts/f02_items.gd")
const Tiles = preload("res://scripts/premium_tiles.gd")
# Must run with real originals, including a cold editor-import cache.
const REQUIRED := ["res://assets/art/items/ca_item_system_001/coin_spin.png","res://assets/art/items/ca_item_system_001/life_spin.png","res://assets/stage/ca_art_tile_001/atlas.webp","res://assets/hud/v5/premium_atlas.webp","res://assets/stage/ca_final_env_001/floor_atlas.svg","res://assets/stage/ca_final_env_001/deck_atlas.svg","res://assets/stage/ca_final_env_001/props_atlas.svg","res://assets/stage/ca_final_env_001/crate.svg","res://assets/stage/ca_final_env_001/fragile.svg","res://assets/stage/ca_final_env_001a/floor_variants.svg","res://assets/stage/ca_final_env_001a/platform_variants.svg","res://assets/stage/ca_final_env_001a/horizon.svg","res://assets/stage/ca_final_env_001a/city_strip.svg","res://assets/stage/ca_final_env_001a/dressing.svg","res://assets/stage/ca_final_env_001a/exit_atlas.svg","res://assets/stage/ca_final_env_001a/lamp_glow.svg","res://assets/stage/ca_final_env_001a/contact_shadow.svg","res://assets/stage/ca_w01_env_001/atlas.webp","res://assets/stage/ca_w01_env_001/parallax.webp","res://assets/stage/ca_env_002/structures_atlas.png","res://assets/cast/checkpoint_red.png","res://assets/cast/checkpoint_purple.png","res://assets/cast/checkpoint_kiss_red.webp","res://assets/cast/checkpoint_kiss_purple.webp","res://assets/cast/enemy_light.png","res://assets/cast/enemy_medium.png","res://assets/cast/npc_worker.png"]
var failed := false
func check(ok: bool,label: String) -> void:
	if not ok:
		failed=true
		push_error("ANDROIDBOOT: "+label)
func _initialize() -> void:
	call_deferred("_run")
func _run() -> void:
	for path in REQUIRED:
		var tex: Texture2D=Safe.load_texture(path)
		check(tex!=null and tex.get_width()>0 and tex.get_height()>0,"source decodes "+path)
	check(Items.COIN!=null and Items.COIN.get_size()==Vector2(224,28),"actual coin atlas")
	check(Items.LIFE!=null and Items.LIFE.get_size()==Vector2(224,28),"actual life atlas")
	check(Tiles.ATLAS.get_size()==Vector2(1024,675),"actual tile atlas")
	check(Safe.load_texture("res://__missing_boot_texture__.png")==null,"missing source nonfatal")
	var placeholder: Texture2D=Safe.load_or_placeholder("res://__missing_boot_texture__.png",Vector2i(28,28))
	check(placeholder!=null and placeholder.get_size()==Vector2(28,28),"placeholder safe dimensions")
	print("CA-ANDROID-BOOT-002: ","FALHA" if failed else "OK")
	quit(1 if failed else 0)
