# CA-CHAR-001 — Tripa Seca
Ator-base: Ramón Valdés, 1,77 m. Escala do Chapolin: 1,55 m.
Arte: recorte das folhas aprovadas, sem redesenho.
Atlas RGBA WebP lossless: idle 6 (960×160), walk 8 e run 8 (1280×160).
Célula: 160×160; eixo X 80, solo Y 151; referência corporal aproximada 116 px sem chapéu.
FPS: 4, 7, 11,8 respectivamente. Espelhamento para esquerda.
IA: pausa de 0,8 s, patrulha, percepção por distância e nível vertical, aproximação, parada à distância preferida, recuo e retorno à patrulha. Mantido na patrulha final existente do tutorial. Sem ataque de contato nem ataque corpo a corpo do Tripa; revólver pendente. Outros inimigos e puzzles preservados.
Teste: smoke test valida atlas, quadros e transições de IA; confirmar visualmente no Godot Android.

Correção de visibilidade Android: os atlas são decodificados no carregamento, recortados em texturas individuais e espelhados em memória. O desenho do Tripa usa retângulos positivos nas duas direções; se um estado falhar, busca outro quadro oficial. Logs TRIPA_SECA_ATLAS_OK informam as três folhas carregadas. Teste de recorte e espelhamento adicionado.
