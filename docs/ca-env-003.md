# CA-ENV-003 — Cidade de Papelão: cenografia, fundos e parallax

Integração no renderizador principal da campanha. Cinco recortes da prancha criada, com redução e quantização para pixel art, transparência nas quatro camadas de sobreposição, filtro nearest já existente. Não são TileMap nem colisores.

| Arquivo | Dimensões | Fator horizontal | Escala uniforme |
| --- | --- | --- | --- |
| sky.png | 320×30 | 0,08 | 5× |
| mountains.png | 320×27 | 0,22 | 5× |
| facades.png | 384×45 | 0,52 | 4× |
| rig.png | 224×26 | 1,0 | 3× |
| curtain.png | 84×28 | 1,12 relativo ao limite | 2× |

As fachadas recebem contraste reduzido para não competir com plataformas, inimigos e itens. As cortinas ficam nos limites do estúdio e não cobrem o caminho central. O fundo novo substitui os fundos antigos apenas se os cinco recursos forem carregados; em caso contrário, o renderizador anterior continua completo. Mantidos os quatro atos, cenários específicos, letreiros, efeitos de luz dos sets, controles, câmera (incluindo Nanicolina), HUD, geometria e arte dos personagens. Não se alterou Stage, main.tscn ou regras de progressão.

A prancha original também mostra escoras e adereços laterais que não foram recortados neste pacote; serão tratados no pacote de props. Repetição de faixas e transições devem ser conferidas visualmente. As escalas e velocidades são valores iniciais de direção de arte.

Validação: hashes dos cinco PNGs conferidos contra os recortes locais. Executar teste de importação no Godot, teste de recursos e smoke test da campanha antes de aprovar arte; depois verificar câmera móvel, nano, limites, ausência de emendas distrativas e legibilidade dos sprites. Motor não executado neste ambiente.

```bash
godot --headless --path . --editor --import
godot --headless --path . --script tests/env_003_assets_test.gd
bash tools/run-smoke.sh
```
