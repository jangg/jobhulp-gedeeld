-- ==================================================================
-- Alleen LOKAAL (MAMP, intraDB), en alleen als je op 4 december 2026 de
-- proefversie "uitnodiging maatjesavond" hebt gedraaid. Die is vervangen
-- door bijeenkomsten (2026-12-04_bijeenkomsten.sql) en heeft nooit op de
-- server gestaan. Geeft een foutmelding als iets al niet bestaat: dan dat
-- deel overslaan.
-- ==================================================================
DROP TABLE IF EXISTS `maatjesavond`;
ALTER TABLE `user` DROP COLUMN `rsvp_hash`, DROP COLUMN `rsvp_expires`;
