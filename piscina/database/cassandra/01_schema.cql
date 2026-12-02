CREATE KEYSPACE  aquasul_mid
WITH replication = {'class': 'SimpleStrategy', 'replication_factor': 1};

USE aquasul_mid;

-- ---------------------------------------------------------------------
-- Tabelas de referência (acesso por chave primária)
-- ---------------------------------------------------------------------

CREATE TABLE  tanque (
    id_tanque          text PRIMARY KEY,
    nome               text,
    tipo               text,
    comprimento_m      decimal,
    profundidade_m     decimal,
    capacidade         int,
    temperatura_alvo_c decimal
);

CREATE TABLE  modalidade (
    id_modalidade text PRIMARY KEY,
    nome          text,
    descricao     text,
    nivel         text
);

CREATE TABLE  instrutor (
    id_instrutor  text PRIMARY KEY,
    nome          text,
    especialidade text,
    email         text
);

CREATE TABLE  utente (
    id_utente       text PRIMARY KEY,
    nome            text,
    email           text,
    telefone        text,
    data_nascimento date
);

-- tipo_plano: 'ESPECIFICO' (só aquático) | 'GERAL' (ginásio + aquático)
CREATE TABLE  plano (
    id_plano       text PRIMARY KEY,
    nome           text,
    tipo_plano     text,
    preco_mensal   decimal,
    duracao_meses  int
);

-- ---------------------------------------------------------------------
-- Subscrições
-- AP1: histórico de subscrições de um utente
-- AP2: utentes com subscrição ativa (cross-source com o Ginásio, P2)
--      Nota: partição por estado é aceitável com poucas centenas de
--      linhas; em produção usar bucket adicional.
-- ---------------------------------------------------------------------

CREATE TABLE  subscricao_by_utente (
    id_utente      text,
    data_inicio    date,
    id_subscricao  int,
    id_plano       text,
    nome_plano     text,
    tipo_plano     text,
    preco_mensal   decimal,
    data_fim       date,
    estado         text,           -- ativa | terminada | cancelada
    PRIMARY KEY ((id_utente), data_inicio, id_subscricao)
) WITH CLUSTERING ORDER BY (data_inicio DESC, id_subscricao ASC);

CREATE TABLE  subscricao_by_estado (
    estado         text,
    id_utente      text,
    id_subscricao  int,
    id_plano       text,
    tipo_plano     text,
    data_inicio    date,
    data_fim       date,
    PRIMARY KEY ((estado), id_utente, id_subscricao)
);

-- ---------------------------------------------------------------------
-- Aulas
-- AP3: aulas de um dia, ordenadas por hora
-- ---------------------------------------------------------------------

CREATE TABLE  aula_by_dia (
    data             date,
    hora_inicio      time,
    id_aula          int,
    id_modalidade    text,
    nome_modalidade  text,
    nivel            text,
    id_tanque        text,
    id_instrutor     text,
    nome_instrutor   text,
    duracao_min      int,
    capacidade       int,
    PRIMARY KEY ((data), hora_inicio, id_aula)
);

-- ---------------------------------------------------------------------
-- Reservas de tanques (tipo AULA ou LIVRE)
-- AP4: reservas de um utente, mais recentes primeiro
-- AP5: ocupação/reservas de um tanque num dia (ligação à telemetria)
-- AP6: reservas de uma aula (lotação da aula)
-- estado: concluida | cancelada | faltou
-- ---------------------------------------------------------------------

CREATE TABLE  reserva_by_utente (
    id_utente     text,
    data          date,
    hora_inicio   time,
    id_reserva    int,
    id_tanque     text,
    tipo          text,
    id_aula       int,
    duracao_min   int,
    estado        text,
    data_reserva  timestamp,
    PRIMARY KEY ((id_utente), data, hora_inicio, id_reserva)
) WITH CLUSTERING ORDER BY (data DESC, hora_inicio DESC, id_reserva ASC);

CREATE TABLE  reserva_by_tanque_dia (
    id_tanque     text,
    data          date,
    hora_inicio   time,
    id_reserva    int,
    id_utente     text,
    tipo          text,
    id_aula       int,
    duracao_min   int,
    estado        text,
    PRIMARY KEY ((id_tanque, data), hora_inicio, id_reserva)
);

CREATE TABLE  reserva_by_aula (
    id_aula       int,
    id_reserva    int,
    id_utente     text,
    estado        text,
    data_reserva  timestamp,
    PRIMARY KEY ((id_aula), id_reserva)
);

-- ---------------------------------------------------------------------
-- Controlo de acessos ao cais (ENTRADA / SAIDA)
-- AP7: acessos de um utente por mês (bucket ano_mes = 'YYYY-MM')
-- AP8: acessos a um tanque num dia (horários de ponta, lotação)
-- ---------------------------------------------------------------------

CREATE TABLE  acesso_by_utente (
    id_utente   text,
    ano_mes     text,
    data_hora   timestamp,          -- UTC
    id_acesso   int,
    tipo        text,
    id_tanque   text,
    PRIMARY KEY ((id_utente, ano_mes), data_hora, id_acesso)
) WITH CLUSTERING ORDER BY (data_hora DESC, id_acesso ASC);

CREATE TABLE  acesso_by_tanque_dia (
    id_tanque   text,
    data        date,
    data_hora   timestamp,          -- UTC
    id_acesso   int,
    id_utente   text,
    tipo        text,
    PRIMARY KEY ((id_tanque, data), data_hora, id_acesso)
);

-- ---------------------------------------------------------------------
-- Pagamentos
-- AP9: pagamentos de um utente (receita acumulada por utente, P2)
-- estado: pago | pendente | falhado
-- ---------------------------------------------------------------------

CREATE TABLE  pagamento_by_utente (
    id_utente       text,
    data_pagamento  date,
    id_pagamento    int,
    id_subscricao   int,
    valor           decimal,
    metodo          text,
    estado          text,
    PRIMARY KEY ((id_utente), data_pagamento, id_pagamento)
) WITH CLUSTERING ORDER BY (data_pagamento DESC, id_pagamento ASC);
