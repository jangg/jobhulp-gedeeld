-- ==================================================================
-- Migratie 2026-12-04 — tekst van de aanmeldpagina maatjesavond via Beheer
-- Voor: Zoetermeer (MAMP: intraDB, daarna Versio). Culemborg volgt later.
--
-- Uitvoeren in phpMyAdmin: kies de database, tab "SQL", plak dit
-- bestand en klik op "Start". Maak vooraf een export/back-up.
-- Zonder deze tabel toont pages/presence_list.php een algemene tekst.
-- ==================================================================

CREATE TABLE IF NOT EXISTS `maatjesavond` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `datum` date NOT NULL,                 -- datum van de maatjesavond (één regel per avond)
  `tekst` text NOT NULL,                 -- tekst over de avond: in de uitnodiging én op de aanmeldpagina
  `datetime_modified` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `datum` (`datum`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
