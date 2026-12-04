-- ==================================================================
-- Migratie 2026-12-04 — bijeenkomsten met uitnodigingen (aan-/afmelden via de mail)
-- Voor: Zoetermeer (MAMP: intraDB, daarna Versio). Culemborg volgt later.
--
-- Uitvoeren in phpMyAdmin: kies de database, tab "SQL", plak dit
-- bestand en klik op "Start". Maak vooraf een export/back-up.
--
-- Heb je lokaal op 4 december de eerdere proefversie gedraaid
-- (tabel maatjesavond, kolommen user.rsvp_hash en user.rsvp_expires)?
-- Draai dan ook 2026-12-04_bijeenkomsten_opruimen-proefversie_lokaal.sql.
-- ==================================================================

-- Eén regel per bijeenkomst (maatjesavond, training, borrel, ...)
CREATE TABLE IF NOT EXISTS `bijeenkomst` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `titel` varchar(150) NOT NULL,
  `datum` date NOT NULL,
  `begintijd` time DEFAULT NULL,
  `eindtijd` time DEFAULT NULL,
  `locatie` varchar(200) NOT NULL DEFAULT '',
  `tekst` text NOT NULL,                       -- gewone tekst; in de mail en op de aanmeldpagina
  `delind` char(1) NOT NULL DEFAULT 'n',       -- 'j' = verwijderd
  `id_user_created` int(11) DEFAULT NULL,
  `datetime_created` datetime NOT NULL,
  `datetime_modified` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `datum` (`datum`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Eén regel per genodigde per bijeenkomst
CREATE TABLE IF NOT EXISTS `uitnodiging` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `bijeenkomst_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `antwoord` char(1) NOT NULL DEFAULT '',      -- '' = nog niet gereageerd, 'j' = komt, 'n' = komt niet
  `opmerking` varchar(500) NOT NULL DEFAULT '',
  `token_hash` char(64) DEFAULT NULL,          -- sha256 van de token in de links van de laatste mail
  `datetime_mail` datetime DEFAULT NULL,       -- wanneer de laatste mail is verstuurd
  `datetime_antwoord` datetime DEFAULT NULL,   -- wanneer het antwoord is gegeven of gewijzigd
  PRIMARY KEY (`id`),
  UNIQUE KEY `bijeenkomst_user` (`bijeenkomst_id`, `user_id`),
  UNIQUE KEY `token_hash` (`token_hash`),
  CONSTRAINT `uitnodiging_bijeenkomst` FOREIGN KEY (`bijeenkomst_id`) REFERENCES `bijeenkomst` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
