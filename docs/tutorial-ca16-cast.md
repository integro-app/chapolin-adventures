# Elenco CA-16 — primeira integração na Cidade de Papelão

- Cinco checkpoints existentes: duas atrizes fictícias de figurinos alternados, com coração rosa antes da ativação e dourado depois. O progresso, posição de retorno e diálogo existentes permanecem.
- Reação breve de 1,05 s: corações pixelados e pequeno balanço visual do sprite oficial quando em espera; sem bloquear os controles nem conceder vidas ou cura não previstas.
- Três figurantes de bastidor sem colisão, reutilizando a arte de trabalhador em variações de direção e tonalidade.
- Primeiro capanga de um golpe; outros dois mantêm duas unidades de vida. Tripa Seca, câmera de duelo, puzzles, posições e checkpoints permanecem intactos.
- Os cinco PNGs de 64 px de altura foram recortados da prancha conceitual aprovada; são uma primeira integração, não atlas finais. Movimento dos figurantes e capangas é provisório, por deslocamento de sprites estáticos. As animações de caminhada, aceno e reação facial completas deverão ser produzidas em atlas posteriormente.
- Validar em Godot Android: legibilidade dos rostos, proporções, save/respawn, checkpoint sem repetição, golpes, patrulhas, zoom e desempenho. Executar `bash tools/run-smoke.sh` após importação de recursos.
