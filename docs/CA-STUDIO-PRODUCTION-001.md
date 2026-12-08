# CA-STUDIO-PRODUCTION-001 — Direção de produção

2026-12-07. O criador define a visão e aprova alterações artísticas; a produção executa direção de arte, animação, level design, engenharia e QA em entregas pequenas. Main permanece fonte de integração. Este documento complementa, não substitui, CA-ART-STANDARD-001, CA-ANIMATION-STANDARD-001 e a documentação de campanha.

## Prioridade: vertical slice F01/F02

1. **CA-HERO-REBUILD-004 / walk** — recuperar a folha original aprovada, preparar oito quadros distintos de 192×192, eixo dos pés (96,176), atlas horizontal RGBA8 1536×192. Comparar com CA-16: rosto, proporções, antenas, expressão, passada, braço/perna contralaterais. Medir ciclo e verificar contato sem deslizamento. Não gerar substituto silencioso.
2. **CA-16 idle/run** — recuperar os atlas novos originais e verificar seus manifestos; os arquivos em hero_rebuild_001 e hero_rebuild_003 não constavam da árvore main auditada. Manter fallbacks existentes até validação.
3. **Demais movimentos** — salto/queda/aterrissagem, início/frenagem, agachamento, escadas/cordas/bordas, combate, itens e dano. Uma ação por entrega, com folha revisável, atlas, metadados, integração e teste.
4. **Assets do ambiente** — piso e plataforma modulares, caixotes, portas, escadas, cordas, elevadores, iluminação e partículas. Seguir medidas nativas da bíblia técnica; fundos independentes far/mid/near. Não usar mockup como cenário final.
5. **Percurso F01/F02** — manter geometria aprovada; revisar ritmo por setor, rotas superiores/inferiores, segredos, checkpoint, recompensa, combate e legibilidade. Validar percurso completo com controles mobile e teclado.
6. **Elenco** — animações próprias de capangas, Tripa Seca, figurantes e mocinha, respeitando escala e IA.
7. **Expansão** — reutilizar sistemas e kits depois da validação de uma vertical slice; 15 mundos/100 fases são escopo planejado, não conteúdo concluído.

## Critério de entrega

- Fonte original, atlas separado, dimensões e transparência verificadas; sem mudança não autorizada do CA-16.
- Preview em velocidade normal e lenta, inspeção de cada quadro, transições e espelhamento.
- Integração isolada, preservação de colisões e mecânicas; CI Godot 4.3 e 4.7.2; validação visual Android ainda obrigatória.
- Distinguir ausente/candidato/integrado/validado/aprovado; CI verde não significa arte aprovada.
- Não publicar comercialmente sem autorização sobre personagem, marca, imagem, músicas e demais ativos de terceiros.

## Estado inicial

Baseline técnica 386b2d5f1f1d713cd961b59f1580f64edfadb124: quatro workflows concluídos com sucesso. Atlas novos idle, run e walk não presentes nessa árvore; código de fallback preservado. Primeiro trabalho artístico: fechar walk CA-HERO-REBUILD-004 com a fonte aprovada, antes de substituição em runtime. O preflight inclui walk e informa ausência explicitamente. Não há nova arte criada neste commit.
