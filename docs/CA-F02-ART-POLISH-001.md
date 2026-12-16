# CA-F02-ART-POLISH-001 — acabamento de composição

Base: fa541d7cc8a06828f82e997c0ec3934ed6c249eb (quatro workflows concluídos com sucesso).

- F02: sombras com penumbra e núcleo, ancoradas antes do recorte na superfície física; incluem trampolins, não atravessam poços.
- Master art: parallax horizontal e vertical alinhado a pixels em módulos intermediários/rig cenográfico apenas. Fallback bundled: o plano intermediário do piloto usa sua própria velocidade vertical, sem ultrapassar a textura. Portais, apoios, máquinas, objetos fixos e plano jogável permanecem ancorados no mundo.
- Texturas existentes e filtro NEAREST preservados. Acabamento discreto no topo e face dos pisos/plataformas Master, limitado ao material e à janela visível.
- Feixes suavizados por alpha nos vértices; continuam atrás da jogabilidade. Sem shader, novos assets ou filtro global sobre os personagens.
- Estado real do safety hold alimenta as lâmpadas das máquinas (âmbar em movimento, verde parada, vermelho durante retenção). Não altera o cálculo da trajetória, física, relógio local ou economia.
- Testes: sombras/pad/poço; alinhamento e separação de planos; retenção e retomada real da máquina. Laboratório de referência e F01 mantêm suas rotas de renderização; o laboratório compartilha a melhoria de sombra F02, não a nova composição Master.

Limites: refinamento de runtime, não substituição de arte; profundidade vertical é cenográfica e não representa geometria física. A nitidez final depende da resolução da tela e dos PNGs instalados. Capturas CI e teste físico Android ainda necessários para validação artística, desempenho e certificação GOLD.
