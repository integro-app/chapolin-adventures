# Chapolin Adventures — baseline de produção

Atualizado em 2026-12-01.

## Baseline jogável preservada

A Cidade de Papelão mantém a progressão original validada:
- 3 caixas;
- placa de pressão e grade original;
- 4 escadas;
- 2 cordas;
- 2 alavancas;
- 2 plataformas móveis;
- checkpoint;
- passagens de Nanicolina;
- painéis frágeis e segredos;
- porta final;
- 6 medalhas;
- 3 patrulhas de inimigos.

Combate não cria grades, não bloqueia a saída e não substitui a lógica de puzzles.

## Sistemas implementados nesta baseline

- aceleração/desaceleração e controle aéreo;
- coyote time e jump buffer;
- pulo de altura variável;
- combo de 3 golpes com input buffer, hitstop, knockback e facing travado;
- ataque aéreo, um por salto;
- hitboxes e hurtboxes independentes;
- Marreta Biônica em combate, objetos frágeis e absorção de um dano;
- Corneta com resistência configurável por inimigo;
- Nanicolina com regra centralizada;
- Tripa Seca CA-CHAR-001 com 22 quadros aprovados (idle 6, walk 8, run 8), atlas WebP transparentes, escala oficial de Ramón Valdés, patrulha, pausa, percepção, perseguição, recuo, vida, stun, fase 2 e câmera de duelo. Ataque corpo a corpo desativado até implementação do revólver;
- 20 corações dourados no prólogo e regra persistente de 100 = 1 vida;
- quatro atos narrativos não bloqueantes;
- rank S/A/B/C, tempo, dano, mortes e recordes persistentes;
- teclado, touch e gamepad;
- Regression Guard;
- smoke test Godot headless;
- módulos reutilizáveis de progressão, combate, escala, itens e direção de chefes.

## Artes definitivas ainda pendentes

Chapolin:
- air_attack;
- run_start / run_stop;
- fall / land;
- crouch;
- push;
- ladder;
- rope;
- ledge / ledge_climb;
- horn;
- nano;
- hurt;
- death;
- victory.

Tripa Seca:
- draw / sacar revólver;
- alert / mirar;
- attack;
- hurt;
- stun;
- death.

Capangas:
- idle;
- walk;
- attack;
- hurt;
- death.

Itens:
- sandwich_common;
- sandwich_rare.

Enquanto uma animação específica não existe, o jogo utiliza somente poses oficiais já aprovadas como fallback visual, sem personagem genérico ou caixa de depuração.

## Validação

Smoke test:

```bash
bash tools/run-smoke.sh
```

Sincronização Android:

```bash
CHAPOLIN_REIMPORT=1 bash tools/android-sync.sh
```

O teste visual no Godot Android continua obrigatório para escala, ergonomia touch, timing de animação e enquadramento de câmera.

## Unificação CA16 e CA-CHAR-001

A branch de teste CA16 foi incorporada à main junto com CA-ENV-001/002/003 e as três animações do Tripa Seca. Preservados os cinco checkpoints românticos, figurantes e capangas. A main é a fonte única para sincronização Android. O projeto instalado em Documents/ChapolinAdventures-CA16 pode ser atualizado explicitamente com CHAPOLIN_GODOT_DIR. O sincronizador verifica os assets e módulos byte a byte. Validação em execução no Godot Android ainda pendente.

## CA-CP-SYSTEM-001 — checkpoint único
A partir desta revisão, a Cidade de Papelão possui somente uma mocinha e um ponto de retorno, x=2100 (43,75% do mapa). Os quatro checkpoints anteriores foram removidos; a cena narrativa em x=2880 permanece independente. A saída, o chefe, os puzzles, itens, controles, animações e artes permanecem. Ver docs/ca-cp-system-001.md. A definição narrativa final de cada fase ainda será aprovada separadamente.

## CA-FINAL-ENV-001 — primeira revisão de acabamento
Atlas originais de piso/plataforma com paletas por ato, adereços de bastidor, caixa e painel frágil integrados ao renderizador. Geometria, elenco, checkpoint único, HUD, câmera e save preservados. Validação visual Android pendente; não declarar arte final aprovada antes do teste.

## CA-ART-DIRECTION-001 — Modern Retro Cinematic
Diretriz artística oficial aprovada em 01/12/2026. Ver [ca-art-direction-001.md](ca-art-direction-001.md). Todos os novos assets e revisões devem respeitar esse padrão; a Cidade de Papelão será a primeira fase de referência. Os atlas iniciais de CA-FINAL-ENV-001 são base estrutural até aprovação visual e técnica.

## CA-FINAL-ENV-001A — revisão de cenário e obstáculos
Oito novos atlas/faixas, quatro atos com variantes determinísticas, horizonte e cidade contínua, iluminação localizada, detalhes de mecanismos, bordas e fragmentos. Regras e geometria originais preservadas. Validação visual, Godot e Android pendentes. Ver docs/ca-final-env-001a.md.

## Matriz visual aprovada
O mockup CA-VISUAL-MASTER-001 foi aprovado em 01/12/2026. Ver [ca-visual-master-001.md](ca-visual-master-001.md). O cenário vigente permanece baseline técnica; o novo padrão exige assets raster separados, validação em um trecho jogável e aprovação antes da expansão.

## CA-ART-TILE-001 — raster premium integrado
Recortes da prancha aprovada substituem o visual vetorial de pisos, plataformas, fachadas, adereços e mecanismos selecionados nos quatro atos. Atlas e panorama separados; arte anterior preservada. Validação Godot Android pendente. Ver docs/ca-art-tile-001.md.

## CA-HUD-VISUAL-001B — HUD raster premium
Recortes reais do mockup refinado, três corações e vidas reais à esquerda, barra CH ligada à recarga da Marreta, atalhos de ferramentas, centro livre, coletáveis/menu/pausa à direita. Controles inferiores e gameplay preservados. Teste no Android pendente. Ver docs/ca-hud-visual-001b.md.

## CA-ART-PARALLAX-001 — Premium Cinematic Depth
Seis planos de fundo independentes extraídos do panorama aprovado; nuvens em deriva, repetição espelhada e primeiro plano com equipamentos em 13 posições abaixo da área jogável. Câmera, física, sprites e HUD preservados. Validação em Godot Android pendente. Ver docs/ca-art-parallax-001.md.

## CA-ART-LIGHT-001 — iluminação cinematográfica
Atlas raster de refletor/feixe/halo/sombra/cintilação, 16 refletores e quatro atmosferas, luz de superfície recortada, sombras de atores e caixas, brilho funcional de itens e mecanismos. Composição CanvasItem sem render targets extras. Validação em Godot Android pendente. Ver docs/ca-art-light-001.md.

## CA-ART-VFX-001 — efeitos cinematográficos
48 recortes raster das duas pranchas, efeitos conectados a eventos reais, limite e expiração de instâncias, integração com feedback existente. Validação Godot Android pendente. Ver docs/ca-art-vfx-001.md.

## CA-ART-ENEMY-001 — capangas premium
Dois figurinos raster, 30 poses em atlas, animação por estados existentes dos três capangas do tutorial. Tripa Seca, mapa e regras preservados. Validação Android pendente. Ver docs/ca-art-enemy-001.md.

## CA-ART-HAZARD-001 — mecanismos cinematográficos
Atlas raster de 40 recortes das duas pranchas, integrado a plataformas, escadas, cordas, caixas, grades, alavancas, placas de pressão, vigas, painéis frágeis, barris e saída. Mapa e regras preservados. Novos tipos de armadilha ficam reservados; validação Android pendente. Ver docs/ca-art-hazard-001.md.
