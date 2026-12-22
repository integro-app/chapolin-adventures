extends RefCounted

# Regras de combate separadas da arte. Cada personagem pode ter seu proprio
# perfil sem duplicar logica dentro do main.gd.

const HERO_ATTACKS := {
	"attack_1": {
		"damage": 1,
		"reach": 70.0,
		"hit_height": 48.0,
		"hit_bottom_offset": 18.0,
		"stun": 0.24,
		"knockback": 12.0,
		"caption": "PA!"
	},
	"attack_2": {
		"damage": 1,
		"reach": 72.0,
		"hit_height": 54.0,
		"hit_bottom_offset": 12.0,
		"stun": 0.32,
		"knockback": 22.0,
		"caption": "POF!"
	},
	"attack_3": {
		"damage": 1,
		"reach": 78.0,
		"hit_height": 60.0,
		"hit_bottom_offset": 8.0,
		"stun": 0.52,
		"knockback": 48.0,
		"caption": "TUM!"
	},
	"air_attack": {
		"damage": 1,
		"reach": 62.0,
		"hit_height": 62.0,
		"hit_bottom_offset": 22.0,
		"stun": 0.38,
		"knockback": 28.0,
		"caption": "PAM!"
	},
	"hammer": {
		"damage": 2,
		"reach": 78.0,
		"hit_height": 70.0,
		"hit_bottom_offset": 4.0,
		"stun": 0.52,
		"knockback": 48.0,
		"caption": "MARRETA!"
	}
}

const ENEMIES := {
	"tripa_seca": {
		"max_health": 5,
		"walk_speed": 46.0,
		"chase_speed": 102.0,
		"alert_range": 240.0,
		"attack_range": 58.0,
		"attack_windup": 0.48,
		"attack_cooldown": 1.25,
		"attack_damage": 1,
		"attack_hit_height": 82.0,
		"attack_hit_bottom_offset": 6.0,
		"preferred_range": 125.0,
		"retreat_range": 102.0,
		"retreat_speed": 52.0,
		"post_attack_recovery": 0.42,
		"horn_resistance": 0.72,
		"phase_thresholds": [0.40],
		"phase_two_health_ratio": 0.40,
		"phase_two_chase_mult": 1.16,
		"phase_two_windup_mult": 0.82,
		"phase_two_cooldown_mult": 0.86,
		"phase_two_retreat_mult": 1.12,
		"body_half_width": 15.0,
		"actor_id": "ramon_valdes",
		"death_duration": 0.82
	},
	"capanga": {
		"max_health": 2,
		"walk_speed": 38.0,
		"chase_speed": 52.0,
		"alert_range": 125.0,
		"attack_range": 37.0,
		"attack_windup": 0.58,
		"attack_cooldown": 1.55,
		"attack_damage": 1,
		"attack_hit_height": 72.0,
		"attack_hit_bottom_offset": 4.0,
		"preferred_range": 32.0,
		"retreat_range": 0.0,
		"retreat_speed": 40.0,
		"post_attack_recovery": 0.55,
		"horn_resistance": 1.0,
		"body_half_width": 13.0,
		"height_scale": 3.85,
		"death_duration": 0.55
	}
}

static func hero_attack(state: String) -> Dictionary:
	return HERO_ATTACKS.get(state, HERO_ATTACKS["attack_1"])

static func enemy(kind: String) -> Dictionary:
	if kind == "capanga_forte":
		var profile: Dictionary = ENEMIES["capanga"].duplicate(true)
		profile.merge({"max_health":3,"chase_speed":65.0,"alert_range":156.0,"attack_windup":0.49,"attack_cooldown":1.42,"horn_resistance":0.8},true)
		return profile
	if kind == "capanga_leve":
		var profile: Dictionary = ENEMIES["capanga"].duplicate(true)
		profile["max_health"] = 1
		return profile
	return ENEMIES.get(kind, ENEMIES["capanga"])
