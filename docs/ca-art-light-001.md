# CA-ART-LIGHT-001 — Premium Cinematic Lighting

Implementação inicial da folha artística aprovada, para Cidade de Papelão e como base reutilizável. Atlas WebP lossless 512×256: refletor recortado da prancha, feixe de luz, halo, sombra de contato e cintilação. As quatro máscaras neutras foram geradas especificamente para uso no motor, com transparência e falloff suave. SHA Git 8e5aa2039cefcbe8ec761887fbf56179b039aa03.

- A: atmosfera azul-violeta existente preservada, vinheta discreta e quatro cores de luz local (quente, fria, rosa, âmbar).
- B/E: 16 refletores fixos, feixes em textura e halo localizado, pulso contínuo sem estrobo e sete partículas de poeira por refletor visível. Substitui os cones e halos antigos, não duplica.
- C: sombras de contato de herói apoiado, inimigos, caixas, checkpoint e NPC de resgate. Não altera sprites, escala ou posição.
- D: brilho e cintilação de corações dourados, medalhas, pickups e checkpoint; porta liberada recebe luz verde.
- F: luz indicadora de alavanca, placa, plataforma móvel, risco giratório. Sem mudar estados ou regras.
- G: reforço de brilho de projéteis, poeira no feixe e cintilação de itens; impactos antigos permanecem.

Os feixes ficam atrás dos atores e obstáculos. Manchas sobre pisos e plataformas fixas são recortadas ao retângulo sólido, sem desenhar falsas pontes nos vãos. Culling horizontal com margem; efeitos compartilham um atlas e não usam render targets adicionais. HUD desenhada depois da vinheta. Câmera e Nanicolina usam a transformação de mundo existente.

## Limites e validação
Esta integração usa composição raster alpha em CanvasItem, não PointLight2D, oclusores de sombra dinâmica ou volumetria física real. Esses recursos não foram introduzidos sem medir o custo em Android; a aparência é uma aproximação cinematográfica da prancha. Sombras de adereços de fundo já existentes e reflexos de materiais não foram reconstruídos individualmente. Testes de dimensões, alcance dos feixes, recorte e pulsação adicionados. Godot CLI e aparelho não disponíveis nesta sessão, portanto os testes de motor, desempenho e aprovação visual permanecem pendentes. Preservados arquivos de mapa, HUD, física, controles, parallax e personagens.
