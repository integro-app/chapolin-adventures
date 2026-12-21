# CA-F05-ENV-INTERACTION-001 — Apoios de cenário

Protótipo jogável de Mundo 01 → Fase 05 (A construção), no seletor de testes. Usa apenas a arte já integrada, sem editar PNGs, HUD, parallax ou animações. Os objetos preservam posição e tamanho. As faces jogáveis ficam no mesmo plano do Chapolin; objetos de fundo continuam sem colisão.

| Apoio opcional | Setor / nível | Superfície no mapa (x, y, largura) |
| --- | --- | --- |
| Mesa da planta | I / principal | 40, 241, 71 |
| Carretel | IV / principal | 2847, 242, 36 |
| Pilha de tijolos | V / fundações | 3607, 496, 34 |

O herói passa por baixo e pousa por cima. As superfícies seguem os pixels opacos do topo e recebem um discreto realce. Não criam paredes laterais nem pontos de agarrar, não mudam o percurso obrigatório e não acrescentam coletáveis, checkpoints ou inimigos. Não são empurráveis nem destrutíveis.

Validação: o teste de layout verifica a arte real, salto, pouso e saída de cada peça. O teste de percurso percorre a fase do início à saída com o controlador real. Esses testes não substituem a revisão visual e dos controles em Android físico.
