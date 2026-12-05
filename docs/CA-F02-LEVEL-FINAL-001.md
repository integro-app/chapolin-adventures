# CA-F02-LEVEL-FINAL-001 — Gameplay first (revisão 1)
Base ea098bff2af4bcd8ef559fee6f34e6ca9a2aa258. Baseline anterior passou Godot stability e F01 QA (47564795834 / 47564795842).
## Diretriz CA-LEVEL-PIPELINE-001
Percurso → gameplay → QA blockout → assets/tilesets → parallax → sprites → polimento. Arte existente permanece provisória. Não alterar F01, física global, HUD aprovado ou arte. Cada fase precisa funcionar antes da produção visual definitiva.
## F02 revisão 1
- Ato I: primeiro capanga deslocado para antes da escada, evitando patrulha exatamente no eixo de subida. A galeria superior permanece opcional.
- Ato II: medalha 11 no depósito atrás da grade, somente aparece e pode ser coletada após abrir o puzzle da placa. Elevador/escada continuam alternativa sem recompensa, não obrigar power-up. Obstáculo móvel afastado da saída do depósito. Ajustar pista do toldo: ele leva ao mezanino, escada leva ao filme. Coração antes do filme não se sobrepõe à lata.
- Ato III: armadilha afastada do terceiro refletor, mantendo a mesma plataforma e período.
- Ato IV: armadilha deslocada do eixo da escada para o lado direito do deck.
- Ato V: retirar armadilha do prêmio secreto e afastar rolo da área de checkpoint; realocar corações para sinalizar entrada/passagem baixa. Manter caminho superior sem Nanicolina.
- 7 pisos, 33 plataformas, 30 escadas, 10 máquinas, 12 inimigos, 143 corações, 11 medalhas, 3 segredos de painel, 4 checkpoints, 8 rolos, 10 armadilhas e 2 filmes preservados. Medalha da placa é bônus opcional separado dos três segredos de painel.
- Fonte de verdade: scripts/stage_f02.gd; snapshot novo design/ca_f02_level_final_001_map.json; JSON/SVG AAA 001 anteriores são históricos, não representam esta revisão. Nenhum asset novo.
## Aceite
Novo smoke test valida distância de armadilhas específicas, apoio físico, prêmio inacessível antes da placa e coleta única após abertura. Testes existentes cobrem mecanismos/saída. Partida contínua, balanceamento, acessibilidade e 60 FPS Android ainda pendentes. Revisão de gameplay candidata, não GOLD; após teste do percurso, congelar geometria e iniciar inventário de arte faltante.
