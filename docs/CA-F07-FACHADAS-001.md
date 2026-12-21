# CA-F07-FACHADAS-001 — Paredes e aberturas

Correção motivada pelo print do Android: janelas avulsas estavam no primeiro plano, desenhadas até em cima do vidro de fundo ou acima da parede. A entrada também sobrepunha a pintura inteira, em vez de recortar a passagem.

- Remove todos os sprites soltos de porta e janela da decoração da Fase 7.
- A frente da casa fica fixa no mapa. Céu e bairro continuam com parallax. As janelas que restam são pintadas na parede, mostram a noite e integram a iluminação; não são plataformas, portas ou atalho.
- O mesmo retângulo de passagem recorta a fachada e posiciona os batentes. Entrada, portão do corredor e sala do resgate têm paredes laterais, verga e soleira no piso. Na sala, um único vão substitui a porta e o arco sobrepostos. A colisão do portão usa esse mesmo vão.
- Os lampiões externos e de telhado recebem suportes até a superfície.

A correção não troca a trilha nem o arquivo opcional licenciado de Baddy. O teste de composição verifica os recortes no mapa e percorre os pontos na cena Godot; não equivale a inspeção visual em Android físico.
