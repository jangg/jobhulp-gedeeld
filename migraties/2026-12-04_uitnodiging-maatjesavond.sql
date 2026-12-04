-- ==================================================================
-- Migratie 2026-12-04 — uitnodiging maatjesavond met knoppen in de mail
-- Voor: Zoetermeer (MAMP: intraDB, daarna Versio). Culemborg volgt later.
--
-- Uitvoeren in phpMyAdmin: kies de database, tab "SQL", plak dit
-- bestand en klik op "Start". Maak vooraf een export/back-up.
-- De rest van het intranet blijft ook zonder deze migratie werken;
-- alleen uitnodiging.php en rsvp.php hebben de kolommen nodig.
-- ==================================================================

ALTER TABLE `user`
  -- sha256 van de token uit de link in de uitnodiging: altijd 64 tekens.
  ADD `rsvp_hash` char(64) DEFAULT NULL AFTER `reset_expires`,
  -- tot wanneer die link werkt: het einde van de dag van de maatjesavond.
  ADD `rsvp_expires` datetime DEFAULT NULL AFTER `rsvp_hash`;
