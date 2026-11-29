extends RefCounted

# Avaliacao e recordes independentes da cena. A mesma regra pode ser usada
# por todas as fases futuras sem duplicar logica de rank no HUD.

const RANK_VALUE := {"C": 0, "B": 1, "A": 2, "S": 3}

static func evaluate(stats: Dictionary) -> Dictionary:
	var medals: int = int(stats.get("medals", 0))
	var medals_total: int = maxi(0, int(stats.get("medals_total", 0)))
	var enemies: int = int(stats.get("enemies", 0))
	var enemies_total: int = maxi(0, int(stats.get("enemies_total", 0)))
	var secrets: int = int(stats.get("secrets", 0))
	var secrets_total: int = maxi(0, int(stats.get("secrets_total", 0)))
	var perfect_health: bool = bool(stats.get("perfect_health", false))

	var points: int = medals + enemies + secrets * 2 + (1 if perfect_health else 0)
	var max_points: int = medals_total + enemies_total + secrets_total * 2 + 1
	var ratio: float = float(points) / maxf(1.0, float(max_points))
	var rank := "C"
	if ratio >= 0.92:
		rank = "S"
	elif ratio >= 0.76:
		rank = "A"
	elif ratio >= 0.55:
		rank = "B"

	return {
		"rank": rank,
		"points": points,
		"max_points": max_points,
		"ratio": ratio,
		"time_seconds": maxf(0.0, float(stats.get("time_seconds", 0.0))),
		"damage_taken": maxi(0, int(stats.get("damage_taken", 0))),
		"lives_lost": maxi(0, int(stats.get("lives_lost", 0))),
		"medals": medals,
		"secrets": secrets,
		"enemies": enemies
	}

static func merge_record(previous: Dictionary, result: Dictionary) -> Dictionary:
	var record: Dictionary = previous.duplicate(true)
	var clears: int = int(record.get("clears", 0))
	record["clears"] = clears + 1

	var new_rank: String = String(result.get("rank", "C"))
	var old_rank: String = String(record.get("best_rank", ""))
	if old_rank.is_empty() or int(RANK_VALUE.get(new_rank, 0)) > int(RANK_VALUE.get(old_rank, -1)):
		record["best_rank"] = new_rank

	record["best_medals"] = maxi(int(record.get("best_medals", 0)), int(result.get("medals", 0)))
	record["best_secrets"] = maxi(int(record.get("best_secrets", 0)), int(result.get("secrets", 0)))
	record["best_enemies"] = maxi(int(record.get("best_enemies", 0)), int(result.get("enemies", 0)))
	record["best_points"] = maxi(int(record.get("best_points", 0)), int(result.get("points", 0)))

	var new_time: float = float(result.get("time_seconds", 0.0))
	var old_time: float = float(record.get("best_time_seconds", 0.0))
	if new_time > 0.0 and (old_time <= 0.0 or new_time < old_time):
		record["best_time_seconds"] = new_time

	var new_damage: int = int(result.get("damage_taken", 0))
	if not record.has("least_damage") or new_damage < int(record.get("least_damage", 999999)):
		record["least_damage"] = new_damage

	var new_lives_lost: int = int(result.get("lives_lost", 0))
	if not record.has("least_lives_lost") or new_lives_lost < int(record.get("least_lives_lost", 999999)):
		record["least_lives_lost"] = new_lives_lost

	return record
