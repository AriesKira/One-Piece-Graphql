-- ==============================================================================
-- SCRIPT D'AJOUT DES RELATIONS ENTRE PERSONNAGES ONE PIECE
-- Ce script ajoute des relations entre les personnages existants
-- ==============================================================================

-- Extensions nécessaires
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- ============================================================================
-- INSERTION DES RELATIONS ENTRE PERSONNAGES
-- ============================================================================

-- Relations des Chapeaux de Paille
WITH luffy AS (SELECT id FROM "Character" WHERE "Name" = 'Monkey D.' AND "LastName" = 'Luffy' LIMIT 1),
     zoro AS (SELECT id FROM "Character" WHERE "Name" = 'Roronoa' AND "LastName" = 'Zoro' LIMIT 1),
     nami AS (SELECT id FROM "Character" WHERE "Name" = 'Nami' AND "LastName" = '' LIMIT 1),
     usopp AS (SELECT id FROM "Character" WHERE "Name" = 'Usopp' AND "LastName" = '' LIMIT 1),
     sanji AS (SELECT id FROM "Character" WHERE "Name" = 'Sanji' AND "LastName" = 'Vinsmoke' LIMIT 1),
     chopper AS (SELECT id FROM "Character" WHERE "Name" = 'Tony Tony' AND "LastName" = 'Chopper' LIMIT 1),
     robin AS (SELECT id FROM "Character" WHERE "Name" = 'Nico' AND "LastName" = 'Robin' LIMIT 1),
     franky AS (SELECT id FROM "Character" WHERE "Name" = 'Franky' AND "LastName" = '' LIMIT 1),
     brook AS (SELECT id FROM "Character" WHERE "Name" = 'Brook' AND "LastName" = '' LIMIT 1),
     jinbe AS (SELECT id FROM "Character" WHERE "Name" = 'Jinbe' AND "LastName" = '' LIMIT 1)

-- Relations d'équipage Chapeau de Paille (FRIEND)
INSERT INTO "CharacterRelation" (id, "characterAId", "characterBId", "CreatedAt")
SELECT uuid_generate_v4(), chars.char_a, chars.char_b, NOW()
FROM (VALUES 
    -- Luffy avec tous les autres membres
    ((SELECT id FROM luffy), (SELECT id FROM zoro)),
    ((SELECT id FROM luffy), (SELECT id FROM nami)),
    ((SELECT id FROM luffy), (SELECT id FROM usopp)),
    ((SELECT id FROM luffy), (SELECT id FROM sanji)),
    ((SELECT id FROM luffy), (SELECT id FROM chopper)),
    ((SELECT id FROM luffy), (SELECT id FROM robin)),
    ((SELECT id FROM luffy), (SELECT id FROM franky)),
    ((SELECT id FROM luffy), (SELECT id FROM brook)),
    ((SELECT id FROM luffy), (SELECT id FROM jinbe)),
    
    -- Zoro avec les autres (éviter les doublons)
    ((SELECT id FROM zoro), (SELECT id FROM nami)),
    ((SELECT id FROM zoro), (SELECT id FROM usopp)),
    ((SELECT id FROM zoro), (SELECT id FROM sanji)),
    ((SELECT id FROM zoro), (SELECT id FROM chopper)),
    ((SELECT id FROM zoro), (SELECT id FROM robin)),
    ((SELECT id FROM zoro), (SELECT id FROM franky)),
    ((SELECT id FROM zoro), (SELECT id FROM brook)),
    ((SELECT id FROM zoro), (SELECT id FROM jinbe)),
    
    -- Nami avec les autres
    ((SELECT id FROM nami), (SELECT id FROM usopp)),
    ((SELECT id FROM nami), (SELECT id FROM sanji)),
    ((SELECT id FROM nami), (SELECT id FROM chopper)),
    ((SELECT id FROM nami), (SELECT id FROM robin)),
    ((SELECT id FROM nami), (SELECT id FROM franky)),
    ((SELECT id FROM nami), (SELECT id FROM brook)),
    ((SELECT id FROM nami), (SELECT id FROM jinbe)),
    
    -- Usopp avec les autres
    ((SELECT id FROM usopp), (SELECT id FROM sanji)),
    ((SELECT id FROM usopp), (SELECT id FROM chopper)),
    ((SELECT id FROM usopp), (SELECT id FROM robin)),
    ((SELECT id FROM usopp), (SELECT id FROM franky)),
    ((SELECT id FROM usopp), (SELECT id FROM brook)),
    ((SELECT id FROM usopp), (SELECT id FROM jinbe)),
    
    -- Sanji avec les autres
    ((SELECT id FROM sanji), (SELECT id FROM chopper)),
    ((SELECT id FROM sanji), (SELECT id FROM robin)),
    ((SELECT id FROM sanji), (SELECT id FROM franky)),
    ((SELECT id FROM sanji), (SELECT id FROM brook)),
    ((SELECT id FROM sanji), (SELECT id FROM jinbe)),
    
    -- Chopper avec les autres
    ((SELECT id FROM chopper), (SELECT id FROM robin)),
    ((SELECT id FROM chopper), (SELECT id FROM franky)),
    ((SELECT id FROM chopper), (SELECT id FROM brook)),
    ((SELECT id FROM chopper), (SELECT id FROM jinbe)),
    
    -- Robin avec les autres
    ((SELECT id FROM robin), (SELECT id FROM franky)),
    ((SELECT id FROM robin), (SELECT id FROM brook)),
    ((SELECT id FROM robin), (SELECT id FROM jinbe)),
    
    -- Franky avec les autres
    ((SELECT id FROM franky), (SELECT id FROM brook)),
    ((SELECT id FROM franky), (SELECT id FROM jinbe)),
    
    -- Brook avec Jinbe
    ((SELECT id FROM brook), (SELECT id FROM jinbe))
) AS chars(char_a, char_b)
WHERE chars.char_a IS NOT NULL AND chars.char_b IS NOT NULL;

-- ============================================================================
-- RELATIONS FAMILIALES
-- ============================================================================

-- Relations familiales Monkey D.
WITH luffy AS (SELECT id FROM "Character" WHERE "Name" = 'Monkey D.' AND "LastName" = 'Luffy' LIMIT 1),
     garp AS (SELECT id FROM "Character" WHERE "Name" = 'Monkey D.' AND "LastName" = 'Garp' LIMIT 1),
     dragon AS (SELECT id FROM "Character" WHERE "Name" = 'Monkey D.' AND "LastName" = 'Dragon' LIMIT 1),
     ace AS (SELECT id FROM "Character" WHERE "Name" = 'Portgas D.' AND "LastName" = 'Ace' LIMIT 1),
     sabo AS (SELECT id FROM "Character" WHERE "Name" = 'Sabo' AND "LastName" = '' LIMIT 1)

INSERT INTO "CharacterRelation" (id, "characterAId", "characterBId", "CreatedAt")
SELECT uuid_generate_v4(), chars.char_a, chars.char_b, NOW()
FROM (VALUES 
    -- Relations familiales Monkey D.
    ((SELECT id FROM luffy), (SELECT id FROM garp)),
    ((SELECT id FROM luffy), (SELECT id FROM dragon)),
    ((SELECT id FROM garp), (SELECT id FROM dragon)),
    
    -- Frères adoptifs
    ((SELECT id FROM luffy), (SELECT id FROM ace)),
    ((SELECT id FROM luffy), (SELECT id FROM sabo)),
    ((SELECT id FROM ace), (SELECT id FROM sabo))
) AS chars(char_a, char_b)
WHERE chars.char_a IS NOT NULL AND chars.char_b IS NOT NULL;

-- ============================================================================
-- RELATIONS RIVALES
-- ============================================================================

-- Rivalités importantes
WITH luffy AS (SELECT id FROM "Character" WHERE "Name" = 'Monkey D.' AND "LastName" = 'Luffy' LIMIT 1),
     blackbeard AS (SELECT id FROM "Character" WHERE "Name" = 'Marshall D.' AND "LastName" = 'Teach' LIMIT 1),
     kaido AS (SELECT id FROM "Character" WHERE "Name" = 'Kaido' AND "LastName" = '' LIMIT 1),
     bigmom AS (SELECT id FROM "Character" WHERE "Name" = 'Charlotte' AND "LastName" = 'Linlin' LIMIT 1),
     doflamingo AS (SELECT id FROM "Character" WHERE "Name" = 'Donquixote' AND "LastName" = 'Doflamingo' LIMIT 1),
     crocodile AS (SELECT id FROM "Character" WHERE "Name" = 'Sir' AND "LastName" = 'Crocodile' LIMIT 1),
     enel AS (SELECT id FROM "Character" WHERE "Name" = 'Enel' AND "LastName" = '' LIMIT 1),
     zoro AS (SELECT id FROM "Character" WHERE "Name" = 'Roronoa' AND "LastName" = 'Zoro' LIMIT 1),
     mihawk AS (SELECT id FROM "Character" WHERE "Name" = 'Dracule' AND "LastName" = 'Mihawk' LIMIT 1),
     sanji AS (SELECT id FROM "Character" WHERE "Name" = 'Sanji' AND "LastName" = 'Vinsmoke' LIMIT 1),
     akainu AS (SELECT id FROM "Character" WHERE "Name" = 'Sakazuki' AND "LastName" = '' LIMIT 1)

INSERT INTO "CharacterRelation" (id, "characterAId", "characterBId", "CreatedAt")
SELECT uuid_generate_v4(), chars.char_a, chars.char_b, NOW()
FROM (VALUES 
    -- Rivalités avec Luffy
    ((SELECT id FROM luffy), (SELECT id FROM blackbeard)),
    ((SELECT id FROM luffy), (SELECT id FROM kaido)),
    ((SELECT id FROM luffy), (SELECT id FROM bigmom)),
    ((SELECT id FROM luffy), (SELECT id FROM doflamingo)),
    ((SELECT id FROM luffy), (SELECT id FROM crocodile)),
    ((SELECT id FROM luffy), (SELECT id FROM enel)),
    ((SELECT id FROM luffy), (SELECT id FROM akainu)),
    
    -- Rivalité Zoro vs Mihawk
    ((SELECT id FROM zoro), (SELECT id FROM mihawk)),
    
    -- Rivalités entre Sanji et Zoro
    ((SELECT id FROM sanji), (SELECT id FROM zoro))
) AS chars(char_a, char_b)
WHERE chars.char_a IS NOT NULL AND chars.char_b IS NOT NULL;

-- ============================================================================
-- RELATIONS MENTOR/ÉLÈVE
-- ============================================================================

WITH garp AS (SELECT id FROM "Character" WHERE "Name" = 'Monkey D.' AND "LastName" = 'Garp' LIMIT 1),
     luffy AS (SELECT id FROM "Character" WHERE "Name" = 'Monkey D.' AND "LastName" = 'Luffy' LIMIT 1),
     shanks AS (SELECT id FROM "Character" WHERE "Name" = 'Shanks' AND "LastName" = '' LIMIT 1),
     mihawk AS (SELECT id FROM "Character" WHERE "Name" = 'Dracule' AND "LastName" = 'Mihawk' LIMIT 1),
     zoro AS (SELECT id FROM "Character" WHERE "Name" = 'Roronoa' AND "LastName" = 'Zoro' LIMIT 1),
     whitebeard AS (SELECT id FROM "Character" WHERE "Name" = 'Edward' AND "LastName" = 'Newgate' LIMIT 1),
     ace AS (SELECT id FROM "Character" WHERE "Name" = 'Portgas D.' AND "LastName" = 'Ace' LIMIT 1),
     dragon AS (SELECT id FROM "Character" WHERE "Name" = 'Monkey D.' AND "LastName" = 'Dragon' LIMIT 1),
     sabo AS (SELECT id FROM "Character" WHERE "Name" = 'Sabo' AND "LastName" = '' LIMIT 1)

INSERT INTO "CharacterRelation" (id, "characterAId", "characterBId", "CreatedAt")
SELECT uuid_generate_v4(), chars.char_a, chars.char_b, NOW()
FROM (VALUES 
    -- Relations mentor/élève
    ((SELECT id FROM garp), (SELECT id FROM luffy)),
    ((SELECT id FROM shanks), (SELECT id FROM luffy)),
    ((SELECT id FROM mihawk), (SELECT id FROM zoro)),
    ((SELECT id FROM whitebeard), (SELECT id FROM ace)),
    ((SELECT id FROM dragon), (SELECT id FROM sabo))
) AS chars(char_a, char_b)
WHERE chars.char_a IS NOT NULL AND chars.char_b IS NOT NULL;

-- ============================================================================
-- AJOUT DE L'HISTORIQUE DES RELATIONS
-- ============================================================================

-- Historique des relations d'équipage Chapeau de Paille
INSERT INTO "CharacterRelationHistory" (id, "relationId", "Type", "FromChapter", "ToChapter", "CreatedAt")
SELECT 
    uuid_generate_v4(),
    cr.id,
    'FRIEND'::"RelationshipType",
    1,
    NULL,
    NOW()
FROM "CharacterRelation" cr
JOIN "Character" ca ON cr."characterAId" = ca.id
JOIN "Character" cb ON cr."characterBId" = cb.id
JOIN "Crew" crew_a ON ca."crewId" = crew_a.id
JOIN "Crew" crew_b ON cb."crewId" = crew_b.id
WHERE crew_a."Name" = 'Straw Hat Pirates' 
  AND crew_b."Name" = 'Straw Hat Pirates'
  AND cr.id NOT IN (SELECT "relationId" FROM "CharacterRelationHistory");

-- Historique des relations familiales
INSERT INTO "CharacterRelationHistory" (id, "relationId", "Type", "FromChapter", "ToChapter", "CreatedAt")
SELECT 
    uuid_generate_v4(),
    cr.id,
    'FAMILY'::"RelationshipType",
    1,
    NULL,
    NOW()
FROM "CharacterRelation" cr
JOIN "Character" ca ON cr."characterAId" = ca.id
JOIN "Character" cb ON cr."characterBId" = cb.id
WHERE (
    (ca."Name" = 'Monkey D.' AND ca."LastName" IN ('Luffy', 'Garp', 'Dragon')) AND
    (cb."Name" = 'Monkey D.' AND cb."LastName" IN ('Luffy', 'Garp', 'Dragon'))
) OR (
    (ca."Name" IN ('Monkey D.', 'Portgas D.', 'Sabo') AND ca."LastName" IN ('Luffy', 'Ace', '')) AND
    (cb."Name" IN ('Monkey D.', 'Portgas D.', 'Sabo') AND cb."LastName" IN ('Luffy', 'Ace', ''))
)
AND cr.id NOT IN (SELECT "relationId" FROM "CharacterRelationHistory");

-- Historique des relations rivales
INSERT INTO "CharacterRelationHistory" (id, "relationId", "Type", "FromChapter", "ToChapter", "CreatedAt")
SELECT 
    uuid_generate_v4(),
    cr.id,
    'RIVAL'::"RelationshipType",
    1,
    NULL,
    NOW()
FROM "CharacterRelation" cr
JOIN "Character" ca ON cr."characterAId" = ca.id
JOIN "Character" cb ON cr."characterBId" = cb.id
WHERE (
    (ca."Name" = 'Monkey D.' AND ca."LastName" = 'Luffy') AND
    cb."Name" IN ('Marshall D.', 'Kaido', 'Charlotte', 'Donquixote', 'Sir', 'Enel', 'Sakazuki')
) OR (
    (ca."Name" = 'Roronoa' AND ca."LastName" = 'Zoro') AND
    (cb."Name" = 'Dracule' AND cb."LastName" = 'Mihawk')
) OR (
    (ca."Name" = 'Sanji' AND ca."LastName" = 'Vinsmoke') AND
    (cb."Name" = 'Roronoa' AND cb."LastName" = 'Zoro')
)
AND cr.id NOT IN (SELECT "relationId" FROM "CharacterRelationHistory");

-- Historique des relations mentor/élève
INSERT INTO "CharacterRelationHistory" (id, "relationId", "Type", "FromChapter", "ToChapter", "CreatedAt")
SELECT 
    uuid_generate_v4(),
    cr.id,
    'MENTOR'::"RelationshipType",
    1,
    NULL,
    NOW()
FROM "CharacterRelation" cr
JOIN "Character" ca ON cr."characterAId" = ca.id
JOIN "Character" cb ON cr."characterBId" = cb.id
WHERE (
    (ca."Name" = 'Monkey D.' AND ca."LastName" = 'Garp') AND
    (cb."Name" = 'Monkey D.' AND cb."LastName" = 'Luffy')
) OR (
    (ca."Name" = 'Shanks') AND
    (cb."Name" = 'Monkey D.' AND cb."LastName" = 'Luffy')
) OR (
    (ca."Name" = 'Dracule' AND ca."LastName" = 'Mihawk') AND
    (cb."Name" = 'Roronoa' AND cb."LastName" = 'Zoro')
) OR (
    (ca."Name" = 'Edward' AND ca."LastName" = 'Newgate') AND
    (cb."Name" = 'Portgas D.' AND cb."LastName" = 'Ace')
) OR (
    (ca."Name" = 'Monkey D.' AND ca."LastName" = 'Dragon') AND
    (cb."Name" = 'Sabo')
)
AND cr.id NOT IN (SELECT "relationId" FROM "CharacterRelationHistory");

-- ============================================================================
-- STATISTIQUES DES RELATIONS
-- ============================================================================

-- Affichage des statistiques des relations créées
\echo '======================================================='
\echo 'STATISTIQUES DES RELATIONS ENTRE PERSONNAGES'
\echo '======================================================='

\echo 'Nombre total de relations créées :'
SELECT COUNT(*) FROM "CharacterRelation";

\echo ''
\echo 'Nombre d''historiques de relations créés :'
SELECT COUNT(*) FROM "CharacterRelationHistory";

\echo ''
\echo 'Répartition par type de relation :'
SELECT "Type", COUNT(*) as "Nombre"
FROM "CharacterRelationHistory"
GROUP BY "Type"
ORDER BY COUNT(*) DESC;

\echo ''
\echo 'Relations des personnages principaux :'
SELECT 
    ca."Name" || ' ' || ca."LastName" AS "Personnage A",
    cb."Name" || ' ' || cb."LastName" AS "Personnage B",
    crh."Type" AS "Type de relation"
FROM "CharacterRelation" cr
JOIN "Character" ca ON cr."characterAId" = ca.id
JOIN "Character" cb ON cr."characterBId" = cb.id
JOIN "CharacterRelationHistory" crh ON cr.id = crh."relationId"
WHERE ca."Name" = 'Monkey D.' AND ca."LastName" = 'Luffy'
ORDER BY crh."Type";

\echo ''
\echo '======================================================='
\echo 'RELATIONS ENTRE PERSONNAGES AJOUTÉES AVEC SUCCÈS !'
\echo '======================================================='