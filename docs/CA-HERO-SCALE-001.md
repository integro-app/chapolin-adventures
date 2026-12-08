# CA-HERO-SCALE-001 — escala visual CA-16
Data: 2026-12-07. Baseline 02f1b13. Altura canônica do Chapolin: 1,55 m, sem antenas; STAND_HEIGHT = 101 é uma referência de colisão, não a altura anatômica do desenho. O código dos cinco atlas 192×192 desenhava em tamanho nativo. Corrigido apenas o retângulo de renderização, usando CharacterScale.calibrated_pixels_for_actor("chapolin",101) = aproximadamente 91,68 unidades de referência corporal, compatível com a calibração existente do elenco. Não alterados PNGs, colisão, velocidade, cadence, âncoras de física, câmera, poderes ou outros personagens.
 
| Atlas | Referência estimada topo da cabeça/sola em pose estendida (px) | Escala aproximada |
|---|---:|---:|
| walk 004 | 100 | 0,917 |
| jump 005 | 103 | 0,890 |
| run 006 | 104 | 0,881 |
| run start 007 | 100 | 0,917 |
| run stop 009 | 104 | 0,881 |
 
As referências são estimativas de inspeção visual das folhas efetivamente publicadas, não medidas anatômicas exatas. Fator uniforme por ação, pivot (96,176) fixo, sem redimensionar individualmente os quadros. Não confundir altura visual com dimensões do atlas. Revisar em jogo ao lado dos NPCs e na transição de/para idle legado. Agachamento 010 continua não publicado: não integrar sem nova escala e seleção correta das poses (entrada 0–4, sustentação 4, saída 5–7). A revisão facial, proporções e movimento não está concluída: manter corrida aprovada como referência; refinar walk, jump e transições. Em especial, revisar halos/recortes e expressão em start 007/stop 009. Assets legados com âncoras de mão, itens e demais ações exigem calibração própria; não aplicar escala genérica. Testes de regressão ampliados para pivô, proporção, altura nominal e cinco atlas nas duas fases. Validação visual Android pendente.
