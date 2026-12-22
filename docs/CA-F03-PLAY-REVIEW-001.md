# CA-F03-PLAY-REVIEW-001 — O Ventríloquo

Revisão jogável da fase 3 no seletor de testes, sem substituir a arte aprovada, alterar a animação CA-16 ou escrever no progresso da campanha.

- **Palco:** os dois bancos viraram apoios opcionais. Uma sequência de saltos permite alcançar o corredor dos bastidores pelo baú ou continuar pelo piso.
- **Contrarregras:** três passarelas escalonadas quebram a repetição do piso superior; as quatro cordas originais mantêm um caminho alternativo. As passarelas novas não bloqueiam os poços de elevador.
- **Subsolo:** o baú baixo e uma plataforma curta formam uma sequência de saltos, com medalhas mostrando os dois pontos de apoio. Um segundo desvio sobre o piso valoriza a exploração dos bastidores.
- **Combate:** quatro capangas existentes, dois leves (1 de vida) e dois com 2 de vida; patrulhas separadas entre três alturas. Não há chefe nesta fase. É possível trocar de altura para contornar encontros, e a marreta e a corneta são opcionais.
- **Itens e segurança:** 22 medalhas com o centro a 62 unidades do apoio, checkpoint original em piso livre de patrulhas e objetivo de chegar à saída preservados.

Para os bancos e baús, os retângulos de contato são definidos junto à posição do sprite e validados contra os pixels opacos das texturas existentes. O destaque de 1 pixel mostra a superfície útil; a base decorativa não vira uma parede.

**Validação automatizada, Godot 4.8:** `tests/f03_layout_smoke.gd` testa carregamento, animações, contatos, pouso nos quatro adereços, combate, escadas, plataformas móveis, trampolins, checkpoint e troca de fases. `tests/f03_run_smoke.gd` joga da entrada até a saída com o controlador real, incluindo quatro solturas de corda, uma confirmação de golpe e checkpoint ativado, sem perder vida. Nenhuma homologação visual em Android físico foi realizada.
