# CA-ART-HAZARD-001 — Premium Cinematic Traps & Mechanisms

Integração da arte das duas pranchas geradas para Cidade de Papelão. Atlas WebP lossless 1024×794, 40 regiões recortadas, fundo escuro removido, com pequenas limpezas de marcas ilustrativas. SHA Git 284eb436078021907f4627f107e8e1b18d50fe3c.

## Aplicados aos mecanismos existentes
- Duas plataformas móveis: decks com sinalização e trilhos existentes, corrente decorativa; estado de energia indicado pelas luzes originais.
- Quatro escadas: textura da madeira com degraus no espaçamento físico anterior.
- Duas cordas: textura orientada na direção do balanço já calculado pelo motor, nó e ponto de apoio preservados.
- Placas de pressão e alavancas: sprites por estado real, indicadores de prontidão.
- Duas grades: desenho modular fechado e passagem livre quando aberta.
- Três caixas móveis, dois painéis frágeis com aparência de alvenaria cenográfica pintada e fragmentos na quebra, vigas baixas e painel da passagem Nano.
- Obstáculos rolantes: dois quadros de barril, mesma posição, raio e comportamento.
- Espinhos decorativos no fundo dos vãos já existentes; não introduzem colisores nem alteram a zona de queda.
- Porta final: arte fechada e aberta vinculada aos requisitos de saída existentes.

## Biblioteca reservada
Espinhos retráteis, mecanismos de teto, serra, pêndulo, elevador, esteira, ponte, plataforma inclinável, piso e plataforma colapsáveis, estante secreta e outras variantes estão no atlas, mas suas mecânicas não foram adicionadas ao mapa. Não confundir arte disponível com comportamento implementado.

## Validação
Mapa, colisões, IA, controles, HUD, saves, física e sprites dos personagens preservados. Acrescentados testes de dimensões, recortes, estados e estrutura do mapa. Godot CLI indisponível nesta sessão; testes do motor, aparência em movimento, leitura dos limites das plataformas e desempenho Android pendentes. A máscara da prancha conceitual pode exigir refinamento de transparência e escala. O barril usa alternância de duas poses, não rotação física nova.
