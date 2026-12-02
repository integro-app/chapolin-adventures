# CA-F02-CAST-001 — Cinematic Guest NPC Pack
Status: especificação de produção, elenco definido pelo responsável em 02/12/2026. Sem sprites renderizados e sem implantação no Godot nesta entrega. Referência: CA-F02-DESIGN-001, O show deve continuar (1978, partes 1–6). As associações ator/personagem abaixo são as escolhas do responsável, não confirmação independente dos créditos. Trajes descritos são propostas até revisão das cenas originais. O empregado de cinema (Ramón Valdés) continua sendo o NPC narrativo principal e a figurante de checkpoint permanece no design.
## Elenco e colocação
| NPC | Ator-base | Altura oficial | Proporção vs Chapolin | Ato | X preliminar |
|---|---|---:|---:|---:|---:|
| Gordo | Édgar Vivar | 1,70 m | 1.097× | 2 | 1120 |
| Magro | Roberto Gómez Bolaños (Chespirito) | 1,55 m | 1.000× | 2 | 1230 |
| Pantera | Ramón Valdés | 1,77 m | 1.142× | 3 | 1850 |
| Professor Aloprado | Carlos Villagrán | 1,80 m | 1.161× | 4 | 2790 |
| Frankenstein | Rubén Aguirre | 1,95 m | 1.258× | 4 | 3370 |
X em unidades de design, não coordenada final de colisão. Todos são atores caracterizados, não versões importadas de desenhos ou filmes. O Magro usa o mesmo rosto-base e altura de Chespirito sem roupa CH; Chapolin jogável continua intacto. Ramón pode interpretar empregado e Pantera em cenas distintas.
## Folhas planejadas
### 1. Gordo — Édgar Vivar
- Figurino preliminar: terno escuro, gravata, chapéu-coco; volume corporal do ator; detalhes sujeitos à conferência.
- Gag original do jogo: Tenta mover um cofre de papelão e olha indignado para o Magro.
- Sprites: idle: 8 quadros, 6 FPS, loop; walk: 8 quadros, 9 FPS, loop; cofre_esforco: 8 quadros, 8 FPS, uma execução; reacao_magro: 8 quadros, 8 FPS, uma execução.
- Destino proposto: assets/characters/film_guests/gordo/ (PNG RGBA nativos; manifesto com dimensões reais, âncora, regiões e hashes).

### 2. Magro — Roberto Gómez Bolaños (Chespirito)
- Figurino preliminar: terno estreito, chapéu-coco, gravata; rosto do ator-base, sem uniforme CH.
- Gag original do jogo: Ajuda do lado errado; os dois olham para Chapolin. O cofre se desloca apenas na camada decorativa.
- Sprites: idle: 8 quadros, 6 FPS, loop; walk: 8 quadros, 9 FPS, loop; cofre_ajuda: 8 quadros, 8 FPS, uma execução; cofre_reacao: 8 quadros, 8 FPS, uma execução.
- Destino proposto: assets/characters/film_guests/magro/ (PNG RGBA nativos; manifesto com dimensões reais, âncora, regiões e hashes).

### 3. Pantera — Ramón Valdés
- Figurino preliminar: fantasia felina rosa de ator de estúdio, rosto humano visível; desenho final condicionado à referência audiovisual.
- Gag original do jogo: Atravessa o fundo silenciosamente, olha para Chapolin e desaparece atrás de uma cortina; reaparição decorativa opcional em x=2380.
- Sprites: idle: 8 quadros, 6 FPS, loop; walk_furtivo: 8 quadros, 8 FPS, loop; olhar_lados: 8 quadros, 6 FPS, uma execução; esconder_cortina: 8 quadros, 8 FPS, uma execução.
- Destino proposto: assets/characters/film_guests/pantera/ (PNG RGBA nativos; manifesto com dimensões reais, âncora, regiões e hashes).

### 4. Professor Aloprado — Carlos Villagrán
- Figurino preliminar: figurino de cientista cômico, jaleco, óculos e adereços conforme revisão audiovisual.
- Gag original do jogo: Mistura líquidos cenográficos e se assusta com fumaça inofensiva; nenhuma colisão ou dano.
- Sprites: idle: 8 quadros, 6 FPS, loop; walk: 8 quadros, 9 FPS, loop; experimento: 8 quadros, 8 FPS, uma execução; susto: 8 quadros, 8 FPS, uma execução.
- Destino proposto: assets/characters/film_guests/professor_aloprado/ (PNG RGBA nativos; manifesto com dimensões reais, âncora, regiões e hashes).

### 5. Frankenstein — Rubén Aguirre
- Figurino preliminar: maquiagem e traje de monstro de cinema em ator humano; altura do Rubén, sem alongar artificialmente.
- Gag original do jogo: Desperta como monstro cenográfico, assusta Chapolin em uma gag visual e acena; nunca ataca.
- Sprites: idle: 8 quadros, 5 FPS, loop; walk_rigido: 8 quadros, 6 FPS, loop; despertar: 8 quadros, 7 FPS, uma execução; susto_e_aceno: 8 quadros, 7 FPS, uma execução.
- Destino proposto: assets/characters/film_guests/frankenstein/ (PNG RGBA nativos; manifesto com dimensões reais, âncora, regiões e hashes).
## Padrão técnico
CA-16, Modern Retro Cinematic, mesma paleta e nível de detalhe do baseline GOLD. Medir da sola ao topo da cabeça, sem acessórios. Respeitar scripts/character_scale.gd, incluindo sua calibração visual: altura de célula não equivale a altura física do corpo. Primeiro produzir lineup comparativo em piso comum com Chapolin oficial, aprovar rostos/figurinos e só então gerar folhas individuais; células uniformes por personagem, pés ancorados, margem transparente, sem textos ou efeitos misturados. Não reduzir resolução; recortar, validar alpha e criar manifesto. 20 animações de 8 quadros (160 frames planejados). Não usar esses números como frames efetivamente produzidos.
## Comportamento
Gags opcionais em plano intermediário; sem hitbox sólida, ataque, dano, bloqueio de passagem ou alteração de save. Dupla Gordo/Magro compartilha relógio para sincronia. Pantera reaparece opcionalmente. No máximo uma gag ativa; gatilho por proximidade (~100 unidades), culling, cooldown visual e rearme após afastamento. Pausa interrompe a apresentação. Professor e monstro não são vilões ou chefes. Sons originais, sem faixas protegidas. Todos os gestos e eventos descritos são propostas de adaptação. Antes do lançamento público, verificar direitos de uso das caracterizações, marcas e likeness com os titulares.
## Ordem
1. Lineup CA-F02-CAST-001A (arte comparativa, seis figuras incluindo Chapolin de referência).
2. Dupla sincronizada CA-F02-CAST-002.
3. Pantera CA-F02-CAST-003.
4. Professor CA-F02-CAST-004.
5. Frankenstein CA-F02-CAST-005.
6. Recorte e integração no blockout da fase 02, sem alterar fase 01.
