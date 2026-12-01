# CA-FINAL-ENV-001 — Acabamento da Cidade de Papelão
Primeira revisão de acabamento, sem alterar stage_test.gd, cenas, física, controles ou personagens.

## Entrega
- Atlas SVG pixel-grid de piso 384×60 e plataforma 384×18: quatro células de 96 px com madeira, papel pintado, juntas, desgaste, fixações e paleta de cada ato.
- Atlas transparente 240×64: escora, câmera de estúdio, painel de controle, refletor e armário técnico. 14 colocações de fundo não colidíveis, com contraste reduzido.
- Caixa 36×36 com reforço diagonal e painel quebrável 22×44 com rachaduras, ajustados ao retângulo de colisão.
- Contorno contínuo no topo jogável; renderização de tiles limitada à janela visível com margem, recortes no fim das plataformas. Parallax CA-ENV-003 e cenários por ato mantidos; cor de preenchimento e feixes menos saturados. Mantidos escadas, cordas, mecanismos e saída.
- Regression Guard corrigido para a regra aprovada de um checkpoint.
- Testes de tamanhos, recortes, seleção de ato, colocação e geometria; sincronizador verifica novos arquivos.

## Limites
Arte criada como atlas vetorial em grade pixelada, importado pelo Godot e filtrado nearest; não é uma nova pintura integral do cenário. É revisão visual inicial, não aprovação definitiva. Não foram executados Godot nem testes em aparelho nesta sessão. Validar continuidade das emendas, contraste de obstáculos, zoom Nano, câmera, colisões e desempenho nos quatro atos. Próxima revisão após teste: detalhes localizados, iluminação, porta de saída e mecanismos conforme feedback, sem modificar jogabilidade.

## CA-ART-DIRECTION-001 — Modern Retro Cinematic
Diretriz artística oficial aprovada em 01/12/2026. Ver [ca-art-direction-001.md](ca-art-direction-001.md). Todos os novos assets e revisões devem respeitar esse padrão; a Cidade de Papelão será a primeira fase de referência. Os atlas iniciais de CA-FINAL-ENV-001 são base estrutural até aprovação visual e técnica.

## Revisão CA-FINAL-ENV-001A
Ver [ca-final-env-001a.md](ca-final-env-001a.md). Novo horizonte e faixa de cidade, atlas de variações, arquitetura, iluminação localizada, porta e feedback visual de mecanismos/fragmentos. Arte e desempenho aguardam aprovação em jogo.
