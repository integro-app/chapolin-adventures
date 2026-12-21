# CA-F07-AUDIO-001 — Trilha original por cena

A seleção acompanha os marcos reais do percurso, em vez de faixas genéricas por coordenada.

| Momento | Música no jogo |
| --- | --- |
| Entrada e casa | Tema já existente no projeto |
| Porão | `suspense.wav`: notas pinçadas e relógio discreto |
| Após o resgate | `resgate.wav`: clarinete sintético e contraponto suave |
| Tripa Seca corre | `perseguicao.wav`: baixo saltitante, metais curtos e percussão em contratempo |
| Bandido escapou | Corte com transição curta; depois, a vinheta de resultado |

As três peças têm composição e gravação próprias, sem samples, trechos de episódios ou melodias da série. Fonte reproduzível em `tools/compor-trilha-f07.py`. Ficha de renderização em `CA-F07-MUSICA-ORIGINAL-001.md`.

Os WAVs estão em `assets/audio/ca_f07_audio_001/`. A F07 usa o controle independente de música, ambiente e efeitos. A música atenua em pausa; os testes verificam associações, loop, carregamento e retorno às faixas do projeto quando algum arquivo opcional não estiver disponível. O atualizador inclui os três arquivos.

Faixas reais usadas pela dublagem BR seguem como curadoria separada: identificar a composição, o arranjo e a gravação antes de trazer qualquer versão para o jogo. Não há faixa da série neste lote.
