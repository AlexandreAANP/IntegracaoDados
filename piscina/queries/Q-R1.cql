-- Q-R1 (simples) - Fonte 2.1 Cassandra
-- Reservas do utente U010 entre 12 e 18 de outubro de 2026, mais recentes primeiro.
-- Padrão de acesso AP4 (tabela reserva_by_utente).
-- A ordenação DESC vem do CLUSTERING ORDER BY (data DESC, hora_inicio DESC, id_reserva ASC).
USE aquasul_mid;

SELECT data, hora_inicio, id_reserva, id_tanque, tipo, id_aula, duracao_min, estado
FROM reserva_by_utente
WHERE id_utente = 'U010'
  AND data >= '2026-10-12'
  AND data <= '2026-10-18';
