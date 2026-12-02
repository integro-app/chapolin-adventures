# CA-ART-PARALLAX-001 — Premium Cinematic Depth

Revisão de integração do parallax sobre o padrão CA-VISUAL-MASTER-001. Substitui o panorama composto de CA-ART-TILE-001 por seis recortes raster independentes em atlas WebP lossless 528×984 (6 células de 528×164). Arte extraída do panorama da prancha aprovada, com máscaras de silhueta e reconstrução das regiões encobertas. Não foi pintado um cenário totalmente novo. Arte anterior permanece no repositório.

| Plano | Fator horizontal |
|---|---:|
| Céu | 0,08 |
| Nuvens | 0,12 + deriva de 1,25 unidades/s |
| Montanhas distantes | 0,22 |
| Montanhas próximas | 0,34 |
| Cidade distante e torre | 0,52 |
| Fachadas e estruturas de papelão | 0,75 |
| Plano jogável e adereços existentes | 1,00 |
| Equipamentos em primeiro plano | 1,12 local |

Painéis com alternância espelhada, margens de cobertura e fatores verticais progressivos, usando a transformação de câmera já existente. Céu ampliado para acomodar a câmera vertical. A deriva usa período de dois painéis para preservar a continuidade. 13 colocações de equipamentos de estúdio no primeiro plano, usando recortes já aprovados e tint escuro; topo em y=318, abaixo do piso em y=300. Sem novos colisores, lógica, física, mudança de HUD ou sprites.

## Validação
Atlas SHA Git 27f1afe7e3dae27dfd19715301bf2d36c6b288f3. Prévia estática das seis camadas conferida. Testes de dimensões, cobertura, adjacência espelhada e áreas de primeiro plano adicionados, não executados no motor. Godot e Android não disponíveis nesta sessão. A decomposição de uma arte composta exige reconstrução das áreas ocultas; conferir em movimento eventuais resíduos nas silhuetas, repetição espelhada, diferença de escala e câmera Nano nos quatro atos. Meta de 60 FPS ainda depende de medição. Iluminação dinâmica completa fica para CA-ART-LIGHT-001.
