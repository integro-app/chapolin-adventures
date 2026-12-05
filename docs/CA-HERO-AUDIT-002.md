# CA-HERO-AUDIT-002 — Consolidacao dos atlas
Baseline b6d69df. Idle 001 aprovado (SHA-256 registrado em CA-HERO-REBUILD-001); Run 003 candidato, nao homologado visualmente. Ambos requerem PNG RGBA8 2304x192, 12 celulas 192x192, pivot 96/176. Os dois arquivos originais nao constam da main nem das branches de integracao consultadas; nao substituir por mockups ou arte legada.
 
## Verificacao
- `bash tools/check-hero-assets.sh` e estrito por padrao: falha se ausente/invalido; verifica assinatura/IHDR e hash original Idle. Run: imprime hash para confronto com manifesto original; nao certifica identidade ou decodificacao.
- `bash tools/check-hero-assets.sh --allow-missing` permite CI de codigo sem os pacotes externos, mas anuncia INCOMPLETO explicitamente; arquivos incorretos continuam falhando.
- No Android, informe como argumento a pasta do projeto Godot. Nenhum arquivo e alterado.
- Recuperar os ZIP originais do diretor, conferir o manifesto Run, inserir somente os dois PNG originais nos caminhos esperados e repetir verificacao estrita, decodificacao Godot e laboratorio. Depois commitar os PNG na main, sem alterar desenhos ou fisica.
- QA F01: mover inicializacao de XDG para etapa executada no runner (runner.temp nao permitido no env do job). Preservar todos os testes. Homologacao Android e de contatos/fluidez continua pendente.
