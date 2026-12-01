# CA-VISUAL-MASTER-001 — Matriz gráfica aprovada
Aprovada pelo usuário em 01/12/2026. Referência visual oficial para todos os mundos, subordinada à CA-ART-DIRECTION-001.

![Mockup aprovado da Cidade de Papelão](art/ca-visual-master-001.webp)

Cópia WebP de 1672×941 do mockup aprovado. É referência de arte, não screenshot do motor nem textura de nível. As cores, materiais, composição, sombras, iluminação, cenografia de televisão, pixel art detalhada e acabamento são o objetivo. Não incorporar a imagem inteira como fundo jogável. O HUD ilustrado, quantidades de itens, escala aparente, novas armadilhas e poses não substituem as regras e assets aprovados; o herói permanece com três pontos de saúde e sua matriz visual oficial.

## Pipeline CA-MASTER-BASE-001
| Pacote | Resultado necessário |
|---|---|
| CA-VISUAL-MASTER-002 | Guia técnico: grade de pixels, escala, paleta, amostras de materiais, resolução, ancoragem, nomenclatura e padrão de atlas. |
| CA-ART-TILE-001 | Prancha raster de piso, bordas, cantos, interior, madeira, suporte e plataforma; variações que se encaixam. |
| CA-ART-PROP-001 | Pranchas transparentes de portas, janelas, fachadas, câmera de TV, tripé, refletor, caixas, plantas, barril, cabos e escoras. |
| CA-ART-PARALLAX-001 | Céu, montanhas pintadas, cidade distante, fachadas próximas, bastidores e primeiro plano; sem personagens nem HUD embutidos. |
| CA-ART-LIGHT-001 | Luz ambiente, máscaras de sombra, feixes, brilho localizado e partículas. |
| CA-ART-HAZARD-001 | Arte de mecanismos e obstáculos existentes, estados ativos/inativos, bordas e destruição. |
| CA-VISUAL-SLICE-001 | Uma tela jogável representativa no Godot, com assets reais e geometria atual, comparada ao mockup. |
| CA-ART-STAGE-001 | Aplicação do padrão aprovado nos quatro atos; testes de transição e desempenho. |

## Contrato de integração
- Gerar assets raster separados em PNG com transparência quando necessário; recortar e limpar bordas, definir pivôs, manter grade comum e filtro nearest. Comprimir somente sem perda visual relevante.
- Medir a escala a partir do herói oficial. Preservar as coordenadas lógicas do viewport atual 640×360 e física; experimentar resolução de renderização superior para arte rica, sem simplesmente ampliar sprites. Validar nitidez, câmera, compatibilidade Android e orçamento de memória antes de alterar resolução.
- Parallax com camadas distintas, cobertura sem emendas e visibilidade no zoom Nano. Colisores independentes, nenhuma plataforma falsa. Reutilizar os sistemas de jogo existentes.
- Avaliar a tela em movimento: contraste, fidelidade ao mockup, arte dos personagens, iluminação, legibilidade e estabilidade. Meta de 60 FPS a medir em aparelho representativo.
- Nenhum recurso é definitivo antes de validação visual e técnica. A produção de todos os atos depende da aprovação do trecho jogável.
- Manter o código atual como baseline técnica e não remover arte funcional até que a substituição seja validada.

Primeiro pacote proposto: CA-ART-TILE-001 — atlas de pisos e plataformas no material de papelão ondulado e madeira da imagem, com bordas modulares, superfície caminhável e variantes. Depois integrar em uma região de teste, antes de produzir em massa.
