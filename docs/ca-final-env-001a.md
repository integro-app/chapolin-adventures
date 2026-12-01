# CA-FINAL-ENV-001A — Modern Retro Cinematic, revisão integrada

## Escopo
Revisão de produção dos quatro atos, da entrada em x=0 à saída em x=4800. Mantidos Stage, colisões, posições, regras, personagem, inimigos, câmera, HUD e save. Assets originais em SVG de grade pixelada, importados pelo Godot; nenhum asset externo copiado.

| Arquivo | Dimensões | Uso |
|---|---:|---|
| floor_variants.svg | 1152×60 | 12 células de 96×60; 3 variantes por ato |
| platform_variants.svg | 1152×18 | 12 células de 96×18 |
| horizon.svg | 2048×120 | silhuetas a fator 0,32 |
| city_strip.svg | 3072×190 | fachadas contínuas a fator 0,52 |
| dressing.svg | 512×96 | 8 células de 64×96, 20 colocações |
| exit_atlas.svg | 130×100 | 2 estados de 65×100 |
| lamp_glow.svg | 128×128 | 12 fontes localizadas no plano do set |
| contact_shadow.svg | 128×32 | sombras de contato das caixas |

Céu 0,08, montanhas 0,22, horizonte 0,32, cidade 0,52, sets/props/rig 1,0 e cortinas existentes 1,12. Transformação original da câmera e zoom Nano mantida. Arquitetura e adereços ficam atrás da geometria jogável; culling com margem. Atlas originais mantidos no repositório. Variantes determinísticas em posição de mundo, recortadas nos limites reais.

## Acabamento funcional
- Marcas de borda de queda somente no lado sólido.
- Porta final com estados de bloqueio e abertura vinculados à condição existente, sem alterar requisitos.
- Reforço visual de vigas, passagem Nano, plataformas móveis e alavancas.
- Fragmentos de papelão e poeira com dissipação no tempo existente de quebra.
- Iluminação localizada com pulsação discreta no fundo, não sobre HUD ou personagens. Efeitos de combate existentes preservados.
- Sem novos obstáculos ou mudança da lógica dos atuais.

## Revisão de qualidade
Esta é uma revisão implementada, não aprovação definitiva nem pintura manual de todos os cenários. Godot CLI e execução Android indisponíveis nesta sessão. Testes adicionados (não executados) para atlas, variantes e baseline de obstáculos. Conferir quatro atos, câmera vertical e Nano, continuidade do parallax, leitura de armadilhas, colisões, desempenho e porta final. As ilustrações finais, animações dos inimigos, trilha, narrativa e QA completa são pacotes separados e permanecem pendentes.
