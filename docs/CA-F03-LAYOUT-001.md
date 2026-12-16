# CA-F03-LAYOUT-001 — O Ventríloquo / teatro

Status: candidato de cenário e percurso, disponível no seletor Modo de Teste. Não é GOLD; nenhum inimigo, chefe, diálogo ou missão definitiva. A campanha continua terminando o episódio 02 sem avanço automático para o 03.

## Layout
- 4800 unidades horizontais, cinco atos: entrada, palco, camarins, oficina cênica, bastidores.
- Nível superior: y=60, seis grandes passarelas e cinco plataformas intermediárias y=170.
- Nível central: y=300, ponto inicial x=120 e saída x=4680.
- Nível inferior: y=540, chão contínuo e cinco plataformas intermediárias y=410. Quedas dos vãos centrais permitem exploração do depósito.
- 21 escadas, 7 trampolins, 4 cordas, 3 elevadores/montacargas, 1 passarela móvel, 4 caixas empurráveis. Todos os elementos de travessia usam colisões reais do jogo.
- Checkpoint de teste x=2500. Nenhuma condição de combate ou missão bloqueia a saída; testes não alteram o save.
- Medalhas distribuídas nas três faixas para verificar rotas opcionais. Câmera vertical enquadra cada andar; limite de queda exclusivo da F03.

## Arte
CA-F03-ART-001: 32 módulos PNG extraídos das cinco folhas de produção (tileset, parallax, cenário, plataformas e detalhes). Camadas com deslocamentos independentes, cenografia não sólida, madeira, metal e alvenaria distinguem as rotas. Luzes, cortinas, camarins, adereços e mecanismos teatrais. Nenhuma animação do herói foi redesenhada. A arte compilada está em assets/art/f03, independente de pacotes externos.

## QA
`godot --headless --path . --script tests/f03_layout_smoke.gd`
Testa seletor, carregamento das 32 texturas, ausência de inimigos, apoios das escadas e seu controle, queda ao depósito, sete trampolins, quatro plataformas em movimento carregando o herói, câmera, checkpoint, saída e retorno a F01. Incluído na suíte de estabilidade. Validação visual e controles em Godot Android ainda pendentes; ajustar acabamento após teste no aparelho.
