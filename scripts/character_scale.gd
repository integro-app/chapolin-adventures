extends RefCounted

# Escala corporal oficial. Medicao da sola ao topo da cabeca:
# antenas, chapeus, cabelos e acessorios nao entram na altura.

const ACTOR_HEIGHTS_METERS := {
	"chapolin": 1.55,
	"edgar_vivar": 1.70,
	"ramon_valdes": 1.77,
	"carlos_villagran": 1.80,
	"ruben_aguirre": 1.95
}

static func meters(actor_id: String) -> float:
	return float(ACTOR_HEIGHTS_METERS.get(actor_id, ACTOR_HEIGHTS_METERS["chapolin"]))

static func scale_against_chapolin(actor_id: String) -> float:
	return meters(actor_id) / meters("chapolin")

static func pixels_for_actor(actor_id: String, chapolin_pixels: float) -> float:
	return chapolin_pixels * scale_against_chapolin(actor_id)

static func validate() -> Array[String]:
	var errors: Array[String] = []
	if absf(meters("chapolin") - 1.55) > 0.001:
		errors.append("escala Chapolin alterada")
	if absf(meters("ramon_valdes") - 1.77) > 0.001:
		errors.append("escala Ramon Valdes alterada")
	if not (meters("chapolin") < meters("edgar_vivar") and meters("edgar_vivar") < meters("ramon_valdes") and meters("ramon_valdes") < meters("carlos_villagran") and meters("carlos_villagran") < meters("ruben_aguirre")):
		errors.append("ordem oficial de alturas invalida")
	return errors
