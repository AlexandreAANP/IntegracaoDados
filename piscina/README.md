# P1 – Grupo 2 – Centro Aquático (Rodrigo Damásio)

Modelação e Integração de Dados 2026/27. Estado: **Fase 1 – definição das fontes 2.1 (Cassandra) e 2.2 (TXT por dia)**.

## Estrutura

```
database/cassandra/01_schema.cql   keyspace aquasul_mid + 14 tabelas (query-driven)
database/cassandra/02_load.cql     INSERTs gerados (13 mil)
database/cassandra/load.sh         reset + schema + carga via docker
data/telemetria/telemetria_AAAA-MM-DD.txt   1 ficheiro por dia (30 ficheiros, 01–31/10/2026, sem 14/10)
data/telemetria_anomalias.csv      anomalias injetadas (verdade-terreno da análise de qualidade)
data/resumo_geracao.json           contagens
src/gerar_dados.py                 gerador determinístico (seed 20261115)
src/parse_telemetria.py            parser de referência do TXT (base do wrapper P2)
src/validar_dados.py               validações de coerência
models/ queries/ report/           (fases seguintes)
```

## Execução

```bash
python3 src/gerar_dados.py          # regenera CQL + TXT (resultado idêntico, seed fixa)
python3 src/validar_dados.py        # valida TXT e coerência
docker run -d --name mdi-cassandra -p 9042:9042 cassandra:4.1   # se ainda não existir
bash database/cassandra/load.sh
```
Requisitos: Python ≥ 3.9 (usa `zoneinfo`; em Windows `pip install tzdata`), Docker.

## Fonte 2.1 – Cassandra

Padrões de acesso (AP) que ditam as tabelas:

| AP | Pergunta | Tabela |
|----|----------|--------|
| AP1 | Histórico de subscrições de um utente | `subscricao_by_utente` |
| AP2 | Utentes com subscrição ativa | `subscricao_by_estado` |
| AP3 | Aulas de um dia | `aula_by_dia` |
| AP4 | Reservas de um utente (mais recentes primeiro) | `reserva_by_utente` |
| AP5 | Reservas de um tanque num dia | `reserva_by_tanque_dia` |
| AP6 | Reservas de uma aula | `reserva_by_aula` |
| AP7 | Acessos de um utente por mês | `acesso_by_utente` |
| AP8 | Acessos a um tanque num dia | `acesso_by_tanque_dia` |
| AP9 | Pagamentos de um utente | `pagamento_by_utente` |

Mais as tabelas de referência `tanque`, `modalidade`, `instrutor`, `utente`, `plano`.
Volumes: 60 utentes, 142 subscrições (50 ativas a 31/10), 80 aulas, 2 064 reservas, 3 478 acessos, 444 pagamentos.

## Fonte 2.2 – TXT por dia

Um ficheiro por dia: `telemetria_AAAA-MM-DD.txt`, UTF-8, leituras de 30 em 30 min durante o horário
(seg–sex 07–22h, sáb 08–20h, dom 09–14h), 5 tanques por instante.

```
# cabeçalho com unidades e limites (linhas iniciadas por #)
05/10/2026 07:00:00 T1 pH=7,41 Cl=1,44 Temp=27,0 Lot=4        <- leitura
ALERTA 07/10/2026 19:00:00 T1 Cl=0,70 abaixo do minimo (1,0 mg/L)
NOTA   07/10/2026 19:00:00 T1 Dosagem corretiva manual de hipoclorito de sódio
ERRO   10/10/2026 10:30:00 T3 sensor_cloro sem resposta - leitura descartada
```
Parser de referência: `src/parse_telemetria.py`. A lotação (`Lot`) = utentes presentes (acessos Cassandra) + 1 instrutor se há aula em curso.

## Coerência entre as duas fontes

- `id_tanque` (T1–T5) é o identificador partilhado (Exercício 3: `Reserva[idTanque] ⊆ Telemetria[idTanque]`).
- Reservas e acessos só de utentes com subscrição vigente.
- Lacunas **documentadas** de telemetria para tanques com reservas (casos reais do Exercício 3):
  - 14/10: ficheiro em falta (todos os tanques);
  - 22/10: T5 sem leituras 10:00–13:00 (aula de hidroterapia às 11:00).

## Heterogeneidades já presentes (para o P2)

| Tipo | Cassandra | TXT |
|------|-----------|-----|
| Sintática – data/hora | `date`/`time` ISO; `timestamp` em **UTC** | `DD/MM/AAAA HH:MM:SS` em **hora local**, sem fuso (25/10 muda para hora de inverno) |
| Sintática – decimais | `decimal` (ponto) | texto com vírgula |
| Estrutural | tabelas tipadas, desnormalizadas | linhas livres chave=valor + eventos ALERTA/NOTA/ERRO |
| Semântica – lotação | acessos contam só utentes | `Lot` conta utentes + instrutor |
| Semântica – nomes | `utente`, `tanque` (vs. `Cliente`, `Piscina` no AquaSul relacional) | `T1`… sem nome |

## Qualidade dos dados (anomalias injetadas – `data/telemetria_anomalias.csv`)

6 linhas ERRO · 3 linhas duplicadas · 2 leituras sem `Lot` · 2 `Temp=-127,0` · 1 `Cl=99,99` ·
1 ficheiro em falta · 1 falha de tanque (7 leituras). Mais 9 incidentes de qualidade da água (27 linhas ALERTA).

## Declaração de IA

Dados sintéticos gerados por script (seed fixa). Esquema e código elaborados com apoio do Claude (Anthropic) e
verificados pelo autor; a declaração formal é a entregar com o relatório.
