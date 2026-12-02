# CA-F01-GOLD-001 — Homologação funcional
Data: 02/12/2026. Base funcional preservada: 1b4e1849b9b8fb3423fe06722e3d24aa1f3a7259 (CA-F01-FINAL-001).
Resultado informado pelo responsável pelo projeto: 12/12 aprovados.
- Introdução cinematográfica
- Movimentação e combate
- Escadas, bordas e cordas
- Toldos elásticos e gangorra
- Plataformas móveis e alavancas
- Checkpoint e salvamento
- Marreta, corneta e Nanicolina
- Coletáveis e caminhos secretos
- Iluminação, texturas e parallax
- Músicas e efeitos sonoros
- Resgate e encerramento
- Desempenho e ausência de travamentos

## Controle de baseline
Aprovação manual do responsável, não certificação independente nem confirmação de execução automatizada. Branch baseline/ca-f01-gold-001 aponta para o código aprovado, sem mudanças de gameplay. Preservar sprites CA-16, estilo Modern Retro Cinematic, HUD, escala física, cinco vidas iniciais, controles mobile, física das cordas, sistema de áudio, Nanicolina e checkpoints. Fase 01 sem chefe; Tripa Seca reservado para fase 08. A arte HD depende do pacote externo CA-F01-Premium-HD.zip instalado no dispositivo; arquivar o pacote junto da versão. O áudio provisório original está no repositório; gravações clássicas continuam sujeitas a licença.
## QA automatizado
As duas execuções do commit base terminaram com falha. O run 46969614805 importou o projeto, decodificou 71 imagens sem erro e encontrou asserções obsoletas (chefe obrigatório, seis plataformas, captura de bordas em sacadas bônus e piso visível nas sacadas altas). O run 46969611929 não retornou jobs. As asserções antigas foram alinhadas ao layout aprovado; o resultado de nova execução não foi confirmado. Não declarar CI verde sem verificar.
## Próxima fase
CA-F02-DESIGN-001 — O show deve continuar. Referência de campanha V3: episódios de 1978, 22–27, sujeitos a validação audiovisual. Começar pelo roteiro, mapa e elenco; reutilizar a base da fase 01 sem modificá-la para acomodar novas fases. Nenhuma batalha de chefe obrigatória nesta fase.
