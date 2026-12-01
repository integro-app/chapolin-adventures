# CA-ART-TILE-001 — Premium Cardboard Tileset (integração 1)

Recortes feitos diretamente da prancha visual aprovada, sem redesenhar o material por código e sem usar a imagem completa como textura de fase. Atlas WebP lossless 1024×675 com 53 regiões independentes, transparência extraída por máscara de fundo e panorama WebP 529×164. SHA Git atlas 378051c4d1edce70ecda6288fd98aadac17d59af; panorama 8aa68bb2d69c0714022482610184869662549867.

## Implementação
- Oito variantes de piso e quatro de plataforma repetidas com recorte final nas dimensões originais. Suportes em madeira, caixas, painéis frágeis, fachada, arquitetura e adereços raster. 26 colocações arquitetônicas e 35 adereços nos quatro atos.
- Panorama composto da prancha, repetição espelhada a 0,22; céu existente a 0,08, fachadas raster a 0,52, set e rig a 1,0, cortinas existentes a 1,12. O panorama contém céu/montanhas/cidade unidos na mesma camada, não são três texturas independentes. Decomposição integral em camadas e pintura sem emendas ainda requerem arte própria.
- Porta final em dois estados, plataformas móveis, escadas funcionais com passo preservado, poeira de quebra. Espinhos decorativos no fundo das quedas existentes, sem novo dano nem colisão.
- Atlas registra também opções futuras (serra, corrente, mola, partículas, caixas especiais e demais variantes); não inventar mecânicas ou mudar regras de jogo para usar todos os desenhos.
- Mantidos Stage, inputs, herói, inimigos, save, HUD, câmera, física, áudio, cordas, checkpoint e requisitos de saída. Assets anteriores ficam no repositório.
- A prancha é um conceito composto, não um atlas de produção com transparência original; recortes têm limitações em bordas, luzes, resolução e encaixe. Teste visual em Android e eventual refinamento obrigatório antes de considerar arte final.

## Validação
Hashes dos arquivos raster conferidos contra recortes locais; atlas revisado visualmente em fundo neutro. Testes novos de dimensões, limites, variantes e geometria, ainda não executados (Godot CLI indisponível). Sincronizador verifica os dois arquivos e o módulo. Conferir 4 atos, arte em movimento, câmera Nano, degraus e interação, performance, contraste e ausência de falhas de recorte.
