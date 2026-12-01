# CA-ENV-002 — Plataformas e estruturas

Integração inicial da prancha aprovada para Cidade de Papelão. Quatro recortes PNG quantizados, com transparência onde necessária: ladder (24×10), rope_knot (12×14), support (5×44), moving_deck (64×10). Escadas repetem a textura respeitando LADDER_RUNG_SPACING; cordas mantêm o balanço original e ganham nó visual; apoios revestem as pernas das plataformas fixas; plataformas móveis conservam trilho e luz de estado. Todas as texturas são opcionais, com fallback anterior. Nenhuma alteração em física, geometria, controles, personagens ou lógica de progressão.

Pendente: validar no Godot Android/desktop, smoke test, refinamento visual se necessário. Pontes, elevadores, andaimes completos, novas alavancas e plataformas quebráveis permanecem na prancha conceitual e não foram implementados nem adicionados como PNGs. Próximo pacote: CA-ENV-003 — fundos e parallax.
