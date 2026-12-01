# CA-CP-SYSTEM-001 — Padrão oficial de checkpoints por fase

## Regra aprovada
- Uma fase possui um checkpoint principal, preferencialmente entre 40% e 60% do percurso jogável, em piso seguro. Em mapas não lineares, usar a metade do percurso principal, não a coordenada horizontal.
- Início é ponto inicial de respawn, não um segundo checkpoint. Passar pela mocinha salva normalmente. Se permanecer parado, toca o beijo sincronizado com CA-HERO-LOVE-001. Movimento cancela a cena; não bloquear controles.
- Ao final, resolução do problema da fase e ligação narrativa com a próxima. Não adicionar checkpoint final. Chefes, puzzles e condições de saída definidos por fase.
- Preservar a estrutura de 15 mundos conectados e aproximadamente 100 fases. Cada mundo tem sua história; a resolução específica de cada fase ainda será planejada.

## Aplicação inicial
Fase: Cidade de Papelão. Um checkpoint em (2100, 300), 43,75% de um mapa de 4800 px, posição existente em piso seguro após primeira corda e antes da primeira patrulha. Figurino vermelho. Quatro pontos anteriores retirados. Diálogo antigo em (2880, 300) continua como evento separado. Resolução e saída atuais mantidas até aprovação narrativa.

## CA-CP-GIRL-BASE-001
Base visual: mocinha do vestido vermelho já integrada. Rosto, corpo, altura, escala, âncora dos pés, seis poses de beijo, direção e timing permanecem. Variar exclusivamente cabelo e roupa por fase (acessórios somente como parte do figurino). Não redesenhar anatomia. Manter compatibilidade com os oito quadros do Chapolin, beijo no tempo 0,30 s e duração total 1,10 s. Idle e beijo devem usar mesma variante. Reusar os dois atlas atuais como referência de implementação, não inventar arte definitiva para outras fases.

## Catálogo preliminar de variantes (propostas, não atribuições definitivas)
| Ambiente | Roupa | Cabelo |
|---|---|---|
| Cidade de Papelão | vestido vermelho aprovado | ondulado original |
| Cidade / investigação | vestido azul retrô | preso lateralmente |
| Velho Oeste | vestido de época | trança |
| Mansão / mistério | vestido clássico escuro | coque |
| Selva | roupa de expedição | rabo de cavalo |
| Laboratório | avental sobre roupa temática | preso |
| Japão | figurino temático | coque baixo |
| Espaço | uniforme futurista retrô | curto |
| Conto de fadas | vestido de época | longo |
| Neve | casaco de inverno | preso sob gorro |
| Praia / cinema | roupa de verão | ondulado |
| Penitenciária / cidade | roupa civil temática | curto |
| Pré-história | figurino cenográfico | tranças |
| Piratas / ilhas | roupa marítima de época | preso com faixa |

As variantes por fase serão registradas conforme a grade definitiva de mundos e fases, com IDs CA-CP-GIRL-Wxx-Fyy. Não produzir 100 folhas antecipadamente. Próximo passo: validar a fase com checkpoint único, depois produzir o primeiro figurino adicional conforme a fase escolhida.

## Compatibilidade
Saves antigos: índices 2–4 retornam ao ponto único; índices anteriores retornam ao início, mantendo inventário, medalhas, vidas, puzzles e demais campos já salvos. Saves novos registram versão do layout. Testes de quantidade, localização, segurança, migração e evento narrativo acrescentados. Execução Godot Android ainda precisa ser validada.

## Evolução aprovada — elenco CA-CP-CAST-001
A matriz visual passa a ser individual por atriz: rosto, anatomia e altura próprios. A base vermelha existente permanece intacta. As caracterizações variam cabelo, perucas, maquiagem, roupa e acessórios, preservando a escala. A reação do herói depende da personagem interpretada, não da atriz. Ver `ca-cp-cast-001.md`. A produção de novos sprites ocorrerá conforme a necessidade de cada fase.
