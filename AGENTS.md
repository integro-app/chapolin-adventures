# Chapolin Adventures — instruções do repositório
## Arte (obrigatório)
Antes de produzir, editar, recortar, importar ou substituir qualquer arte, leia docs/CA-ART-STANDARD-001.md e design/ca_art_standard_001.json. A regra abrange todos os mundos, fases, personagens, NPCs, inimigos, chefes, HUD, tiles, cenário, efeitos e objetos. Use design/templates/art_asset_card.json como ficha por asset. Preserve CA-16, CA-ART-DIRECTION-001, personagem/HUD aprovados e geometria existente. Não adote outro estilo, escala, iluminação ou densidade de pixels silenciosamente.
A imagem CA-ART-MASTER-001 é a direção visual aprovada para toda a campanha; leia docs/CA-ART-MASTER-001.md antes de qualquer trabalho artístico. Não iniciar produção em lote até a aprovação da nova cena mestre jogável fiel a essa imagem. Prototipagem isolada é permitida para essa validação. Antes de integração definitiva, exigir evidências reais de composição no Godot, teste Android e aprovação do diretor. Testes sintéticos não homologam visual. Não inventar aprovação, execução ou resultado. Exceções devem ser justificadas, registradas e aprovadas antes de substituir o padrão. Não migrar assets antigos em massa sem validação.

## Animação (obrigatório)
Antes de criar ou alterar ciclos, leia docs/CA-ANIMATION-STANDARD-001.md e use design/templates/animation_card.json. Inspecione os quadros reais no CA-ANIMATION-LAB-001, depois valide em gameplay e Android. Não redesenhe em massa ou altere física/tempos de combate aprovados sem revisão. A prévia não homologa animação.

## Fluxo de produção de fases (CA-LEVEL-PIPELINE-001)
Diretriz do diretor de 05/12/2026: primeiro percurso e gameplay (plataformas, caminhos, coletáveis, itens secretos, armadilhas, inimigos, puzzles, checkpoints, recuperação e dificuldade); depois teste de blockout e aprovação do percurso. Só então produzir assets, tilesets, parallax e sprites específicos, áudio e acabamento. Reutilizar arte existente como provisória; não descartar trabalho anterior nem iniciar lotes gráficos antes da validação. Planejar a próxima fase em blockout pode ocorrer em paralelo ao acabamento da anterior, sem declarar GOLD antecipadamente. Preservar CA-16, física e contratos já aprovados. Atualizar dados e documentação do mapa junto com alterações de layout; distinguir teste estrutural de percurso completo real.

## Checkpoint único por fase (CA-CP-SYSTEM-002)
Diretriz do diretor: exatamente um ponto de retorno/save por fase jogável, preferencialmente próximo ao meio do percurso, em piso seguro e fora de armadilhas. Antes de ativá-lo, retornar ao início; depois, retornar ao checkpoint. Manter progresso de missão, coletáveis, inventário e regras de vidas existentes. O autosave de dados não cria novos pontos de retorno. Cenas narrativas não são checkpoints. Toda nova fase deve testar esta regra, inclusive reinício e respawn; não substituir o checkpoint da F01.

## Altura dos coletáveis (CA-COLLECT-HEIGHT-001)
Diretriz do diretor: coletáveis normais na altura aproximada do peito do Chapolin em pé, centro 62 unidades acima do piso/plataforma (corpo 101 u). Exceções intencionais: trilhas de salto, escadas, máquinas, rotas baixas/nanicolina, espaço sob plataformas e objetivos com posicionamento próprio. Não deslocar apenas o desenho: posição de coleta e renderização devem coincidir. Conferir espaço livre e alcançabilidade; manter contagens e regras de recompensa até aprovação de mudanças no sistema de itens.

## Sistema de itens (CA-ITEM-SYSTEM-001)
Diretor aprovou 05/12/2026: 5 vidas iniciais, 3 corações de saúde, 100 CH comuns = vida extra, medalhas especiais para rank, sanduíches comum +1 e raro cura total, vida extra rara, marreta/corneta/nanicolina, barris quebráveis. Objetivos obrigatórios em barris de conteúdo garantido; somente bônus podem sortear. Não rerrolar ou duplicar itens no respawn; manter alternativas sem poderes. Perder só ferramenta ativa quando atingido; marreta ativa absorve 1 dano e cai recuperável. Não usar stamina de movimento. F02 candidato para teste, F01 baseline preservada; persistência de campanha requer homologação e migração próprias.

## Continuidade da campanha (CA-CAMPAIGN-001)
F01→F02 por botão PRÓXIMA no encerramento normal; transportar vidas, saúde, CH, inventário e recordes; reiniciar flags locais. Persistir stage_number, objetivos, barris, sorteios, item ativo e marreta caída pelo SaveGuard atômico. Saves antigos sem número continuam F01. Seletor de testes nunca grava campanha. NOVO JOGO volta à F01; reinício manual de fase conserva regra existente de reinício. Nenhuma nova fase é liberada antes de implementada.

## Barris sólidos (CA-F02-LEVEL-FINAL-002)
Barris de recompensa são obstáculos sólidos, imóveis e utilizáveis como plataforma. Apenas ataques normais ou marreta quebram; saltar/aterrissar não quebra. Colisão e arte usam o mesmo retângulo (48×56 na F02). Após quebra, desativar suporte e colisão, revelar item uma única vez; manter estado em respawn/save. Reduzir repetição de escadas e máquinas; priorizar percurso claro e exploração opcional, preservar índices de recompensas.

## Interações de cenografia (CA-F02-STUNTS-001)
Desafios opcionais devem ter pista visual, resposta a ataque normal ou marreta, consequência visível, prêmio único e persistência em respawn/save; nunca exigir ferramenta ou impedir saída. F02: claquete corta queda de cenografia; freio para rolo; painéis de papelão cedem a golpes comuns. Usar elementos provisórios simples até aprovar percurso; não produzir arte definitiva antes do teste.

## Cenografia temporária (CA-F02-SCENERY-001)
Plataformas frágeis opcionais com aviso antes de cair, suporte removido ao colapsar, retorno somente fora do corpo do herói e restauração no respawn; não exigir velocidade ou poder para concluir a fase. Cortinas usam segredos persistentes já existentes; nenhum prêmio duplicado.

## Combate F02 (CA-F02-COMBAT-002)
Variar comportamento com perfis por encontro, mantendo atores, HP, dano e sprites existentes. Ataques e perseguição respeitam barreiras sólidas; recuperação previsível antes de recuar. Sem salas bônus nesta etapa, sem novos poderes ou alteração de física global.

## Acabamento de missão (CA-F02-RELEASE-POLISH-001)
HUD deriva progresso exclusivamente das flags da missão (2 filmes, 3 luzes, projetor e acesso); marcador discreto somente próximo ao objetivo obrigatório, nunca em segredo. Orientações refletem geometria atual. Banner do ato somente na primeira visita por tentativa. Efeitos de destroços têm orçamento global de partículas. Sem sala bônus, sem alterar arte definitiva ou física aprovada.

## Gameplay Master F02 (CA-F02-GAMEPLAY-MASTER-001)
Garantir saída de recuperação para quedas antes de bloqueios de missão, sem conceder objetivos ou ferramentas. Margens de pouso e trilhas de moedas devem guiar travessias. Testar movimento real em segmentos nos dois sentidos; não confundir com partida integral. Sem salas bônus nesta revisão.

## Balanceamento F02 (CA-F02-GAMEPLAY-BALANCE-001)
Armadilhas de queda iniciam aviso ao entrar em alcance, com histerese ao sair; desenho, dano e som usam o mesmo relógio local. Não atingir jogador em piso inferior ao piso de impacto. Reset de relógio no respawn não reativa segredos desativados. Preservar 3 HP, 5 vidas, conteúdo dos barris e quantidade de desafios.

## Composição visual F02 (CA-F02-ART-MASTER-002)
Candidato de acabamento por código com assets existentes; grade apenas no fundo, luzes motivadas e sincronizadas com refletores, sombras presas a superfícies reais. Não alterar sprites oficiais nem produzir novo lote antes da cena mestre homologada. Evitar duplicar props decorativos com identidade de interativos. Sem GOLD por teste headless.

## Riqueza cenográfica F02 (CA-F02-ART-MASTER-003)
Suportes decorativos são calculados pelas superfícies reais e desenhados atrás de colisões, sem falsas plataformas. Reusar texturas existentes para peças interativas e preservar indicadores de estado e retângulos físicos. Não produzir novos PNGs antes da homologação da cena mestre.

## Ambientação viva F02 (CA-F02-ART-MASTER-004)
Animação ambiental deriva do estado real das alavancas e deslocamento de máquinas; medidores apagados sem energia, engrenagens estacionárias nas docas, projeção só ligada com objetivo. Limitar partículas por luminária, culling de elementos, sem novos nós ou PNGs antes de homologação. Preservar geometria, personagem e HUD.

## Identidade sonora F02 (CA-F02-SOUND-MASTER-001)
Ambientes originais PCM sintetizados por ato, carregados sob demanda, no máximo duas vozes com transição suave e histerese. Manter trilha original, preferências de volume, silêncio em pausa/mudo, efeitos por superfície e feedback distinto para destruição/descoberta. Não usar gravações da série sem autorização. Teste auditivo real e desempenho Android necessários antes de GOLD.

## Pré-lançamento F02 (CA-F02-FINAL-QA-001)
Indexar coletáveis mantendo índices de save, validar todas as sete condições de saída, pausar e limpar controles ao perder foco/suspender. Auditar todos os arquivos do pack master no sync (presença e assinatura, não homologação). Capturas reais do compositor com manifesto de packs ativos; sem sintetizar textura para evidência visual. Não prometer FPS ou qualidade sem medição no Android.

## CA-F02-FINAL-QA-002
Índice CH deve ser limpo explicitamente ao entrar F01, sem Array não tipado. Cobrir troca F02→F01→F02 e 128 combinações de flags da missão. Alertas de inimigo F02 indicam janela real de ataque/recuperação, respeitando barreiras. Capturas de QA são estados preparados, não partida; manifestar arquivos master ausentes mesmo quando o pack não chegou a carregar.

## CA-F02-BUNDLED-SCENERY-001
Fallback autocontido usa PNGs nativos já versionados, sem confundir com Master aprovado. Plano distante contínuo e piloto intermediário apenas no cinema/sala de som; cinco tipos de arquitetura modular e três alturas, estruturas atrás das colisões. Não substitui packs externos completos ou laboratório. Capturas reais e aprovação Android pendentes; sem PNG novo ou lote de arte.
