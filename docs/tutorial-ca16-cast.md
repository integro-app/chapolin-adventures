# Elenco CA-16 — primeira integração na Cidade de Papelão

- Cinco checkpoints existentes: duas atrizes fictícias de figurinos alternados, com coração rosa antes da ativação e dourado depois. O progresso, posição de retorno e diálogo existentes permanecem.
- CA-HERO-LOVE-001: oito quadros da folha gerada, atlas WebP lossless 896×112, pés ancorados. O checkpoint salva imediatamente ao passar; só reage após 0,28 s parado até 22 px de uma garota já ativada, no mesmo piso. Duração de 0,8 s, sem bloquear controles, cancela ao andar, pular, atacar ou receber dano. Uma reação por visita; sair da área rearma. Corações já fazem parte dos sprites. O diálogo narrativo independente do quarto checkpoint permanece.
- Três figurantes de bastidor sem colisão, reutilizando a arte de trabalhador em variações de direção e tonalidade.
- Primeiro capanga de um golpe; outros dois mantêm duas unidades de vida. Tripa Seca, câmera de duelo, puzzles, posições e checkpoints permanecem intactos.
- Os cinco PNGs de 64 px de altura foram recortados da prancha conceitual aprovada; são uma primeira integração, não atlas finais. Movimento dos figurantes e capangas é provisório, por deslocamento de sprites estáticos. As animações de caminhada, aceno e reação facial completas deverão ser produzidas em atlas posteriormente.
- Validar em Godot Android: legibilidade dos rostos, proporções, save/respawn, checkpoint sem repetição, golpes, patrulhas, zoom e desempenho. Executar `bash tools/run-smoke.sh` após importação de recursos.

Validação: recorte e transparência conferidos; testes de passagem, espera, cancelamento e retorno adicionados. Execução no Android pendente.

## CA-CP-LOVE-002
- Seis quadros da garota, dois atlas WebP lossless 864×128 (vermelho e variante roxa por ajuste cromático do vestido). Os sprites estáticos existentes permanecem fora da cena.
- Após 0,28 s parado, inicia a aproximação de 0,30 s; o quarto quadro marca o beijo e inicia CA-HERO-LOVE-001 (8 quadros / 0,80 s). Duração total 1,10 s. Coração no contato, seguido dos corações do atlas do herói. Ambos voltados um para o outro. Deslocamento exclusivamente visual da garota, sem mudar checkpoint, física ou controles.
- Passagem direta não inicia a cena. Movimento, pulo, ataque ou dano cancelam a reação; uma por visita. Preservado diálogo narrativo independente. Validação de sincronização e dimensões acrescentada; execução no Android pendente.

### Correção de alinhamento CA-CP-LOVE-002
Retirado o deslocamento visual de 37 px que afastava a mocinha do jogador quando a distância já era menor (zona de reação de 22 px). Os pés permanecem ancorados no checkpoint no idle e nos seis quadros; apenas a inclinação desenhada no atlas produz o movimento. Texturas de checkpoint e beijo espelhadas em memória com recortes/destinos positivos para evitar deslocamentos dependentes da direção no Android. Preservados timing, salvamento, controles, arte e reação do herói. Testes de âncora, espelhamento e alinhamento dos pés adicionados; teste em execução no celular pendente.

## Revisão CA-CP-SYSTEM-001 (substitui a distribuição anterior)
O tutorial passa de cinco checkpoints para um, em x=2100, y=300. A mocinha vermelha permanece, com beijo e reação do herói já aprovados. A variante roxa permanece no catálogo para uso futuro. O antigo diálogo de x=2880 passa a ser um evento narrativo independente. Saves anteriores com índice 2, 3 ou 4 retornam ao checkpoint único; índices -1, 0 ou 1 retornam ao início, mantendo demais campos de progresso. O novo layout é identificado por checkpoint_layout_version=2.
