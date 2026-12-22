# CA-F07-F08-HISTORIA-001 · Da casa à cantina

**Base narrativa:** resumos da temporada de 1976 fornecidos pelo diretor
(ep. 42, *Operação Tripa Seca*; ep. 18, *Um bairro muito tranquilo*) e adaptação
da campanha CA-WORLD-001. Os enigmas e a ligação entre os episódios são
adaptações do jogo, não alegações sobre a ordem dos acontecimentos na TV.

- **07 — Operação Tripa Seca:** o casal espera na rua após a invasão. Chapolin
  entra à procura de Bebê, pega a chave no porão, encontra a cesta vazia no
  quarto, passa pelo único ponto seguro e segue Tripa Seca pelos telhados.
  Os cinco vãos têm contorno ou recuperação por varandas e escadas. A
  perseguição espera o jogador se aproximar. Tripa escapa em direção à cantina;
  o desfecho revela Bebê, o cachorrinho, no último beiral.
- A largura de F07 passa de 4.720 para 6.460 unidades (36,9% a mais) com quatro
  saltos extras e apoios ancorados nas casas vizinhas. Não se repetem objetivos.
  O resultado oferece **Seguir para a cantina**, que abre F08 no modo de teste
  sem mexer no save da campanha. Repetir a fase e voltar ao seletor continuam disponíveis.
- **08 — Um bairro muito tranquilo:** o rastro termina na cantina. Tripa Seca
  tenta intimidar o bairro; o cantineiro enfrenta o valentão; Chapolin intervém.
  Galeria, telhados e praça passam a fazer parte da aproximação. A fonte não
  encerra a fase: é preciso vencer Tripa Seca e só então usar a saída.
- Baddy não foi embutida; um arquivo licenciado instalado à parte permanece
  intocado. Assets anteriores, escalas, física e campanha principal preservados.

## Arte

Para o desfecho, `assets/art/f07/bebe.png` é um original desta adaptação:
dois quadros laterais RGBA8 de 52×36, pivô no centro da sola (26,35),
Nearest e fundo transparente; 3 fps no plano jogável (1.0), decorativo sem
colisão, aparece apenas após a fuga. Paleta âmbar local com sombra violeta.
Direção CA-ART-STANDARD-001; revisão em build de teste, não aprovação final.
Pais e Tripa reutilizam arte já existente; o pai usa o ator de apoio na
calibração do elenco, não uma nova animação de retrato.

## Validação

Testes de percurso e varandas em `tests/f07_run_smoke.gd` e
`tests/f07_night_paths_smoke.gd`. F08 tem percurso com combate e bloqueio
de saída em `tests/f08_run_smoke.gd`; use a cena real e o seletor. Validar
controles e acabamento também em Android físico antes de homologar.

Referência no Godot 4.8: fase 7 em 3.394 ticks, cinco vãos por saltos de
jogador, cinco vidas, três corações, zero dano e transição pelo botão para F08.
Fase 8 em 3.916 ticks, duas etapas do confronto com ataques normais, seis
vidas, três corações, zero dano e 50 CH. Cenários separados cobrem Marreta
opcional, cobertura, portão, respawn, captura e save protegido. Capturas GL
640×360 conferiram casal, novos telhados, Bebê, cantineiro e arena.

Atualização de teste: branch `feat/f07-f08-historia`, com
`tools/atualizar-f07-f08.sh` do commit exato da entrega. O instalador mantém
backup, não grava saves e preserva áudio local de Baddy.
