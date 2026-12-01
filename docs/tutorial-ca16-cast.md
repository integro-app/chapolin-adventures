# Elenco CA-16 — primeira integração na Cidade de Papelão

- Cinco checkpoints existentes: duas atrizes fictícias de figurinos alternados, com coração rosa antes da ativação e dourado depois. O progresso, posição de retorno e diálogo existentes permanecem.
- CA-HERO-LOVE-001: oito quadros da folha gerada, atlas WebP lossless 896×112, pés ancorados. O checkpoint salva imediatamente ao passar; só reage após 0,28 s parado até 22 px de uma garota já ativada, no mesmo piso. Duração de 0,8 s, sem bloquear controles, cancela ao andar, pular, atacar ou receber dano. Uma reação por visita; sair da área rearma. Corações já fazem parte dos sprites. O diálogo narrativo independente do quarto checkpoint permanece.
- Três figurantes de bastidor sem colisão, reutilizando a arte de trabalhador em variações de direção e tonalidade.
- Primeiro capanga de um golpe; outros dois mantêm duas unidades de vida. Tripa Seca, câmera de duelo, puzzles, posições e checkpoints permanecem intactos.
- Os cinco PNGs de 64 px de altura foram recortados da prancha conceitual aprovada; são uma primeira integração, não atlas finais. Movimento dos figurantes e capangas é provisório, por deslocamento de sprites estáticos. As animações de caminhada, aceno e reação facial completas deverão ser produzidas em atlas posteriormente.
- Validar em Godot Android: legibilidade dos rostos, proporções, save/respawn, checkpoint sem repetição, golpes, patrulhas, zoom e desempenho. Executar `bash tools/run-smoke.sh` após importação de recursos.

Validação: recorte e transparência conferidos; testes de passagem, espera, cancelamento e retorno adicionados. Execução no Android pendente.
