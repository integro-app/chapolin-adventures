# CA-F02-DESIGN-001 — O show deve continuar
**Estado: projeto de level design para aprovação; não jogável.** Mundo 01, fase 02. Meta 7–10 minutos, dificuldade 2/10, sem chefe e sem inimigos narrativos obrigatórios. Baseline imutável da fase 01: CA-F01-GOLD-001 (1b4e1849b9b8fb3423fe06722e3d24aa1f3a7259).

## 1. Fonte e fidelidade
Lista de episódios de 1978 enviada pelo responsável (Markdown colado(2).md): episódios 22–27, La Función Debe Continuar, 02/08–06/09/1978. O empregado de cinema, interpretado por Ramón Valdés, deseja revisitar os estúdios fechados antes da demolição e contar suas lembranças ao Chapolin. No fim agradece a visita. Esse arco é o núcleo da fase, sem transformar o empregado em vilão nem atribuir a demolição a Alma Negra.
Parte 1: cinema mudo, paródias de Chaplin, Frankenstein, Professor Aloprado e cofre. Parte 2: Pantera Cor de Rosa, pianista, Carol Burnett e bolo. Parte 3: Deus lhe pague, Don Quixote e Sancho Pança, Guilherme Tell. Parte 4: Tim McCoy/Tom Mix, Madame Butterfly, Napoleão e Josefina. Parte 5: rancho, Salomão/Rainha de Sabá e Dançando na Chuva. Parte 6: Dama das Camélias, Quo Vadis e despedida. Referências seletivas, sem simular cada esquete nem copiar músicas, cartazes, logotipos ou filmes de terceiros. Figurinos e distribuição de papéis nas esquetes dependem de revisão audiovisual.
Todas as atividades jogáveis, latas de filme, puzzles e diálogo abaixo são expansão original do jogo, não reprodução literal de acontecimentos da série.

## 2. Roteiro
Entrada: empregado pede que Chapolin o ajude a visitar o estúdio mais uma vez. Chapolin aceita, mas se confunde com os objetos de cena. A lembrança dos filmes é evocada por letreiros e pequenos desafios; o empregado aparece nos pontos narrativos, sem IA de escolta ou risco de ser ferido. Desfecho: reativam a projeção e fazem uma última sessão. Agradecimento e despedida emocionada, seguidos de uma nota de humor. Transição original: um convite para visitar o teatro da fase 03 (O ventríloquo), sem novo arco de vilão.
Sugestão de falas originais: empregado: "Antes de fecharem estas portas, queria ver os velhos palcos outra vez." Chapolin: "Não se preocupe! A sessão ainda não terminou." Encerramento: "Obrigado por me trazer de volta." Chapolin: "O show deve continuar!"

## 3. Mapa preliminar (unidades de design; não coordenadas finais de colisão)
| Trecho | Intervalo X | Percurso | Desafio / recompensa |
|---|---:|---|---|
| Entrada e recepção | 0–750 | Corredor amplo, portão e galeria de cartazes fictícios | Ambientação e primeira conversa |
| Cinema mudo | 750–1650 | Carrinhos, caixas, tecido elástico e passarela apoiada | Lata 1; segredo atrás de painel frágil |
| Sala de som | 1650–2600 | Piano cenográfico, escada, passarela, plataforma móvel | Puzzle de sequência com indicação visual; projetor; checkpoint em piso seguro |
| Galpão de cenários | 2600–3800 | Estruturas de época sobre rodas, corda, alavanca, passarela suspensa | Abrir acesso; risco de obstáculos previsíveis |
| Último palco / projeção | 3800–5400 | Chuva falsa, gangorra opcional, balcões e corredor final | Lata 2, segredo, despedida e conclusão |
Altura-base do piso 300; corpo Chapolin 101 unidades; viewport 640×360. Plataformas sempre justificadas por arquitetura ou maquinaria. Evitar saídas irreversíveis antes de objetivos; sinalizar retorno. Impulsos opcionais, rotas de bônus não necessárias. Validar trajetórias e colisões em blockout, sem prometer alcance antes disso. Não usar cronômetro de demolição obrigatório.

## 4. Elenco e escala
Chapolin: sprite CA-16 oficial, 1,55 m. Empregado: Ramón Valdés, 1,77 m; criar versão idosa conforme referência audiovisual, roupa neutra apenas para blockout. Florinda Meza integra o elenco original; proposta de figurante de checkpoint com papel/figurino a validar. Carlos Villagrán, Rubén Aguirre e Édgar Vivar constam na primeira parte; María Antonieta e Angelines constam em partes posteriores. Não inventar seus papéis históricos. Usar apenas figurantes de estúdio quando necessários. Máximo de dois adversários leves cenográficos em encontros opcionais; não são personagens hostis do episódio. Preferir obstáculos a combate.

Elenco convidado definido pelo responsável: Gordo (Édgar Vivar), Magro (Chespirito), Pantera (Ramón Valdés), Professor Aloprado (Carlos Villagrán) e Frankenstein (Rubén Aguirre). Ver [CA-F02-CAST-001](CA-F02-CAST-001.md) para animações, posições e regras de comportamento. Associações criativas aprovadas pelo responsável; conferência audiovisual pendente.

## 5. Regras de progressão
Metas propostas: 42 corações dourados, 6 medalhas, 2 segredos, 1 checkpoint, 2 latas de filme obrigatórias (objetos de missão separados das medalhas), 0 chefes. Saída requer ambas as latas, projetor ligado, alavanca de acesso; inimigos e segredos opcionais. Puzzles legíveis sem som e reiniciáveis sem perder progresso. Nada deve prender o jogador após checkpoint. Manter vidas, banco de corações e inventário de ferramentas na transição; flags e recompensas locais isoladas por id da fase; não reiniciar o save da fase 01. Compatibilidade de saves antigos: migrar somente ao implementar e testar, nunca sobrescrever a baseline.
Reutilizar sistemas de movimento, combate, corda, impulso, checkpoint, HUD, efeitos, direção de áudio e diálogo. Antes de integrar, separar catálogo e seleção de fases do script de tutorial; manter dados de fase 01 imutáveis. Não exigir novo controle touch.

## 6. Produção
- CA-F02-ENV-001: atlas modular do estúdio fechado, corredor, galpão, palco, camarins, sala de projeção; pisos, colunas, tetos, cortinas, portas, escadas e trilhos.
- CA-F02-PROPS-001: câmeras, carretéis, latas, projetor, piano, cofre fictício, carrinhos, caixas, tecidos, chuva falsa e cenários em rodas. Separar atlas em PNG RGBA nativos e manifestar limites; sem reduzir resolução.
- CA-F02-CAST-001: empregado de cinema (Ramón), idle, walk, conversa, despedida; checkpoints/figurantes com figurino validado. Alturas físicas conforme padrão oficial.
- CA-F02-BLOCKOUT-001: implementar dados da fase em módulo próprio, rota, puzzles, checkpoint, testes de alcance, transferência de save, transição F01→F02, sem mudar a primeira fase.
- CA-F02-STORY-001: introdução, memórias, encerramento; áudio provisório original, ruídos de câmera/projetor e piano originais; sem a canção Cácaro nem faixas da dublagem sem licença.
- CA-F02-QA-001: validação de percurso principal, rotas opcionais, puzzles após respawn, controles, memória e FPS em Android, saves, regressão da F01.

## 7. Critérios de aceite
Percurso completo sem chefe, sem softlock e sem perda de inventário. Cada plataforma apoiada ou suspensa por suporte visível; hazards distinguíveis e sinalizados. Despedida preserva o sentido da história de 1978. Mesma resolução, escala, traços, controles e legibilidade da F01 GOLD. Nenhuma modificação de gameplay na F01 nesta entrega. Valores numéricos, falas e layout ainda sujeitos à aprovação; vídeo original e trajes não foram verificados.
