# CA-F07-MÚSICA-NOTURNA-001 — Operação Tripa Seca

Trilha substituta composta para a versão noturna da Fase 7. Quatro gravações inéditas, com novas melodias, harmonia, ritmo e timbres, sem reaproveitar notas programadas ou amostras da trilha anterior. Não são remixes da série nem reproduções de fonogramas da dublagem. Os WAVs prévios são preservados para comparação e reversão.

| Arquivo | Entrada | Arranjo | Duração |
| --- | --- | --- | ---: |
| `suspense_noite.wav` | Exploração | Cordas graves e celesta em três tempos, com pausas largas | 8,675 s |
| `resgate_noite.wav` | Resgate | Clarinete baixo e acordes suaves: alívio sem fanfarra | 9,114 s |
| `perseguicao_noite.wav` | Perseguição nos telhados | Contrabaixo curto, clarinete, metal abafado e blocos de madeira | 7,619 s |
| `fuga_noite.wav` | Instante em que Tripa Seca escapa | Três notas descendentes e uma batida seca; ouvir uma vez | 0,680 s |

PCM mono 16-bit a 16 kHz. As três músicas em loop têm caudas renderizadas circularmente. O efeito de fuga começa e termina em zero, é separado e não deve repetir. Não há amostras externas. Reprodução do pacote: `python3 tools/compor-trilha-f07-noite.py` (Python e NumPy).

Teste do sinal: decode FFmpeg dos quatro arquivos e repetição consecutiva, pico máximo −4,49 dBFS, diferenças entre última e primeira amostra inferiores ou iguais a 0,0080 da escala do PCM. Esta verificação não substitui escuta no jogo ou validação em Android físico.
