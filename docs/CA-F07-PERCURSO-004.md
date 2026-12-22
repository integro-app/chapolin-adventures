# CA-F07-PERCURSO-004 — Fuga pelos telhados, caminhos de recuperação

O casal pede ajuda, o jogador busca a chave no porão, descobre o quarto vazio, segue as pegadas e reencontra Bebê após a perseguição ao Tripa Seca. A ordem dos objetivos, o checkpoint único, a saída e o cronômetro adaptado à posição foram preservados.

- Na rota superior, permanecem o primeiro vão e os quatro vãos entre as casas.
- No anexo, duas subidas repetidas por escada deram lugar a pulos de recuperação: caixote sobre a varanda na primeira casa, mesa na segunda. Um terceiro apoio, caixote perto da casa final, oferece alternativa à escada. Os apoios usam os sprites já aprovados e têm superfície física no topo desenhado. As escadas que ligam as varandas à rua continuam acessíveis.
- A trilha de CH marca os degraus de retorno; dois CH foram reposicionados sem mudar a contagem, ordem de índices ou recompensa. O capanga vigia só a rota baixa de exploração na varanda seguinte; a perseguição superior não exige combate.
- Sem novos assets, sem mudança de física, sem outro ponto de retorno. Layout de checkpoint inalterado.

## Evidência

Godot 4.8 headless: teste integral com inputs chega à saída com chave, três objetivos, checkpoint ativo, três vasos evitados, cinco vidas, três corações, zero dano e cinco vãos saltados. O teste de segmentos executa saltos reais sobre mesa e caixotes e um segundo salto até o telhado, testa recuperação antiga e movimentação do capanga na varanda. Os testes de fachadas, arte/armadilhas e áudio passaram. Revisão visual no aparelho e aceite do diretor continuam pendentes.
