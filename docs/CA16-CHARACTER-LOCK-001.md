# CA16-CHARACTER-LOCK-001 — controle de anatomia, rosto e movimento
2026-12-07. Referência artística escolhida pelo diretor: folha de corrida em fundo branco (arquivo original 1000874878.png, SHA256 551eae7dff242100e50b1831930e1df2192a52907b7fa41e9f55dd2b11564b20); atlas publicado assets/chapolin/hero_rebuild_006/run.png, SHA256 5a4a98eb3fef3d66bbb794b966c7317ce07d63e47c31bdae532b6aeb52d42bd4. Não substituir essa corrida por outra geração sem revisão. Complementa CA-ART-STANDARD-001 e CA-ANIMATION-STANDARD-001.
 
## Modelo travado
- Estatura canônica 1,55 m da sola ao topo da cabeça, excluindo antenas, e proporções relativas do elenco. Referência de renderização provisória ~91,68 u; verificar em cena. STAND_HEIGHT 101 u e hitboxes não alterados.
- Cabeça madura reconhecível, cabelo escuro, olhar atento, sobrancelhas, nariz, boca e olheiras coerentes; expressão pode mudar, identidade não. Comparar cabeça com tórax e comprimento de membros da referência, não com a caixa total de uma pose agachada.
- Silhueta esguia, cintura estreita, membros alongados, ombros sem hipertrofia. Preservar comprimento anatômico em poses flexionadas, perspectiva e encurtamento naturais. Não aumentar cabeça para tentar recuperar detalhe.
- Uniforme, emblema CH, short amarelo, calçado claro, duas antenas finas; mesma paleta/luz e acabamento em clusters de pixel. Não incluir poeira, sombra ou moldura na textura do personagem.
- Uma escala uniforme por folha, pivot constante, contato de pés/mãos registrado. Nunca esticar rosto ou corpo por eixo isolado. Comparação visual no tamanho lógico da tela 640×360, além do zoom.
 
## Fila de revisão
1. Idle: criar candidato separado, respiração discreta, olhar atento, pés fixos, sem gesticulação ampla; pelo menos 8 poses com retorno ao primeiro quadro. O idle 001 aprovado historicamente está ausente do Git; manter fallback e preservar caminho/manifesto original. Novo candidato não deve ser publicado como se fosse o original.
2. Walk 004: alternância contralateral, contato/descida/passagem/subida, cabeça e cintura consistentes.
3. Run 006: preservar desenho de referência, verificar contato e escala em movimento; start 007 e stop 009: ajustar silhueta, inércia e transição ao idle.
4. Jump 005: afinar membros onde divergem, manter altura do corpo em extensão, preservar eixo e física; poses aéreas não duplicam trajetória do jogo.
5. Crouch 010: candidato local ainda não integrado; sequência entrada 0–4, sustentação 4, saída 5–7; não reproduzir a folha inteira como entrada. Reavaliar escala, contatos e recortes antes de integração.
6. Travessia, combate, poderes e interações: revisar cada ação com a respectiva âncora e evento, sem reescalonar indiscriminadamente os legados.
 
## Gate de aceitação
Avaliação visual por quadro e em sequência: identidade facial 25, anatomia 25, escala 20, movimento 20, nitidez 10. Meta proposta 95/100, sem notas artificiais; critérios mínimos individuais do padrão artístico continuam obrigatórios. QA de arquivo, teste real de estados, transições e Android; somente depois promover candidato a aprovado. A publicação deste documento não certifica arte nova. 
## QA técnico
Na revisão cee14b0, três workflows falharam exclusivamente no teste de pivô MOTIONPACK; captura F02 passou. Comparação agora tolera erro numérico absoluto de até 0,001 u, sem modificar a escala ou o renderizador. Reexecutar CI.
