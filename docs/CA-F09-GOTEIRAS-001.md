# CA-F09-GOTEIRAS-001 — Goteiras

Primeira fase do Mundo 02 (Vizinhanças e Aventuras Urbanas). Base narrativa:
resumo enviado da temporada de 1974, episódio 18(b): a moradora (Florinda)
reclama das goteiras ao senhorio, que só se interessa em cobrar. A solução
jogável, a galeria, as rotas de telhado e a vistoria final são adaptações do jogo;
não são apresentadas como cenas confirmadas da TV.

| Ato | Função dos espaços | Jogabilidade |
|---|---|---|
| Aluguel e baldes | Cozinha, corredor e quarto com teto molhado | Agachar/engatinhar sob a viga ou usar o terraço pelas escadas. Armários funcionam como apoios; vazamentos têm aviso. |
| A galeria entupida | Drenos, válvula e grade de serviço | Descer pelo alçapão, empurrar a caixa até a placa, saltar sobre a caixa, abrir a grade, fechar a válvula e subir. |
| O telhado da casa | Beiral, corda suspensa e varanda | Saltar/agarrar, correr e atravessar pela corda ou pela escada da rua. Uma varanda recebe solturas curtas e permite subir ao telhado. Reparar a origem da goteira. |
| A vistoria | Estrado, telhas, passagem baixa e pátio | Estrado móvel e atalho; Nanicolina por uma abertura opcional; veneziana esconde comida. Mostrar o conserto ao senhorio, concluir a troca cômica e sair. |

Mapa de 6.500 unidades, três níveis de progressão, único checkpoint após fechar
a válvula, capangas do elenco existente, CH, comida e poderes opcionais. Os
vazamentos perigosos têm estados de aviso, queda e dissipação que determinam
tanto o desenho quanto a colisão. O vazamento da galeria para com a válvula;
o da rua de trás, com o reparo do telhado. Nenhum poder destrava a rota principal.

### Auditoria da versão do Chapolin

**Disponíveis no código utilizado:** caminhada, corrida com aceleração/frenagem,
salto e amortecimento de aterrissagem, agachar, engatinhar, agarrar/subir borda,
escada, subir/descer/balançar/soltar corda, mover caixa, placa, elevador/estrado,
quique em apoios de outras fases, golpe aéreo e no chão, combo, pulo sobre
inimigo, Marreta, Corneta, Nanicolina e recuperação. F09 utiliza as mecânicas
que fazem sentido para a casa molhada; não muda velocidades/controles globais.
**Não presente como sistema jogável nesse código:** nadar ou poder das antenas.
A galeria oferece travessia em piso, não natação simulada.

### Arte e entrega

22 originais em RGBA8, grão em clusters, escala nativa, perspectiva ortográfica,
céu e bairro em parallax, luz motivada por luminárias, telhas e umidade de
materiais distintos. Os apoios, portões, estrado, armários e drenos partem de
retângulos de contato comuns ao mapa. Elenco reaproveitado sem afirmar retratos
novos; CA-16 e HUD preservados. Manifesto e fontes no Git.

Modo de teste (não grava a campanha), **Selecionar fase → Mundo 02 → Fase 09**.
Instalador `tools/atualizar-f09.sh`, com hash do commit de entrega, validação de
origem/destino, backup e reversão em erro. Não sobrescreve save nem Baddy local.

A nota de aprovação e a validação em Android físico não podem ser inferidas
a partir do Linux. A referência técnica de captura é Godot 4.8 / GL / 640×360.
