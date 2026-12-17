-- ==================================================================
-- Migratie 2026-12-17 — afbeeldingen bij nieuwsberichten (zoals smvintra)
-- Voor: Zoetermeer én Culemborg (eerst lokaal in MAMP, daarna Versio).
--       Dezelfde migratie voor beide databases.
-- Hoort bij git-branch nieuws-fotos (alle vier de sites).
--
-- Uitvoeren in phpMyAdmin: kies de database, tab "SQL", plak dit
-- bestand en klik op "Start". Maak vooraf een export/back-up.
--
-- Wat er gebeurt:
--  1. Nieuwe tabel newsitem_pic: één regel per afbeelding per bericht,
--     met breedte (%), positie (l/r) en marge = ruimte boven de
--     afbeelding in regelhoogtes.
--  2. De bestaande afbeeldingen uit picfile1, picfile2 en picfile3 worden
--     overgezet. picfile1 krijgt breedte 100% en links, zoals de homepage
--     die nu toont. picfile2/3 werden tot nu toe op de homepage NIET
--     getoond; na de overzetting wel (50%, rechts, 1 regel ruimte).
--     Controleer dat vooraf met de SELECT hieronder.
--  3. De oude kolommen picfile1..4 blijven staan (worden niet meer
--     gebruikt). Weghalen kan later in een aparte migratie.
-- ==================================================================

-- Vooraf bekijken (los uitvoeren): welke berichten hebben meer dan één plaatje?
-- SELECT id, titel, picfile1, picfile2, picfile3, picfile4
--   FROM newsitem
--  WHERE delind = 'n'
--    AND (IFNULL(picfile2,'') <> '' OR IFNULL(picfile3,'') <> '' OR IFNULL(picfile4,'') <> '');

CREATE TABLE IF NOT EXISTS `newsitem_pic` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `newsitem_id` int(11) NOT NULL,
  `volgorde` tinyint(3) UNSIGNED NOT NULL DEFAULT 1,
  `picfile` varchar(300) DEFAULT NULL,                 -- bestandsnaam in img/
  `width` tinyint(3) UNSIGNED NOT NULL DEFAULT 50,     -- breedte in %
  `positie` char(1) NOT NULL DEFAULT 'r',              -- 'l' = links, 'r' = rechts
  `marge` decimal(3,1) UNSIGNED NOT NULL DEFAULT 1.0,  -- ruimte erboven, in regels
  PRIMARY KEY (`id`),
  KEY `idx_newsitem_pic_newsitem_id` (`newsitem_id`),
  CONSTRAINT `fk_newsitem_pic_newsitem` FOREIGN KEY (`newsitem_id`)
    REFERENCES `newsitem` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Overzetten (alleen berichten die nog geen regels in newsitem_pic hebben,
-- zodat dit bestand per ongeluk twee keer draaien geen dubbele plaatjes geeft)
INSERT INTO newsitem_pic (newsitem_id, volgorde, picfile, width, positie, marge)
SELECT id, 1, TRIM(picfile1), 100, 'l', 0
  FROM newsitem
 WHERE IFNULL(TRIM(picfile1),'') <> ''
   AND id NOT IN (SELECT newsitem_id FROM newsitem_pic);

INSERT INTO newsitem_pic (newsitem_id, volgorde, picfile, width, positie, marge)
SELECT id, 2, TRIM(picfile2), 50, 'r', 1
  FROM newsitem
 WHERE IFNULL(TRIM(picfile2),'') <> ''
   AND id NOT IN (SELECT newsitem_id FROM newsitem_pic WHERE volgorde >= 2);

INSERT INTO newsitem_pic (newsitem_id, volgorde, picfile, width, positie, marge)
SELECT id, 3, TRIM(picfile3), 50, 'r', 1
  FROM newsitem
 WHERE IFNULL(TRIM(picfile3),'') <> ''
   AND id NOT IN (SELECT newsitem_id FROM newsitem_pic WHERE volgorde >= 3);
