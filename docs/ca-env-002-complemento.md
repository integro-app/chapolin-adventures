# CA-ENV-002 — complemento experimental

Sete recortes transparentes da prancha original, num atlas PNG 224×102, paleta de 15 cores mais transparência. A ponte tem o tabuleiro retificado para colisão unidirecional horizontal. Regiões do atlas (x, y, largura, altura): ponte 0,0,128,38; andaime 128,0,46,54; íntegra 176,0,48,30; trincada 176,30,48,30; quebrada 0,40,48,42; pórtico 48,40,64,62; cabine 112,56,44,28.

## Cena isolada
Abra scenes/env_002_lab.tscn e rode a cena atual (F6 no desktop). É uma extensão do controlador existente, sem alterar main.tscn, main.gd nem a geometria oficial. A cena de laboratório não lê nem grava o save da campanha. Os objetos estão no início do prólogo: andaime em x205, plataforma quebrável em x365, ponte em x520 e guincho em x678. O andaime e a ponte têm apoio unidirecional. A plataforma trinca ao receber o peso do jogador e desaba após 0,65s, sem colisão durante a queda dos pedaços; reiniciar a fase restaura a estrutura. O guincho sobe e desce automaticamente, com pausa nas extremidades e transporte do jogador. Alturas e tempos são parâmetros experimentais.

## Validação pendente
Godot não disponível no ambiente de autoria. Executar importação, teste de lógica abaixo, smoke test da fase oficial e teste visual/jogável de F6 em Android/desktop antes de promover os objetos à campanha. As novas estruturas não foram inseridas no percurso oficial. Testar alinhamento de sprites e apoio, pulo, saída da cabine, quebra e reinício, e isolamento do save. Nenhum novo som foi criado.

```bash
godot --headless --path . --editor --import
godot --headless --path . --script tests/env_002_structures_test.gd
bash tools/run-smoke.sh
```
