# CA-HERO-MOTION-REPORT-001 — Inventário e roteiro completo
Base 85c0db1c2c4ba9c688bef89286201850d3f73fb6, AnimationCatalog.CHAPOLIN e _draw_chapolin/_physics_process. Catálogo de estados não prova presença de cada arquivo no Android. 002B candidato: 48 poses recortadas, 44 ativas/4 reserva. Demais estados permanecem no código legado. 
| Família | Estados atuais (quadros catalogados) | Próxima produção |
|---|---|---|
| Solo | idle 8, walk 8, run 8, run_start 4, run_stop 6 | 002B: 12/12/12/6/6; candidato instalado com ZIP; homologar antes de substituir |
| Aéreo | jump 8, fall 4, land_approach 2, land 6 (mesma folha de 8) | 002C: antecipação 4, impulso 6, subida 8, ápice 4, queda 8, aproximação 4, impacto 6, recuperação 6 = 46. Antecipação visual sem atrasar comando. |
| Travessia | crouch 8, crawl 8, push 8, ladder 4, ladder_enter 7, ladder_exit 7, rope 8, ledge 4, ledge_climb 8 | 002D: agachar 8, engatinhar 12, empurrar 10, escada ciclo 8, entrada 8, saída 8, corda 10, borda espera 6, subida 10 = 80. Mãos/pés presos ao suporte, não inverter escada de costas sem necessidade. |
| Combate | attack_1 6, attack_2 6, attack_3 8, air_attack 6; hammer é alias de hammer_attack | 002E: soco 8, chute 8, final combo 10, ataque aéreo 8 = 34; marreta especial em 002G. Sincronizar dano real e recuperação. |
| Dano | hurt 4, knockback 6, death 8, get_up 7 | 002F: dano 6, arremesso 8, derrota 10, levantar 8 = 32. Impacto com chão e invulnerabilidade existentes. |
| Poderes/consumo | hammer_call 12, hammer_attack 8, hammer_release 12, horn 8, nano 8, nano_shrink 8, nano_grow 8, eat_sandwich 8 | 002G: 12/10/12/8/8/8/8/8 = 74. Corneta apertada (não soprar); marreta cai do céu, efeitos separados; nano com zoom; mordida no evento atual. |
| Personalidade | love 8, victory 8 | 002H: paixão 12, vitória 12, susto 6, medo 8, confusão 8, bravura cômica 8 = 54. Gestos novos não vinculados a comandos até aprovar. |
Totais propostos após B: 46+80+34+32+74+54=320 poses, estimativas de produção, não obrigação de duplicar frames. 
## Ficha para cada nova folha
Uma ação por folha, grade uniforme com 192x192 células finais RGBA8, corpo e rosto CA-16, escala nominal ~101 unidades incluindo espaço de pose já calibrado, origem adequada ao apoio, fundo transparente real, sem sombra/poeira/textos, vista lateral direita; espelhamento em código. Não deformar anatomia. Sequência de poses e duração/eventos por frame, contato e recuperação coerentes. Testar 0.25x/0.5x/1x, dois sentidos, jogo real, comparar com referência oficial, medir performance. Preservar tutorial GOLD até homologação. Vitória ainda requer aprovação visual; não confundir catálogo com presença real. 
## Prioridade
Homologar B; depois C, D, E, F, G, H. Não avançar para inimigos antes de estabilizar protagonista. Todas as novas folhas são candidatas até validação em Android.