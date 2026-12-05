extends RefCounted

# Regras oficiais de itens e habilidades, separadas da fase e da arte.

const ITEMS := {
	"ch_coin": {"category":"currency","per_extra_life":100},
	"special_medal": {"category":"rank"},
	"extra_life": {"category":"life","amount":1},
	"surprise_barrel": {"category":"container"},
	"golden_heart": {
		"category": "currency",
		"per_extra_life": 100
	},
	"sandwich_common": {
		"category": "heal",
		"heal_hearts": 1,
		"full_heal": false,
		"asset": "res://assets/items/sandwich_common.webp"
	},
	"sandwich_rare": {
		"category": "heal",
		"heal_hearts": 99,
		"full_heal": true,
		"asset": "res://assets/items/sandwich_rare.webp"
	},
	"hammer": {
		"category": "ability",
		"shield_hits": 1,
		"can_break_fragile": true,
		"can_attack": true
	},
	"horn": {
		"category": "ability",
		"max_charges": 3,
		"base_stun_seconds": 3.5
	},
	"nanicolina": {
		"category": "ability",
		"max_charges": 3,
		"duration_seconds": 9.0,
		"visual_scale": 0.34
	}
}

static func profile(item_id: String) -> Dictionary:
	return ITEMS.get(item_id, {})

static func golden_hearts_per_life() -> int:
	return int(ITEMS["golden_heart"]["per_extra_life"])

static func heal_amount(item_id: String, current_health: int, max_health: int) -> int:
	var item: Dictionary = profile(item_id)
	if item.is_empty() or String(item.get("category", "")) != "heal":
		return current_health
	if bool(item.get("full_heal", false)):
		return max_health
	return mini(max_health, current_health + maxi(0, int(item.get("heal_hearts", 0))))

static func planned_art_assets() -> Array[String]:
	var pending: Array[String] = []
	for item_id in ["sandwich_common", "sandwich_rare"]:
		var path: String = String(ITEMS[item_id].get("asset", ""))
		if not path.is_empty() and not ResourceLoader.exists(path):
			pending.append("%s -> %s" % [item_id, path])
	return pending
