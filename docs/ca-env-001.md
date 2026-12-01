# CA-ENV-001 — Cidade de Papelão

Integração visual inicial: recortes da prancha CA-16, `floor.png` (64×46) e `platform.png` (80×10), reduzidos e quantizados para uso modular. O renderizador existente repete os recortes dentro dos retângulos de piso e plataforma fixa, recortando a última peça. Mantém arte anterior como fallback. A geometria, controles, personagens, objetos, plataformas móveis e colisões permanecem inalterados.

Pendente: validação visual no Godot Android/desktop, smoke test, recorte e normalização das demais peças (paredes, cantos, rampas, acabamentos), atlas completo e TileSet nativo se a migração do renderizador for aprovada.
