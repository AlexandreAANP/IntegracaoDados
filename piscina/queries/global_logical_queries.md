# Oito consultas entre os domínios do ginásio e do centro aquático

O conjunto está dividido em três níveis de complexidade:

- **Simples (consultas 1–2):** agregações e associações diretas entre os domínios.
- **Intermédias (consultas 3–5):** combinação de várias fontes, agregações e comparação de períodos.
- **Complexas (consultas 6–8):** correlação temporal, deteção de inatividade e auditoria de ligações/cobertura.

## Domínios e ligações

- **Ginásio:** PostgreSQL (membros, presenças, subscrições e pagamentos) e MongoDB (objetivos e avaliações físicas).
- **Centro aquático:** Cassandra (utentes, subscrições, pagamentos, reservas e acessos) e ficheiros TXT (leituras da água e eventos dos sensores).

Estas consultas são planos lógicos. A camada de integração lê cada origem e combina os resultados; não são comandos executáveis numa única base de dados.

### Ligação de pessoas

`MemberXref` é uma tabela de correspondência mantida pela integração, não uma tabela existente nas fontes:

| Campo | Significado |
|---|---|
| `pg_person_id` | `Person.Person_ID` no PostgreSQL; corresponde a `Client.Client_ID` para membros. |
| `normalized_email` | Email sem espaços no início/fim e convertido para minúsculas; usado para encontrar possíveis correspondências com Cassandra. |
| `aquatic_user_id` | `utente.id_utente` no Cassandra; preenchido apenas depois de confirmar a correspondência por email. |
| `mongo_client_id` | `analysisData.clientId` no MongoDB; ligado a `Client_ID` de acordo com o contrato dos dados de exemplo. |
| `link_status` | `VERIFIED`, `CANDIDATE` ou `UNMATCHED`. As consultas por pessoa só usam ligações verificadas. |
| `link_method` | Método de associação, por exemplo `NORMALIZED_EMAIL` ou `CLIENT_ID_CONTRACT`. |

Regras para interpretar os resultados:

- PostgreSQL e MongoDB podem ser ligados por `Client_ID = analysisData.clientId`, para os dados que seguem esse contrato. Os valores 19, 20, 21, 22, 23 e 29 correspondem; o valor 105 não tem cliente PostgreSQL.
- PostgreSQL e Cassandra podem ser ligados por email normalizado, mas o email Cassandra pode ser nulo e não é único. Os emails atuais dos dados de exemplo não têm correspondências exatas; por isso, as consultas por pessoa não devem inventar ligações entre estes dois sistemas.
- As horas dos ficheiros TXT são locais. As datas das avaliações MongoDB e os acessos Cassandra são UTC; converter para o mesmo fuso antes de comparar horas.
- Os IDs de tanque Cassandra `T1`–`T5` correspondem aos IDs de tanque da telemetria. Não existe correspondência conhecida entre tanques e ginásios.

## Consultas simples

### Consulta 1 — Resumo diário dos dois domínios

**Pergunta:** Como se comparam a atividade do ginásio e a atividade/qualidade da água do centro aquático por dia?

```text
GymDaily :=
  PostgreSQL Attendance agrupado por dia de Check_In
  + MongoDB COUNT(DISTINCT clientId) agrupado por dia de date

AquaticDaily :=
  Cassandra acessos e reservas agrupados por dia
  + TXT leituras válidas agrupadas por dia

SELECT report_date, gym_visits, assessed_clients,
       aquatic_entries, pool_reservations,
       average_ph, average_chlorine, reading_count
FROM GymDaily FULL OUTER JOIN AquaticDaily USING report_date
WHERE report_date in [:from, :to]
```

**Campos devolvidos**

- `report_date`: dia comum usado para comparar as fontes.
- `gym_visits`: número de presenças no PostgreSQL nesse dia.
- `assessed_clients`: número de clientes com avaliação MongoDB nesse dia.
- `aquatic_entries`: número de acessos Cassandra do tipo `ENTRADA`.
- `pool_reservations`: número de reservas Cassandra nesse dia.
- `average_ph`: média das leituras válidas de pH na telemetria.
- `average_chlorine`: média das leituras válidas de cloro, em mg/L.
- `reading_count`: número de leituras válidas incluídas.

Com os períodos atuais (outubro e novembro), não haverá linhas com atividade simultânea dos dois domínios. O `FULL OUTER JOIN` mantém os dias de cada fonte visíveis em vez de os descartar.

### Consulta 2 — Atividade por membro associado

**Pergunta:** Para cada pessoa ligada, qual foi a sua atividade no ginásio e no centro aquático?

```text
GymActivity :=
  PostgreSQL Attendance agrupado por FK_CLIENT_ID
  + MongoDB perfil ligado por clientId

AquaticActivity :=
  Cassandra acessos e reservas agrupados por id_utente

SELECT pg_person_id, gym_visit_count, latest_assessment_date,
       aquatic_entry_count, completed_reservation_count
FROM VERIFIED MemberXref
LEFT JOIN GymActivity ON pg_person_id = FK_CLIENT_ID
LEFT JOIN AquaticActivity ON aquatic_user_id = id_utente
```

**Campos devolvidos**

- `pg_person_id`: referência da pessoa no PostgreSQL.
- `gym_visit_count`: número de presenças PostgreSQL no intervalo pedido.
- `latest_assessment_date`: data da avaliação MongoDB mais recente do cliente.
- `aquatic_entry_count`: número de acessos Cassandra do tipo `ENTRADA`.
- `completed_reservation_count`: número de reservas Cassandra com estado `concluida`.

Só são incluídas pessoas com uma associação PostgreSQL–Cassandra verificada. Como os emails de exemplo não coincidem, esta consulta não terá atualmente linhas pessoais associadas.

## Consultas intermédias

### Consulta 3 — Subscrições, pagamentos e perfil

**Pergunta:** Que subscrições e pagamentos existem nos dois serviços para cada membro ligado, e existe um perfil de avaliação no MongoDB?

```text
GymService :=
  PostgreSQL Membership LEFT JOIN Payment
  + MongoDB perfil ligado por clientId = Client_ID

AquaticService :=
  Cassandra subscricao_by_utente JOIN pagamento_by_utente

SELECT pg_person_id, mongo_profile_present,
       gym_membership_status, gym_payment_total,
       aquatic_subscription_status, aquatic_payment_total
FROM VERIFIED MemberXref
LEFT JOIN GymService ON pg_person_id = FK_CLIENT_ID
LEFT JOIN AquaticService ON aquatic_user_id = id_utente
```

**Campos devolvidos**

- `pg_person_id`: referência da pessoa no PostgreSQL.
- `mongo_profile_present`: indica se existe um perfil MongoDB para o `clientId` associado.
- `gym_membership_status`: estado da subscrição do ginásio.
- `gym_payment_total`: soma dos pagamentos PostgreSQL no intervalo pedido.
- `aquatic_subscription_status`: estado da subscrição aquática no Cassandra.
- `aquatic_payment_total`: soma dos pagamentos Cassandra no intervalo pedido.

Agregar pagamentos separadamente por serviço. Não comparar nem somar os totais até se confirmar que as moedas são iguais.

### Consulta 4 — Evolução física e utilização do centro aquático

**Pergunta:** Que atividade no ginásio e no centro aquático ocorreu entre avaliações físicas consecutivas?

```text
AssessmentPeriods :=
  MongoDB assessments ordenadas por clientId e date
  com data da avaliação anterior e atual

GymActivity :=
  PostgreSQL Attendance entre as duas datas, agrupado por cliente

AquaticActivity :=
  Cassandra acessos do tipo ENTRADA entre as duas datas,
  agrupados por utente e ligados através de MemberXref

SELECT pg_person_id, previous_assessment_date, assessment_date,
       weight_change_kg, gym_visits_between,
       aquatic_entries_between
FROM AssessmentPeriods
JOIN VERIFIED MemberXref ON mongo_client_id = clientId
LEFT JOIN GymActivity
LEFT JOIN AquaticActivity
```

**Campos devolvidos**

- `pg_person_id`: referência da pessoa no PostgreSQL.
- `previous_assessment_date`: data da avaliação anterior no MongoDB.
- `assessment_date`: data da avaliação atual no MongoDB.
- `weight_change_kg`: peso atual menos o peso da avaliação anterior.
- `gym_visits_between`: presenças PostgreSQL entre as duas avaliações.
- `aquatic_entries_between`: entradas Cassandra entre as duas avaliações.

Converter as datas MongoDB em UTC e os acessos Cassandra para o mesmo fuso antes de comparar. Uma associação entre atividade e alteração de peso não prova causalidade.

### Consulta 5 — Aulas, reservas e condições da água

**Pergunta:** Como se comparam a utilização das aulas do ginásio e das aulas/tanques aquáticos, juntamente com as condições da água?

```text
GymClasses :=
  PostgreSQL Classes, Class_Booking e Attendance
  agrupados por dia e hora

AquaticSessions :=
  Cassandra aula_by_dia, reserva_by_tanque_dia
  + leituras TXT agrupadas por tanque, dia e hora

SELECT time_bucket, gym_class_count, gym_attendance_count,
       aquatic_reservation_count, maximum_lot,
       average_ph, average_chlorine
FROM GymClasses FULL OUTER JOIN AquaticSessions
  ON same reporting day and 30-minute time_bucket
```

**Campos devolvidos**

- `time_bucket`: intervalo de tempo comum usado para resumir as duas fontes.
- `gym_class_count`: número de aulas do ginásio nesse intervalo.
- `gym_attendance_count`: número de presenças registadas nessas aulas.
- `aquatic_reservation_count`: número de reservas aquáticas nesse intervalo.
- `maximum_lot`: maior valor `Lot` registado pela telemetria.
- `average_ph`: média das leituras válidas de pH.
- `average_chlorine`: média das leituras válidas de cloro, em mg/L.

Esta comparação é por tempo, não por uma aula ou instalação partilhada. Não existe correspondência conhecida entre as aulas do ginásio e as modalidades aquáticas.

## Consultas complexas

### Consulta 6 — Alertas da água e atividade do ginásio

**Pergunta:** Houve alterações na atividade do ginásio perto de alertas ou erros de sensores no centro aquático?

```text
AquaticEvents :=
  linhas TXT ALERTA e ERRO associadas ao tanque e hora
  + reservas Cassandra próximas do evento

GymActivity :=
  PostgreSQL Attendance agrupado por dia e hora

SELECT event_time, event_type, tank_id, reservation_count,
       gym_attendance_nearby, source_file
FROM AquaticEvents
LEFT JOIN GymActivity
  ON same reporting time within :time_window
```

**Campos devolvidos**

- `event_time`: data e hora do alerta/erro na telemetria.
- `event_type`: `ALERTA` ou `ERRO`.
- `tank_id`: tanque associado ao evento.
- `reservation_count`: reservas Cassandra próximas do evento.
- `gym_attendance_nearby`: presenças PostgreSQL no intervalo temporal definido.
- `source_file`: ficheiro TXT de origem do evento.

Esta consulta mostra proximidade temporal, não uma relação causal. Usar apenas intervalos de datas comuns às duas fontes.

### Consulta 7 — Membros com pouca atividade nos dois serviços

**Pergunta:** Que membros com subscrição ativa têm pouca atividade recente no ginásio e no centro aquático?

```text
GymMembers :=
  PostgreSQL Client e Membership
  + MongoDB data da última avaliação via clientId

AquaticMembers :=
  Cassandra subscricao_by_estado e último acesso por utente

SELECT pg_person_id, gym_membership_status,
       last_gym_visit, latest_assessment_date,
       aquatic_subscription_status, last_aquatic_entry
FROM VERIFIED MemberXref
LEFT JOIN GymMembers ON pg_person_id = Client_ID
LEFT JOIN AquaticMembers ON aquatic_user_id = id_utente
WHERE active subscription AND
      (no gym visit OR no aquatic entry in [:as_of - :window, :as_of])
```

**Campos devolvidos**

- `pg_person_id`: referência da pessoa no PostgreSQL.
- `gym_membership_status`: estado da subscrição do ginásio.
- `last_gym_visit`: última presença registada no PostgreSQL.
- `latest_assessment_date`: última avaliação física MongoDB.
- `aquatic_subscription_status`: estado da subscrição aquática no Cassandra.
- `last_aquatic_entry`: último acesso Cassandra do tipo `ENTRADA`.

Os períodos do PostgreSQL/MongoDB e Cassandra têm de ser comparáveis. Se faltar uma associação verificada, apresentar o membro como não associado em vez de assumir que não tem atividade no outro serviço.

### Consulta 8 — Auditoria de ligações e cobertura dos dois domínios

**Pergunta:** Que pessoas, datas e registos podem ser comparados entre o ginásio e o centro aquático?

```text
GymCoverage :=
  PostgreSQL Person/Client e MongoDB analysisData
  associados por Client_ID = clientId

AquaticCoverage :=
  Cassandra utente e acessos
  + datas e tanques encontrados nos ficheiros TXT

SELECT pg_person_id, mongo_profile_present,
       aquatic_user_id, link_status, link_method,
       gym_date_range, aquatic_date_range,
       telemetry_days, telemetry_tanks
FROM GymCoverage FULL OUTER JOIN AquaticCoverage
  using VERIFIED MemberXref and comparable dates
```

**Campos devolvidos**

- `pg_person_id`: identificador da pessoa no PostgreSQL, quando conhecido.
- `mongo_profile_present`: indica se foi encontrado perfil MongoDB para o cliente.
- `aquatic_user_id`: ID do utente Cassandra, quando existe ligação verificada.
- `link_status`: estado da associação entre as fontes.
- `link_method`: método usado para associar os registos.
- `gym_date_range`: intervalo de datas disponível para PostgreSQL/MongoDB.
- `aquatic_date_range`: intervalo de datas disponível para Cassandra.
- `telemetry_days`: dias com ficheiros de telemetria disponíveis.
- `telemetry_tanks`: tanques encontrados nos ficheiros.

