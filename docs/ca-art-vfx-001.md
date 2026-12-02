# CA-ART-VFX-001 — Premium Cinematic Effects
Integração inicial das duas pranchas de VFX aprovadas. Atlas WebP lossless de 768×576, 48 células de 96×96, recortes e transparência preparados a partir da arte original. SHA Git e362a4faf627e883fdeec81ff033ea56753ba5a9. 23 sequências/perfis reutilizáveis. O sistema de feedback existente conserva sons, legendas, hitstop e shake.

## Eventos
- Soco, chute e ataque aéreo: efeitos nos acertos confirmados pelo hitbox existente, não introduzem dano.
- Marreta: invocação no assovio, impacto no quadro existente; quebra de papelão com fragmentos.
- Corrida, salto e aterrissagem: poeira com cadência e tempo finitos.
- Tripa Seca: flash no disparo real, ricochete no contato com sólido, sem alterar projéteis.
- Corneta: ondas do motor preservadas, complemento raster direcional, estrelas no estado atordoado.
- Nanicolina: encolhimento e crescimento no início das transições existentes.
- Coletáveis, cura efetiva, alavancas, checkpoint, beijo e derrota: brilho/cintilação/fumaça associados aos eventos existentes.
- Limite de 18 efeitos raster simultâneos, partículas anteriores limitadas, remoção por tempo e reset, culling horizontal. Espelho de atlas criado apenas quando necessário. Desenho em coordenadas de mundo antes da HUD. Sem alteração de física, cooldown, inventário, colisão, regras de poderes ou IA.

## Limites
A prancha é conceitual, não um spritesheet de animação perfeitamente registrado. Os recortes podem requerer pequenos ajustes de transparência, escala e pivô; frames ilustrados não equivalem a novas mecânicas. Há células reservadas para futuras armadilhas, madeira, impactos pesados e transições; não foram forçadas mecânicas que não existem no tutorial. Testes estáticos de estrutura, limites e expiração adicionados, não executados no Godot. Validar Android e aparência em movimento, inclusive Nanicolina, espelhamento, pausas, desempenho e contraste. Não há aprovação definitiva de todos os efeitos até teste em jogo.
