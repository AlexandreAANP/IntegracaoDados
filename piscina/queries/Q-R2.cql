-- Q-R2 (complexa) - parte Cassandra (Fonte 2.1)
-- O Cassandra não faz JOIN nem agregações entre partições, por isso a query é
-- processada em src/executar_queries.py: este SELECT é executado uma vez por
-- cada partição (tanque, dia) -> 5 tanques x 31 dias = 155 execuções.
-- O filtro estado = 'concluida' é feito no cliente (estado não faz parte da chave).
-- Padrão de acesso AP5 (tabela reserva_by_tanque_dia).
USE aquasul_mid;

SELECT hora_inicio, duracao_min, id_reserva, id_utente, tipo, estado
FROM reserva_by_tanque_dia
WHERE id_tanque = 'T1'          -- parâmetro: T1..T5
  AND data = '2026-10-05';      -- parâmetro: 2026-10-01 .. 2026-10-31

-- Parte TXT (Fonte 2.2): src/parse_telemetria.py lê data/telemetria/*.txt e devolve
--   leituras (data/hora local, tanque, pH, Cl, Temp, Lot) e eventos ALERTA/ERRO/NOTA.
-- Junção: mesmo id_tanque e leitura/ALERTA com hora em [hora_inicio, hora_inicio + duracao_min[.
-- Ambas as fontes usam hora local nesta junção (só os timestamps de acessos estão em UTC).
