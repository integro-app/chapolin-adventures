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

## CA-F03-FIX-002 · carregamento e sprites
- Fontes PNG e WebP decodificadas diretamente, mantendo o recurso importado como alternativa para exportação. O teste verifica todas as folhas também com o cache de importação ausente.
- A F03 contém sete folhas originais do CA16-REFINED-001-LOTE1 em assets/art/f03/ca16. Não requer only.txt. Mantém os seis atlas de movimento oficiais e os arquivos opcionais de outras fases. O laboratório também pode abrir as sete folhas incluídas.
- Entrada e saída da escada usam 12 e 14 quadros ao longo da duração existente. Pivôs de contato acompanham a posição física no mundo. Física, duração e dano preservados. Aprovação visual no Android pendente.
- O rodapé da fase mostra a revisão instalada e a quantidade de texturas carregadas. Com o Godot fechado, execute no Termux a partir de ~/chapolin-adventures após git fetch origin main: git show FETCH_HEAD:tools/atualizar-f03.sh | bash
- O atualizador verifica os blobs do Git, salva cópias dos arquivos a substituir e confere o conteúdo instalado no projeto Documents/ChapolinAdventures. Não limpa a pasta, os saves ou os pacotes opcionais.
