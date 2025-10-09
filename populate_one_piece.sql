-- ==============================================================================
-- SCRIPT DE POPULATION DE LA BASE ONE PIECE (VERSION CORRIGÉE)
-- Il utilise des indexes uniques pour éviter les doublons et respecte l'ordre d'insertion.
-- ==============================================================================

-- Extensions nécessaires
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Nettoyage des données (pour tests)
DELETE FROM "CharacterRelationHistory";
DELETE FROM "CharacterRelation";  
DELETE FROM "CharacterAbilityHistory";
DELETE FROM "CharacterHistory";
DELETE FROM "Character";
DELETE FROM "Boat";
DELETE FROM "Weapon";
DELETE FROM "DevilFruit";
DELETE FROM "Ability";
DELETE FROM "Crew";
DELETE FROM "Island";
DELETE FROM "Country";
DELETE FROM "Arc";
DELETE FROM "Saga";
DELETE FROM "Location";

-- Indexes uniques pour permettre l'idempotence (créés si absents)
CREATE UNIQUE INDEX IF NOT EXISTS ux_saga_name ON "Saga" ("Name");
CREATE UNIQUE INDEX IF NOT EXISTS ux_arc_name ON "Arc" ("Name");
CREATE UNIQUE INDEX IF NOT EXISTS ux_location_region ON "Location" ("Region");
CREATE UNIQUE INDEX IF NOT EXISTS ux_island_name ON "Island" ("Name");
CREATE UNIQUE INDEX IF NOT EXISTS ux_crew_name ON "Crew" ("Name");
CREATE UNIQUE INDEX IF NOT EXISTS ux_character_name_ln ON "Character" ("Name", "LastName");
CREATE UNIQUE INDEX IF NOT EXISTS ux_devilfruit_name ON "DevilFruit" ("Name");
CREATE UNIQUE INDEX IF NOT EXISTS ux_weapon_name ON "Weapon" ("Name");
CREATE UNIQUE INDEX IF NOT EXISTS ux_boat_name ON "Boat" ("Name");

-- ============================================================================
-- ÉTAPE 1 : INSERTION DES ENTITÉS PARENTES (sans dépendances)
-- ============================================================================

-- Insert Sagas
INSERT INTO "Saga" (id, "Name") VALUES
 (uuid_generate_v4(), 'East Blue Saga'),
 (uuid_generate_v4(), 'Alabasta Saga'),
 (uuid_generate_v4(), 'Sky Island Saga'),
 (uuid_generate_v4(), 'Water 7 Saga'),
 (uuid_generate_v4(), 'Thriller Bark Saga'),
 (uuid_generate_v4(), 'Summit War Saga'),
 (uuid_generate_v4(), 'Fish-Man Island Saga'),
 (uuid_generate_v4(), 'Dressrosa Saga'),
 (uuid_generate_v4(), 'Whole Cake Island Saga'),
 (uuid_generate_v4(), 'Wano Country Saga'),
 (uuid_generate_v4(), 'Final Saga');

-- Insert Locations
INSERT INTO "Location" (id, "Region") VALUES
 (uuid_generate_v4(), 'EAST_BLUE'),
 (uuid_generate_v4(), 'GRAND_LINE'),
 (uuid_generate_v4(), 'NEW_WORLD');

-- Insert Crews
INSERT INTO "Crew" (id, "Name", "Status") VALUES
 (uuid_generate_v4(), 'Straw Hat Pirates', 'ACTIVE'),
 (uuid_generate_v4(), 'Red Hair Pirates', 'ACTIVE'),
 (uuid_generate_v4(), 'Whitebeard Pirates', 'DISSOLVED'),
 (uuid_generate_v4(), 'Big Mom Pirates', 'ACTIVE'),
 (uuid_generate_v4(), 'Beast Pirates', 'DISSOLVED'),
 (uuid_generate_v4(), 'Blackbeard Pirates', 'ACTIVE'),
 (uuid_generate_v4(), 'Heart Pirates', 'ACTIVE'),
 (uuid_generate_v4(), 'Kid Pirates', 'ACTIVE'),
 (uuid_generate_v4(), 'Marines', 'ACTIVE'),
 (uuid_generate_v4(), 'Revolutionary Army', 'ACTIVE'),
 (uuid_generate_v4(), 'Kuja Pirates', 'ACTIVE'),
 (uuid_generate_v4(), 'Donquixote Pirates', 'DISSOLVED');

-- Insert Abilities
INSERT INTO "Ability" (id, "Hakis") VALUES
 (uuid_generate_v4(), ARRAY['OBSERVATION', 'ARMAMENT', 'CONQUEROR']::"Haki"[]),
 (uuid_generate_v4(), ARRAY['OBSERVATION', 'ARMAMENT', 'CONQUEROR']::"Haki"[]),
 (uuid_generate_v4(), ARRAY['OBSERVATION', 'ARMAMENT']::"Haki"[]),
 (uuid_generate_v4(), ARRAY[]::"Haki"[]),
 (uuid_generate_v4(), ARRAY['OBSERVATION']::"Haki"[]),
 (uuid_generate_v4(), ARRAY[]::"Haki"[]),
 (uuid_generate_v4(), ARRAY[]::"Haki"[]),
 (uuid_generate_v4(), ARRAY[]::"Haki"[]),
 (uuid_generate_v4(), ARRAY[]::"Haki"[]),
 (uuid_generate_v4(), ARRAY['OBSERVATION', 'ARMAMENT']::"Haki"[]);

-- ============================================================================
-- ÉTAPE 2 : INSERTION DES ENTITÉS AVEC DÉPENDANCES SIMPLES
-- ============================================================================

-- Insert Devil Fruits
INSERT INTO "DevilFruit" (id, "Name", "Type", "Description", "Awakened") VALUES
 (uuid_generate_v4(), 'Gomu Gomu no Mi', 'PARAMECIA', 'Grants the user a rubber-like body', true),
 (uuid_generate_v4(), 'Hito Hito no Mi', 'ZOAN', 'Allows the user to transform into a human hybrid and full human form', false),
 (uuid_generate_v4(), 'Yomi Yomi no Mi', 'PARAMECIA', 'Allows the user to return to life after death once', false);

-- Insert Weapons
INSERT INTO "Weapon" (id, "Name", "Type", "Description") VALUES
 (uuid_generate_v4(), 'Wado Ichimonji', 'SWORD', 'One of the 21 Great Grade Swords'),
 (uuid_generate_v4(), 'Sandai Kitetsu', 'SWORD', 'One of the Grade Swords, known for being cursed'),
 (uuid_generate_v4(), 'Yubashiri', 'SWORD', 'One of the 50 Skillful Grade Swords'),
 (uuid_generate_v4(), 'Clima-Tact', 'STAFF', 'Weather-manipulating weapon created by Usopp'),
 (uuid_generate_v4(), 'Kabuto', 'GUN', 'Usopps slingshot that uses various ammunition types'),
 (uuid_generate_v4(), 'Soul Solid', 'SWORD', 'Brook''s sword that can channel the cold of the underworld');

-- Insert Islands
WITH location_ids AS (
    SELECT 
        (SELECT id FROM "Location" WHERE "Region" = 'EAST_BLUE' LIMIT 1) as east_blue,
        (SELECT id FROM "Location" WHERE "Region" = 'GRAND_LINE' LIMIT 1) as grand_line,
        (SELECT id FROM "Location" WHERE "Region" = 'NEW_WORLD' LIMIT 1) as new_world
)
INSERT INTO "Island" (id, "Name", "Climat", "IsPopulated", "locationId")
SELECT 
    uuid_generate_v4(),
    island_data.name,
    island_data.climat,
    island_data.is_populated,
    CASE 
        WHEN island_data.region = 'EAST_BLUE' THEN (SELECT east_blue FROM location_ids)
        WHEN island_data.region = 'GRAND_LINE' THEN (SELECT grand_line FROM location_ids)
        WHEN island_data.region = 'NEW_WORLD' THEN (SELECT new_world FROM location_ids)
    END
FROM (VALUES 
    ('Dawn Island', ARRAY['TEMPERATE']::"Climat"[], true, 'EAST_BLUE'),
    ('Syrup Village', ARRAY['TEMPERATE']::"Climat"[], true, 'EAST_BLUE'),
    ('Cocoyasi Village', ARRAY['TROPICAL']::"Climat"[], true, 'EAST_BLUE'),
    ('Loguetown', ARRAY['TEMPERATE']::"Climat"[], true, 'EAST_BLUE'),
    ('Reverse Mountain', ARRAY['MOUNTAIN']::"Climat"[], false, 'GRAND_LINE'),
    ('Whiskey Peak', ARRAY['DESERT']::"Climat"[], true, 'GRAND_LINE'),
    ('Drum Island', ARRAY['ARCTIC']::"Climat"[], true, 'GRAND_LINE'),
    ('Alabasta', ARRAY['DESERT']::"Climat"[], true, 'GRAND_LINE'),
    ('Jaya', ARRAY['TROPICAL']::"Climat"[], true, 'GRAND_LINE'),
    ('Skypiea', ARRAY['TEMPERATE']::"Climat"[], true, 'GRAND_LINE'),
    ('Water 7', ARRAY['TEMPERATE']::"Climat"[], true, 'GRAND_LINE'),
    ('Enies Lobby', ARRAY['TEMPERATE']::"Climat"[], true, 'GRAND_LINE'),
    ('Thriller Bark', ARRAY['TEMPERATE']::"Climat"[], false, 'GRAND_LINE'),
    ('Sabaody Archipelago', ARRAY['TROPICAL']::"Climat"[], true, 'GRAND_LINE'),
    ('Amazon Lily', ARRAY['TROPICAL']::"Climat"[], true, 'GRAND_LINE'),
    ('Impel Down', ARRAY['TEMPERATE']::"Climat"[], true, 'GRAND_LINE'),
    ('Marineford', ARRAY['TEMPERATE']::"Climat"[], true, 'GRAND_LINE'),
    ('Fish-Man Island', ARRAY['TROPICAL']::"Climat"[], true, 'GRAND_LINE'),
    ('Punk Hazard', ARRAY['VOLCANIC']::"Climat"[], false, 'NEW_WORLD'),
    ('Dressrosa', ARRAY['TEMPERATE']::"Climat"[], true, 'NEW_WORLD'),
    ('Zou', ARRAY['TEMPERATE']::"Climat"[], true, 'NEW_WORLD'),
    ('Whole Cake Island', ARRAY['TEMPERATE']::"Climat"[], true, 'NEW_WORLD'),
    ('Wano Country', ARRAY['TEMPERATE']::"Climat"[], true, 'NEW_WORLD'),
    ('Egghead', ARRAY['TEMPERATE']::"Climat"[], true, 'NEW_WORLD'),
    ('Ohara', ARRAY['TEMPERATE']::"Climat"[], false, 'GRAND_LINE'),
    ('Baratie', ARRAY['TEMPERATE']::"Climat"[], true, 'EAST_BLUE')
) AS island_data(name, climat, is_populated, region);

-- Insert Arcs (dépendent des Sagas)
INSERT INTO "Arc" (id, "Name", "sagaId", "Chapters") 
SELECT 
    uuid_generate_v4(),
    arc_name,
    (SELECT id FROM "Saga" WHERE "Name" = 'East Blue Saga' LIMIT 1),
    chapters
FROM (VALUES 
    ('Romance Dawn', ARRAY[1, 7]),
    ('Orange Town', ARRAY[8, 21]),
    ('Syrup Village', ARRAY[23, 41]),
    ('Baratie', ARRAY[42, 68]),
    ('Arlong Park', ARRAY[69, 95]),
    ('Loguetown', ARRAY[96, 100])
) AS arcs(arc_name, chapters);

-- Link Devil Fruits to Abilities
UPDATE "DevilFruit" 
SET "abilityId" = (SELECT id FROM "Ability" LIMIT 1 OFFSET 0) 
WHERE "Name" = 'Gomu Gomu no Mi';

UPDATE "DevilFruit" 
SET "abilityId" = (SELECT id FROM "Ability" LIMIT 1 OFFSET 5) 
WHERE "Name" = 'Hito Hito no Mi';

UPDATE "DevilFruit" 
SET "abilityId" = (SELECT id FROM "Ability" LIMIT 1 OFFSET 8) 
WHERE "Name" = 'Yomi Yomi no Mi';

-- ============================================================================
-- ÉTAPE 3 : INSERTION DES PERSONNAGES (Straw Hat Pirates)
-- ============================================================================

WITH crew_id AS (SELECT id FROM "Crew" WHERE "Name" = 'Straw Hat Pirates' LIMIT 1),
location_id AS (SELECT id FROM "Location" WHERE "Region" = 'EAST_BLUE' LIMIT 1),
ability_ids AS (
    SELECT 
        (SELECT id FROM "Ability" LIMIT 1 OFFSET 0) as luffy,
        (SELECT id FROM "Ability" LIMIT 1 OFFSET 1) as zoro,
        (SELECT id FROM "Ability" LIMIT 1 OFFSET 2) as sanji,
        (SELECT id FROM "Ability" LIMIT 1 OFFSET 3) as nami,
        (SELECT id FROM "Ability" LIMIT 1 OFFSET 4) as usopp,
        (SELECT id FROM "Ability" LIMIT 1 OFFSET 5) as chopper,
        (SELECT id FROM "Ability" LIMIT 1 OFFSET 6) as robin,
        (SELECT id FROM "Ability" LIMIT 1 OFFSET 7) as franky,
        (SELECT id FROM "Ability" LIMIT 1 OFFSET 8) as brook,
        (SELECT id FROM "Ability" LIMIT 1 OFFSET 9) as jinbe
)
INSERT INTO "Character" (id, "Name", "LastName", "Birthday", "Description", "Bounty", "Race", "Faction", "abilityId", "crewId", "Role", "Status", "locationId")
SELECT 
    uuid_generate_v4(),
    character_data.first_name,
    character_data.last_name,
    character_data.birthday::date,
    character_data.description,
    character_data.bounty,
    character_data.race::"Race",
    character_data.faction::"Faction",
    CASE character_data.first_name
        WHEN 'Monkey D.' THEN (SELECT luffy FROM ability_ids)
        WHEN 'Roronoa' THEN (SELECT zoro FROM ability_ids)
        WHEN 'Sanji' THEN (SELECT sanji FROM ability_ids)
        WHEN 'Nami' THEN (SELECT nami FROM ability_ids)
        WHEN 'Usopp' THEN (SELECT usopp FROM ability_ids)
        WHEN 'Tony Tony' THEN (SELECT chopper FROM ability_ids)
        WHEN 'Nico' THEN (SELECT robin FROM ability_ids)
        WHEN 'Franky' THEN (SELECT franky FROM ability_ids)
        WHEN 'Brook' THEN (SELECT brook FROM ability_ids)
        WHEN 'Jinbe' THEN (SELECT jinbe FROM ability_ids)
    END,
    (SELECT id FROM crew_id),
    character_data.role::"Role",
    character_data.status::"Status",
    (SELECT id FROM location_id)
FROM (VALUES 
    ('Monkey D.', 'Luffy', '1996-05-05', 'Captain of the Straw Hat Pirates and user of Gomu Gomu no Mi', '3000000000', 'HUMAN', 'PIRATE', 'CAPTAIN', 'ALIVE'),
    ('Roronoa', 'Zoro', '1995-11-11', 'Swordsman and combatant of the Straw Hat Pirates', '1111000000', 'HUMAN', 'PIRATE', 'SWORDSMAN', 'ALIVE'),
    ('Nami', '', '1996-07-03', 'Navigator of the Straw Hat Pirates', '366000000', 'HUMAN', 'PIRATE', 'NAVIGATOR', 'ALIVE'),
    ('Usopp', '', '1997-04-01', 'Sniper of the Straw Hat Pirates', '500000000', 'HUMAN', 'PIRATE', 'SNIPER', 'ALIVE'),
    ('Sanji', 'Vinsmoke', '1995-03-02', 'Cook of the Straw Hat Pirates', '1032000000', 'HUMAN', 'PIRATE', 'COOK', 'ALIVE'),
    ('Tony Tony', 'Chopper', '1999-12-24', 'Doctor of the Straw Hat Pirates and user of Hito Hito no Mi', '1000', 'HUMAN', 'PIRATE', 'DOCTOR', 'ALIVE'),
    ('Nico', 'Robin', '1986-02-06', 'Archaeologist of the Straw Hat Pirates', '930000000', 'HUMAN', 'PIRATE', 'OTHER', 'ALIVE'),
    ('Franky', '', '1980-03-09', 'Shipwright of the Straw Hat Pirates', '394000000', 'CYBORG', 'PIRATE', 'OTHER', 'ALIVE'),
    ('Brook', '', '1982-04-03', 'Musician of the Straw Hat Pirates and user of Yomi Yomi no Mi', '383000000', 'HUMAN', 'PIRATE', 'OTHER', 'ALIVE'),
    ('Jinbe', '', '1971-04-02', 'Helmsman of the Straw Hat Pirates', '1100000000', 'FISHMAN', 'PIRATE', 'OTHER', 'ALIVE')
) AS character_data(first_name, last_name, birthday, description, bounty, race, faction, role, status);

-- ============================================================================
-- ÉTAPE 4 : INSERTION DES BATEAUX
-- ============================================================================

INSERT INTO "Boat" (id, "Name", "Status", "crewId")
SELECT 
    uuid_generate_v4(),
    boat_data.name,
    boat_data.status::"BoatStatus",
    (SELECT id FROM "Crew" WHERE "Name" = 'Straw Hat Pirates' LIMIT 1)
FROM (VALUES 
    ('Going Merry', 'DESTROYED'),
    ('Thousand Sunny', 'SAILING')
) AS boat_data(name, status);

-- ============================================================================
-- ÉTAPE 5 : PERSONNAGES MAJEURS AVEC FRUITS DU DÉMON
-- ============================================================================

-- Portgas D. Ace (Mera Mera no Mi)
WITH ability_ins AS (
    INSERT INTO "Ability" (id, "Hakis") VALUES (uuid_generate_v4(), ARRAY['OBSERVATION','ARMAMENT']::"Haki"[]) RETURNING id
), devil AS (
    INSERT INTO "DevilFruit" (id, "Name", "Type", "Description", "Awakened", "abilityId")
    SELECT uuid_generate_v4(), 'Mera Mera no Mi', 'LOGIA', 'Flame-Flame Fruit granting fire powers', false, ability_ins.id FROM ability_ins RETURNING id
)
INSERT INTO "Character" (id, "Name", "LastName", "Birthday", "Description", "Bounty", "Race", "Faction", "abilityId", "crewId", "Role", "Status", "locationId")
SELECT uuid_generate_v4(), 'Portgas D.', 'Ace', '1997-01-01', 'Second division commander of Whitebeard Pirates, fire powers', '550000000', 'HUMAN', 'PIRATE', ability_ins.id,
             (SELECT id FROM "Crew" WHERE "Name"='Whitebeard Pirates' LIMIT 1), 'OTHER', 'DEAD', (SELECT id FROM "Location" WHERE "Region"='GRAND_LINE' LIMIT 1)
FROM ability_ins;

-- Shanks (pas de fruit)
WITH ability_ins AS (
    INSERT INTO "Ability" (id, "Hakis") VALUES (uuid_generate_v4(), ARRAY['OBSERVATION','ARMAMENT','CONQUEROR']::"Haki"[]) RETURNING id
)
INSERT INTO "Character" (id, "Name", "LastName", "Birthday", "Description", "Bounty", "Race", "Faction", "abilityId", "crewId", "Role", "Status", "locationId")
SELECT uuid_generate_v4(), 'Shanks', '', '1983-03-09', 'Captain of the Red Hair Pirates, Emperor', '4048900000', 'HUMAN', 'PIRATE', ability_ins.id,
             (SELECT id FROM "Crew" WHERE "Name"='Red Hair Pirates' LIMIT 1), 'CAPTAIN', 'ALIVE', (SELECT id FROM "Location" WHERE "Region"='NEW_WORLD' LIMIT 1)
FROM ability_ins;

-- Trafalgar D. Water Law (Ope Ope no Mi)
WITH ability_ins AS (
    INSERT INTO "Ability" (id, "Hakis") VALUES (uuid_generate_v4(), ARRAY['OBSERVATION','ARMAMENT']::"Haki"[]) RETURNING id
), devil AS (
    INSERT INTO "DevilFruit" (id, "Name", "Type", "Description", "Awakened", "abilityId")
    SELECT uuid_generate_v4(), 'Ope Ope no Mi', 'PARAMECIA', 'Operation Fruit enabling ROOM manipulation', false, ability_ins.id FROM ability_ins
)
INSERT INTO "Character" (id, "Name", "LastName", "Birthday", "Description", "Bounty", "Race", "Faction", "abilityId", "crewId", "Role", "Status", "locationId")
SELECT uuid_generate_v4(), 'Trafalgar D. Water', 'Law', '1997-10-06', 'Captain of the Heart Pirates, surgeon of death', '3000000000', 'HUMAN', 'PIRATE', ability_ins.id,
             (SELECT id FROM "Crew" WHERE "Name"='Heart Pirates' LIMIT 1), 'CAPTAIN', 'ALIVE', (SELECT id FROM "Location" WHERE "Region"='GRAND_LINE' LIMIT 1)
FROM ability_ins;

-- Marshall D. Teach (Yami Yami no Mi)
WITH ability_ins AS (
    INSERT INTO "Ability" (id, "Hakis") VALUES (uuid_generate_v4(), ARRAY['OBSERVATION','ARMAMENT']::"Haki"[]) RETURNING id
), devil AS (
    INSERT INTO "DevilFruit" (id, "Name", "Type", "Description", "Awakened", "abilityId")
    SELECT uuid_generate_v4(), 'Yami Yami no Mi', 'LOGIA', 'Darkness fruit that absorbs everything', false, ability_ins.id FROM ability_ins
)
INSERT INTO "Character" (id, "Name", "LastName", "Birthday", "Description", "Bounty", "Race", "Faction", "abilityId", "crewId", "Role", "Status", "locationId")
SELECT uuid_generate_v4(), 'Marshall D.', 'Teach', '1975-08-03', 'Captain of the Blackbeard Pirates, wielder of darkness', '3996000000', 'HUMAN', 'PIRATE', ability_ins.id,
             (SELECT id FROM "Crew" WHERE "Name"='Blackbeard Pirates' LIMIT 1), 'CAPTAIN', 'ALIVE', (SELECT id FROM "Location" WHERE "Region"='NEW_WORLD' LIMIT 1)
FROM ability_ins;

-- Boa Hancock (Mero Mero no Mi)
WITH ability_ins AS (
    INSERT INTO "Ability" (id, "Hakis") VALUES (uuid_generate_v4(), ARRAY['OBSERVATION','ARMAMENT','CONQUEROR']::"Haki"[]) RETURNING id
), devil AS (
    INSERT INTO "DevilFruit" (id, "Name", "Type", "Description", "Awakened", "abilityId")
    SELECT uuid_generate_v4(), 'Mero Mero no Mi', 'PARAMECIA', 'Love-Love fruit petrifying those charmed', false, ability_ins.id FROM ability_ins
)
INSERT INTO "Character" (id, "Name", "LastName", "Birthday", "Description", "Bounty", "Race", "Faction", "abilityId", "crewId", "Role", "Status", "locationId")
SELECT uuid_generate_v4(), 'Boa', 'Hancock', '1988-09-02', 'Snake Princess of Amazon Lily, Empress of the Kuja, Pirate Empress', '1659000000', 'HUMAN', 'PIRATE', ability_ins.id,
             (SELECT id FROM "Crew" WHERE "Name"='Kuja Pirates' LIMIT 1), 'CAPTAIN', 'ALIVE', (SELECT id FROM "Location" WHERE "Region"='GRAND_LINE' LIMIT 1)
FROM ability_ins;

-- Edward Newgate (Gura Gura no Mi)
WITH ability_ins AS (
    INSERT INTO "Ability" (id, "Hakis") VALUES (uuid_generate_v4(), ARRAY['OBSERVATION','ARMAMENT','CONQUEROR']::"Haki"[]) RETURNING id
), df AS (
    INSERT INTO "DevilFruit" (id, "Name", "Type", "Description", "Awakened", "abilityId")
    SELECT uuid_generate_v4(), 'Gura Gura no Mi', 'PARAMECIA', 'Creates quakes capable of destroying the world', true, ability_ins.id FROM ability_ins RETURNING id
)
INSERT INTO "Character" (id, "Name", "LastName", "Birthday", "Description", "Bounty", "Race", "Faction", "abilityId", "crewId", "Role", "Status", "locationId")
SELECT uuid_generate_v4(), 'Edward', 'Newgate', '1946-04-06', 'Yonko known as Whitebeard', '5046000000', 'HUMAN', 'PIRATE', ability_ins.id,
             (SELECT id FROM "Crew" WHERE "Name"='Whitebeard Pirates' LIMIT 1), 'CAPTAIN', 'DEAD', (SELECT id FROM "Location" WHERE "Region"='NEW_WORLD' LIMIT 1)
FROM ability_ins;

-- Charlotte Linlin (Soru Soru no Mi)
WITH ability_ins AS (
    INSERT INTO "Ability" (id, "Hakis") VALUES (uuid_generate_v4(), ARRAY['OBSERVATION','ARMAMENT','CONQUEROR']::"Haki"[]) RETURNING id
), df AS (
    INSERT INTO "DevilFruit" (id, "Name", "Type", "Description", "Awakened", "abilityId")
    SELECT uuid_generate_v4(), 'Soru Soru no Mi', 'PARAMECIA', 'Manipulation of souls to create Homies', true, ability_ins.id FROM ability_ins
)
INSERT INTO "Character" (id, "Name", "LastName", "Birthday", "Description", "Bounty", "Race", "Faction", "abilityId", "crewId", "Role", "Status", "locationId")
SELECT uuid_generate_v4(), 'Charlotte', 'Linlin', '1956-02-15', 'Yonko Big Mom', '4388000000', 'HUMAN', 'PIRATE', ability_ins.id,
             (SELECT id FROM "Crew" WHERE "Name"='Big Mom Pirates' LIMIT 1), 'CAPTAIN', 'ALIVE', (SELECT id FROM "Location" WHERE "Region"='NEW_WORLD' LIMIT 1)
FROM ability_ins;

-- Kaido (Uo Uo no Mi, Model: Seiryu)
WITH ability_ins AS (
    INSERT INTO "Ability" (id, "Hakis") VALUES (uuid_generate_v4(), ARRAY['OBSERVATION','ARMAMENT','CONQUEROR']::"Haki"[]) RETURNING id
), df AS (
    INSERT INTO "DevilFruit" (id, "Name", "Type", "Description", "Awakened", "abilityId")
    SELECT uuid_generate_v4(), 'Uo Uo no Mi, Model: Seiryu', 'ZOAN', 'Mythical Fish/Dragon Zoan granting dragon form', true, ability_ins.id FROM ability_ins
)
INSERT INTO "Character" (id, "Name", "LastName", "Birthday", "Description", "Bounty", "Race", "Faction", "abilityId", "crewId", "Role", "Status", "locationId")
SELECT uuid_generate_v4(), 'Kaido', '', '1955-05-01', 'Yonko, Governor-General of the Beast Pirates', '4611000000', 'HUMAN', 'PIRATE', ability_ins.id,
             (SELECT id FROM "Crew" WHERE "Name"='Beast Pirates' LIMIT 1), 'CAPTAIN', 'DEAD', (SELECT id FROM "Location" WHERE "Region"='NEW_WORLD' LIMIT 1)
FROM ability_ins;

-- Charlotte Katakuri (Mochi Mochi no Mi)
WITH ability_ins AS (
    INSERT INTO "Ability" (id, "Hakis") VALUES (uuid_generate_v4(), ARRAY['OBSERVATION','ARMAMENT']::"Haki"[]) RETURNING id
), df AS (
    INSERT INTO "DevilFruit" (id, "Name", "Type", "Description", "Awakened", "abilityId")
    SELECT uuid_generate_v4(), 'Mochi Mochi no Mi', 'PARAMECIA', 'Produces and controls mochi', true, ability_ins.id FROM ability_ins
)
INSERT INTO "Character" (id, "Name", "LastName", "Birthday", "Description", "Bounty", "Race", "Faction", "abilityId", "crewId", "Role", "Status", "locationId")
SELECT uuid_generate_v4(), 'Charlotte', 'Katakuri', '1985-11-25', 'Sweet Commander of Big Mom Pirates', '1057000000', 'HUMAN', 'PIRATE', ability_ins.id,
             (SELECT id FROM "Crew" WHERE "Name"='Big Mom Pirates' LIMIT 1), 'OTHER', 'ALIVE', (SELECT id FROM "Location" WHERE "Region"='NEW_WORLD' LIMIT 1)
FROM ability_ins;

-- Donquixote Doflamingo (Ito Ito no Mi)
WITH ability_ins AS (
    INSERT INTO "Ability" (id, "Hakis") VALUES (uuid_generate_v4(), ARRAY['OBSERVATION','ARMAMENT','CONQUEROR']::"Haki"[]) RETURNING id
), df AS (
    INSERT INTO "DevilFruit" (id, "Name", "Type", "Description", "Awakened", "abilityId")
    SELECT uuid_generate_v4(), 'Ito Ito no Mi', 'PARAMECIA', 'Strings manipulation (parasite, birdcage)', true, ability_ins.id FROM ability_ins
)
INSERT INTO "Character" (id, "Name", "LastName", "Birthday", "Description", "Bounty", "Race", "Faction", "abilityId", "crewId", "Role", "Status", "locationId")
SELECT uuid_generate_v4(), 'Donquixote', 'Doflamingo', '1975-10-23', 'Former Warlord and King of Dressrosa', '340000000', 'HUMAN', 'PIRATE', ability_ins.id,
             (SELECT id FROM "Crew" WHERE "Name"='Donquixote Pirates' LIMIT 1), 'CAPTAIN', 'ALIVE', (SELECT id FROM "Location" WHERE "Region"='NEW_WORLD' LIMIT 1)
FROM ability_ins;

-- Sir Crocodile (Suna Suna no Mi)
WITH ability_ins AS (
    INSERT INTO "Ability" (id, "Hakis") VALUES (uuid_generate_v4(), ARRAY[]::"Haki"[]) RETURNING id
), df AS (
    INSERT INTO "DevilFruit" (id, "Name", "Type", "Description", "Awakened", "abilityId")
    SELECT uuid_generate_v4(), 'Suna Suna no Mi', 'LOGIA', 'Sand control and dehydration', false, ability_ins.id FROM ability_ins
)
INSERT INTO "Character" (id, "Name", "LastName", "Birthday", "Description", "Bounty", "Race", "Faction", "abilityId", "crewId", "Role", "Status", "locationId")
SELECT uuid_generate_v4(), 'Sir', 'Crocodile', '1970-09-05', 'Former Warlord, leader of Baroque Works', '1960000000', 'HUMAN', 'PIRATE', ability_ins.id,
             NULL, 'OTHER', 'ALIVE', (SELECT id FROM "Location" WHERE "Region"='GRAND_LINE' LIMIT 1)
FROM ability_ins;

-- Dracule Mihawk (+ Yoru sword)
WITH ability_ins AS (
    INSERT INTO "Ability" (id, "Hakis") VALUES (uuid_generate_v4(), ARRAY['OBSERVATION','ARMAMENT']::"Haki"[]) RETURNING id
), weapon_ins AS (
    INSERT INTO "Weapon" (id, "Name", "Type", "Description", "abilityId")
    SELECT uuid_generate_v4(), 'Yoru', 'SWORD', 'Black Blade - one of the strongest swords', ability_ins.id FROM ability_ins RETURNING id
)
INSERT INTO "Character" (id, "Name", "LastName", "Birthday", "Description", "Bounty", "Race", "Faction", "abilityId", "crewId", "Role", "Status", "locationId")
SELECT uuid_generate_v4(), 'Dracule', 'Mihawk', '1979-03-09', 'World''s strongest swordsman', '3590000000', 'HUMAN', 'PIRATE', ability_ins.id,
             NULL, 'OTHER', 'ALIVE', (SELECT id FROM "Location" WHERE "Region"='NEW_WORLD' LIMIT 1)
FROM ability_ins;

-- ============================================================================
-- ÉTAPE 6 : MARINES ET PERSONNAGES SUPPLÉMENTAIRES
-- ============================================================================

-- Sakazuki (Magu Magu no Mi)
WITH ability_ins AS (
    INSERT INTO "Ability" (id, "Hakis") VALUES (uuid_generate_v4(), ARRAY['ARMAMENT','OBSERVATION']::"Haki"[]) RETURNING id
), df AS (
    INSERT INTO "DevilFruit" (id, "Name", "Type", "Description", "Awakened", "abilityId")
    SELECT uuid_generate_v4(), 'Magu Magu no Mi', 'LOGIA', 'Magma-magma fruit with extreme heat', true, ability_ins.id FROM ability_ins
)
INSERT INTO "Character" (id, "Name", "LastName", "Birthday", "Description", "Bounty", "Race", "Faction", "abilityId", "crewId", "Role", "Status", "locationId")
SELECT uuid_generate_v4(), 'Sakazuki', '', '1966-08-16', 'Fleet Admiral of the Marines', NULL, 'HUMAN', 'MARINE', ability_ins.id,
             (SELECT id FROM "Crew" WHERE "Name"='Marines' LIMIT 1), 'OTHER', 'ALIVE', (SELECT id FROM "Location" WHERE "Region"='GRAND_LINE' LIMIT 1)
FROM ability_ins;

-- Kuzan (Hie Hie no Mi)
WITH ability_ins AS (
    INSERT INTO "Ability" (id, "Hakis") VALUES (uuid_generate_v4(), ARRAY['ARMAMENT','OBSERVATION']::"Haki"[]) RETURNING id
), df AS (
    INSERT INTO "DevilFruit" (id, "Name", "Type", "Description", "Awakened", "abilityId")
    SELECT uuid_generate_v4(), 'Hie Hie no Mi', 'LOGIA', 'Ice generation and control', false, ability_ins.id FROM ability_ins
)
INSERT INTO "Character" (id, "Name", "LastName", "Birthday", "Description", "Bounty", "Race", "Faction", "abilityId", "crewId", "Role", "Status", "locationId")
SELECT uuid_generate_v4(), 'Kuzan', '', '1966-09-21', 'Former Admiral, wanderer', NULL, 'HUMAN', 'MARINE', ability_ins.id,
             (SELECT id FROM "Crew" WHERE "Name"='Marines' LIMIT 1), 'OTHER', 'ALIVE', (SELECT id FROM "Location" WHERE "Region"='GRAND_LINE' LIMIT 1)
FROM ability_ins;

-- Borsalino (Pika Pika no Mi)
WITH ability_ins AS (
    INSERT INTO "Ability" (id, "Hakis") VALUES (uuid_generate_v4(), ARRAY['ARMAMENT','OBSERVATION']::"Haki"[]) RETURNING id
), df AS (
    INSERT INTO "DevilFruit" (id, "Name", "Type", "Description", "Awakened", "abilityId")
    SELECT uuid_generate_v4(), 'Pika Pika no Mi', 'LOGIA', 'Light fruit, moves and attacks at light speed', false, ability_ins.id FROM ability_ins
)
INSERT INTO "Character" (id, "Name", "LastName", "Birthday", "Description", "Bounty", "Race", "Faction", "abilityId", "crewId", "Role", "Status", "locationId")
SELECT uuid_generate_v4(), 'Borsalino', '', '1960-11-23', 'Admiral of the Marines', NULL, 'HUMAN', 'MARINE', ability_ins.id,
             (SELECT id FROM "Crew" WHERE "Name"='Marines' LIMIT 1), 'OTHER', 'ALIVE', (SELECT id FROM "Location" WHERE "Region"='GRAND_LINE' LIMIT 1)
FROM ability_ins;

-- Sengoku (Hito Hito no Mi, Model: Daibutsu)
WITH ability_ins AS (
    INSERT INTO "Ability" (id, "Hakis") VALUES (uuid_generate_v4(), ARRAY['ARMAMENT','OBSERVATION']::"Haki"[]) RETURNING id
), df AS (
    INSERT INTO "DevilFruit" (id, "Name", "Type", "Description", "Awakened", "abilityId")
    SELECT uuid_generate_v4(), 'Hito Hito no Mi, Model: Daibutsu', 'ZOAN', 'Giant golden Buddha transformation', false, ability_ins.id FROM ability_ins
)
INSERT INTO "Character" (id, "Name", "LastName", "Birthday", "Description", "Bounty", "Race", "Faction", "abilityId", "crewId", "Role", "Status", "locationId")
SELECT uuid_generate_v4(), 'Sengoku', '', '1941-05-09', 'Former Fleet Admiral', NULL, 'HUMAN', 'MARINE', ability_ins.id,
             (SELECT id FROM "Crew" WHERE "Name"='Marines' LIMIT 1), 'OTHER', 'ALIVE', (SELECT id FROM "Location" WHERE "Region"='GRAND_LINE' LIMIT 1)
FROM ability_ins;

-- Monkey D. Garp (pas de fruit)
WITH ability_ins AS (
    INSERT INTO "Ability" (id, "Hakis") VALUES (uuid_generate_v4(), ARRAY['ARMAMENT','OBSERVATION']::"Haki"[]) RETURNING id
)
INSERT INTO "Character" (id, "Name", "LastName", "Birthday", "Description", "Bounty", "Race", "Faction", "abilityId", "crewId", "Role", "Status", "locationId")
SELECT uuid_generate_v4(), 'Monkey D.', 'Garp', '1938-05-02', 'Hero of the Marines', NULL, 'HUMAN', 'MARINE', ability_ins.id,
             (SELECT id FROM "Crew" WHERE "Name"='Marines' LIMIT 1), 'OTHER', 'ALIVE', (SELECT id FROM "Location" WHERE "Region"='EAST_BLUE' LIMIT 1)
FROM ability_ins;

-- ============================================================================
-- ÉTAPE 7 : BATEAUX SUPPLÉMENTAIRES
-- ============================================================================

INSERT INTO "Boat" (id, "Name", "Status", "crewId") VALUES
    (uuid_generate_v4(), 'Red Force', 'SAILING', (SELECT id FROM "Crew" WHERE "Name"='Red Hair Pirates' LIMIT 1)),
    (uuid_generate_v4(), 'Moby Dick (Remnants)', 'DESTROYED', (SELECT id FROM "Crew" WHERE "Name"='Whitebeard Pirates' LIMIT 1)),
    (uuid_generate_v4(), 'Polar Tang', 'SAILING', (SELECT id FROM "Crew" WHERE "Name"='Heart Pirates' LIMIT 1)),
    (uuid_generate_v4(), 'Saber of Xebec', 'SAILING', (SELECT id FROM "Crew" WHERE "Name"='Blackbeard Pirates' LIMIT 1)),
    (uuid_generate_v4(), 'Perfume Yuda', 'SAILING', (SELECT id FROM "Crew" WHERE "Name"='Kuja Pirates' LIMIT 1));

-- ============================================================================
-- ÉTAPE 8 : ARCS SUPPLÉMENTAIRES
-- ============================================================================

INSERT INTO "Arc" (id, "Name", "sagaId", "Chapters") 
SELECT uuid_generate_v4(), a.arc_name, (SELECT id FROM "Saga" WHERE "Name"='Alabasta Saga' LIMIT 1), a.chapters
FROM (VALUES 
    ('Reverse Mountain', ARRAY[101,105]),
    ('Whiskey Peak', ARRAY[106,114]),
    ('Little Garden', ARRAY[115,129]),
    ('Drum Island', ARRAY[130,154]),
    ('Alabasta', ARRAY[155,217])
) AS a(arc_name, chapters);

-- Insert Arcs pour autres sagas
INSERT INTO "Arc" (id, "Name", "sagaId", "Chapters")
SELECT uuid_generate_v4(), arc_name, (SELECT id FROM "Saga" WHERE "Name" = saga_name LIMIT 1), chapters FROM (
    VALUES ('Jaya', 'Sky Island Saga', ARRAY[218, 236]),
           ('Skypiea', 'Sky Island Saga', ARRAY[237, 302]),
           ('Long Ring Long Land', 'Water 7 Saga', ARRAY[303, 321]),
           ('Water 7', 'Water 7 Saga', ARRAY[322, 374]),
           ('Enies Lobby', 'Water 7 Saga', ARRAY[375, 430]),
           ('Post-Enies Lobby', 'Water 7 Saga', ARRAY[431, 441]),
           ('Thriller Bark', 'Thriller Bark Saga', ARRAY[442, 489]),
           ('Sabaody Archipelago', 'Summit War Saga', ARRAY[490, 513]),
           ('Amazon Lily', 'Summit War Saga', ARRAY[514, 524]),
           ('Impel Down', 'Summit War Saga', ARRAY[525, 549]),
           ('Marineford', 'Summit War Saga', ARRAY[550, 580]),
           ('Post-War', 'Summit War Saga', ARRAY[581, 597]),
           ('Fish-Man Island', 'Fish-Man Island Saga', ARRAY[598, 653]),
           ('Punk Hazard', 'Dressrosa Saga', ARRAY[654, 699]),
           ('Dressrosa', 'Dressrosa Saga', ARRAY[700, 801]),
           ('Zou', 'Whole Cake Island Saga', ARRAY[802, 824]),
           ('Whole Cake Island', 'Whole Cake Island Saga', ARRAY[825, 902]),
           ('Reverie', 'Whole Cake Island Saga', ARRAY[903, 908]),
           ('Wano Country', 'Wano Country Saga', ARRAY[909, 1057]),
           ('Egghead', 'Final Saga', ARRAY[1058, 9999])
) AS arcs(arc_name, saga_name, chapters);

-- ============================================================================
-- ÉTAPE 9 : PERSONNAGES SUPPLÉMENTAIRES ET RÉVOLUTIONNAIRES
-- ============================================================================

-- Enel (Goro Goro no Mi)
WITH ability_ins AS (
    INSERT INTO "Ability" (id, "Hakis") VALUES (uuid_generate_v4(), ARRAY[]::"Haki"[]) RETURNING id
), df AS (
    INSERT INTO "DevilFruit" (id, "Name", "Type", "Description", "Awakened", "abilityId")
    SELECT uuid_generate_v4(), 'Goro Goro no Mi', 'LOGIA', 'Lightning control and transformation', false, ability_ins.id FROM ability_ins
)
INSERT INTO "Character" (id, "Name", "LastName", "Birthday", "Description", "Bounty", "Race", "Faction", "abilityId", "crewId", "Role", "Status", "locationId")
SELECT uuid_generate_v4(), 'Enel', '', '1980-01-07', 'God of Skypiea aspiring to reach Fairy Vearth', NULL, 'HUMAN', 'PIRATE', ability_ins.id,
             NULL, 'OTHER', 'ALIVE', (SELECT id FROM "Location" WHERE "Region"='GRAND_LINE' LIMIT 1)
FROM ability_ins;

-- Buggy (Bara Bara no Mi)
WITH ability_ins AS (
    INSERT INTO "Ability" (id, "Hakis") VALUES (uuid_generate_v4(), ARRAY[]::"Haki"[]) RETURNING id
), df AS (
    INSERT INTO "DevilFruit" (id, "Name", "Type", "Description", "Awakened", "abilityId")
    SELECT uuid_generate_v4(), 'Bara Bara no Mi', 'PARAMECIA', 'Body splitting to avoid cuts', false, ability_ins.id FROM ability_ins
)
INSERT INTO "Character" (id, "Name", "LastName", "Birthday", "Description", "Bounty", "Race", "Faction", "abilityId", "crewId", "Role", "Status", "locationId")
SELECT uuid_generate_v4(), 'Buggy', '', '1978-08-08', 'Former Roger Pirate, clown-like pirate & Warlord', '3189000000', 'HUMAN', 'PIRATE', ability_ins.id,
             NULL, 'CAPTAIN', 'ALIVE', (SELECT id FROM "Location" WHERE "Region"='EAST_BLUE' LIMIT 1)
FROM ability_ins;

-- Marco (Tori Tori no Mi, Model: Phoenix)
WITH ability_ins AS (
    INSERT INTO "Ability" (id, "Hakis") VALUES (uuid_generate_v4(), ARRAY['ARMAMENT','OBSERVATION']::"Haki"[]) RETURNING id
), df AS (
    INSERT INTO "DevilFruit" (id, "Name", "Type", "Description", "Awakened", "abilityId")
    SELECT uuid_generate_v4(), 'Tori Tori no Mi, Model: Phoenix', 'ZOAN', 'Mythical Zoan phoenix regeneration flames', true, ability_ins.id FROM ability_ins
)
INSERT INTO "Character" (id, "Name", "LastName", "Birthday", "Description", "Bounty", "Race", "Faction", "abilityId", "crewId", "Role", "Status", "locationId")
SELECT uuid_generate_v4(), 'Marco', '', '1973-10-05', 'First division commander Whitebeard Pirates', '1374000000', 'HUMAN', 'PIRATE', ability_ins.id,
             (SELECT id FROM "Crew" WHERE "Name"='Whitebeard Pirates' LIMIT 1), 'OTHER', 'ALIVE', (SELECT id FROM "Location" WHERE "Region"='NEW_WORLD' LIMIT 1)
FROM ability_ins;

-- Bartholomew Kuma (Nikyu Nikyu no Mi)
WITH ability_ins AS (
    INSERT INTO "Ability" (id, "Hakis") VALUES (uuid_generate_v4(), ARRAY[]::"Haki"[]) RETURNING id
), df AS (
    INSERT INTO "DevilFruit" (id, "Name", "Type", "Description", "Awakened", "abilityId")
    SELECT uuid_generate_v4(), 'Nikyu Nikyu no Mi', 'PARAMECIA', 'Repulsive paws that deflect anything', false, ability_ins.id FROM ability_ins
)
INSERT INTO "Character" (id, "Name", "LastName", "Birthday", "Description", "Bounty", "Race", "Faction", "abilityId", "crewId", "Role", "Status", "locationId")
SELECT uuid_generate_v4(), 'Bartholomew', 'Kuma', '1974-02-09', 'Former Warlord, Pacifista prototype', NULL, 'HUMAN', 'PIRATE', ability_ins.id,
             NULL, 'OTHER', 'ALIVE', (SELECT id FROM "Location" WHERE "Region"='GRAND_LINE' LIMIT 1)
FROM ability_ins;

-- Emporio Ivankov (Horu Horu no Mi)
WITH ability_ins AS (
    INSERT INTO "Ability" (id, "Hakis") VALUES (uuid_generate_v4(), ARRAY[]::"Haki"[]) RETURNING id
), df AS (
    INSERT INTO "DevilFruit" (id, "Name", "Type", "Description", "Awakened", "abilityId")
    SELECT uuid_generate_v4(), 'Horu Horu no Mi', 'PARAMECIA', 'Hormone manipulation, gender change', false, ability_ins.id FROM ability_ins
)
INSERT INTO "Character" (id, "Name", "LastName", "Birthday", "Description", "Bounty", "Race", "Faction", "abilityId", "crewId", "Role", "Status", "locationId")
SELECT uuid_generate_v4(), 'Emporio', 'Ivankov', '1970-01-08', 'Okama Queen of Kamabakka Kingdom, Revolutionary', NULL, 'HUMAN', 'REVOLUTIONARY', ability_ins.id,
             (SELECT id FROM "Crew" WHERE "Name"='Revolutionary Army' LIMIT 1), 'OTHER', 'ALIVE', (SELECT id FROM "Location" WHERE "Region"='GRAND_LINE' LIMIT 1)
FROM ability_ins;

-- Monkey D. Dragon (pas de fruit connu)
WITH ability_ins AS (
    INSERT INTO "Ability" (id, "Hakis") VALUES (uuid_generate_v4(), ARRAY['ARMAMENT','OBSERVATION','CONQUEROR']::"Haki"[]) RETURNING id
)
INSERT INTO "Character" (id, "Name", "LastName", "Birthday", "Description", "Bounty", "Race", "Faction", "abilityId", "crewId", "Role", "Status", "locationId")
SELECT uuid_generate_v4(), 'Monkey D.', 'Dragon', '1965-10-05', 'Leader of the Revolutionary Army', NULL, 'HUMAN', 'REVOLUTIONARY', ability_ins.id,
             (SELECT id FROM "Crew" WHERE "Name"='Revolutionary Army' LIMIT 1), 'CAPTAIN', 'ALIVE', (SELECT id FROM "Location" WHERE "Region"='GRAND_LINE' LIMIT 1)
FROM ability_ins;

-- Sabo (Mera Mera no Mi après Ace)
WITH ability_ins AS (
    INSERT INTO "Ability" (id, "Hakis") VALUES (uuid_generate_v4(), ARRAY['ARMAMENT','OBSERVATION']::"Haki"[]) RETURNING id
), df AS (
    INSERT INTO "DevilFruit" (id, "Name", "Type", "Description", "Awakened", "abilityId")
    SELECT uuid_generate_v4(), 'Mera Mera no Mi (Inherited)', 'LOGIA', 'Inherited flame powers after Ace death', false, ability_ins.id FROM ability_ins
)
INSERT INTO "Character" (id, "Name", "LastName", "Birthday", "Description", "Bounty", "Race", "Faction", "abilityId", "crewId", "Role", "Status", "locationId")
SELECT uuid_generate_v4(), 'Sabo', '', '1997-03-20', 'Chief of Staff of Revolutionary Army', '602000000', 'HUMAN', 'REVOLUTIONARY', ability_ins.id,
             (SELECT id FROM "Crew" WHERE "Name"='Revolutionary Army' LIMIT 1), 'OTHER', 'ALIVE', (SELECT id FROM "Location" WHERE "Region"='GRAND_LINE' LIMIT 1)
FROM ability_ins;

-- Smoker (Moku Moku no Mi)
WITH ability_ins AS (
    INSERT INTO "Ability" (id, "Hakis") VALUES (uuid_generate_v4(), ARRAY[]::"Haki"[]) RETURNING id
), df AS (
    INSERT INTO "DevilFruit" (id, "Name", "Type", "Description", "Awakened", "abilityId")
    SELECT uuid_generate_v4(), 'Moku Moku no Mi', 'LOGIA', 'Smoke generation and intangibility', false, ability_ins.id FROM ability_ins
)
INSERT INTO "Character" (id, "Name", "LastName", "Birthday", "Description", "Bounty", "Race", "Faction", "abilityId", "crewId", "Role", "Status", "locationId")
SELECT uuid_generate_v4(), 'Smoker', '', '1978-03-14', 'Marine Vice Admiral (former Captain) using smoke powers', NULL, 'HUMAN', 'MARINE', ability_ins.id,
             (SELECT id FROM "Crew" WHERE "Name"='Marines' LIMIT 1), 'OTHER', 'ALIVE', (SELECT id FROM "Location" WHERE "Region"='EAST_BLUE' LIMIT 1)
FROM ability_ins;

-- Tashigi (pas de fruit)
WITH ability_ins AS (
    INSERT INTO "Ability" (id, "Hakis") VALUES (uuid_generate_v4(), ARRAY[]::"Haki"[]) RETURNING id
)
INSERT INTO "Character" (id, "Name", "LastName", "Birthday", "Description", "Bounty", "Race", "Faction", "abilityId", "crewId", "Role", "Status", "locationId")
SELECT uuid_generate_v4(), 'Tashigi', '', '1993-10-06', 'Marine swordswoman, serves with Smoker', NULL, 'HUMAN', 'MARINE', ability_ins.id,
             (SELECT id FROM "Crew" WHERE "Name"='Marines' LIMIT 1), 'OTHER', 'ALIVE', (SELECT id FROM "Location" WHERE "Region"='EAST_BLUE' LIMIT 1)
FROM ability_ins;

-- Rob Lucci (Neko Neko no Mi, Model: Leopard)
WITH ability_ins AS (
    INSERT INTO "Ability" (id, "Hakis") VALUES (uuid_generate_v4(), ARRAY['ARMAMENT','OBSERVATION']::"Haki"[]) RETURNING id
), df AS (
    INSERT INTO "DevilFruit" (id, "Name", "Type", "Description", "Awakened", "abilityId")
    SELECT uuid_generate_v4(), 'Neko Neko no Mi, Model: Leopard', 'ZOAN', 'Leopard Zoan enhancing speed and power', false, ability_ins.id FROM ability_ins
)
INSERT INTO "Character" (id, "Name", "LastName", "Birthday", "Description", "Bounty", "Race", "Faction", "abilityId", "crewId", "Role", "Status", "locationId")
SELECT uuid_generate_v4(), 'Rob', 'Lucci', '1986-06-02', 'CP9 / CP0 assassin, Rokushiki master', NULL, 'HUMAN', 'MARINE', ability_ins.id,
             (SELECT id FROM "Crew" WHERE "Name"='Marines' LIMIT 1), 'OTHER', 'ALIVE', (SELECT id FROM "Location" WHERE "Region"='GRAND_LINE' LIMIT 1)
FROM ability_ins;

-- Kaku (Ushi Ushi no Mi, Model: Giraffe)
WITH ability_ins AS (
    INSERT INTO "Ability" (id, "Hakis") VALUES (uuid_generate_v4(), ARRAY[]::"Haki"[]) RETURNING id
), df AS (
    INSERT INTO "DevilFruit" (id, "Name", "Type", "Description", "Awakened", "abilityId")
    SELECT uuid_generate_v4(), 'Ushi Ushi no Mi, Model: Giraffe', 'ZOAN', 'Giraffe Zoan giving long reach forms', false, ability_ins.id FROM ability_ins
)
INSERT INTO "Character" (id, "Name", "LastName", "Birthday", "Description", "Bounty", "Race", "Faction", "abilityId", "crewId", "Role", "Status", "locationId")
SELECT uuid_generate_v4(), 'Kaku', '', '1987-08-07', 'CP9 / CP0 agent specialized in Rankyaku', NULL, 'HUMAN', 'MARINE', ability_ins.id,
             (SELECT id FROM "Crew" WHERE "Name"='Marines' LIMIT 1), 'OTHER', 'ALIVE', (SELECT id FROM "Location" WHERE "Region"='GRAND_LINE' LIMIT 1)
FROM ability_ins;

-- ============================================================================
-- ÉTAPE 10 : STATISTIQUES FINALES
-- ============================================================================

-- Display statistics
SELECT 
    (SELECT COUNT(*) FROM "Character") as total_characters,
    (SELECT COUNT(*) FROM "Crew") as total_crews,
    (SELECT COUNT(*) FROM "DevilFruit") as total_devil_fruits,
    (SELECT COUNT(*) FROM "Island") as total_islands,
    (SELECT COUNT(*) FROM "Arc") as total_arcs;

-- ============================================================================
-- ÉTAPE 11 : ASSOCIATIONS FINALES (VERSION SIMPLE FONCTIONNELLE)
-- ============================================================================

-- Lister les îles existantes pour référence
-- SELECT "Name" FROM "Island";

-- Assigner chaque personnage à Dawn Island par défaut pour éviter les erreurs NULL
UPDATE "Character" SET "locationId" = (SELECT id FROM "Island" WHERE "Name" = 'Dawn Island' LIMIT 1) WHERE "locationId" IS NULL;

-- ============================================================================
-- ÉTAPE 12 : ASSOCIATIONS ENTRE PERSONNAGES ET ARCS 
-- ============================================================================

-- Mettre à jour les personnages avec leur arc principal d'apparition
-- Romance Dawn Arc - Luffy
UPDATE "Character" 
SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Romance Dawn' LIMIT 1)
WHERE "Name" = 'Monkey D.' AND "LastName" = 'Luffy';

-- Orange Town Arc - Luffy, Zoro, Nami, Buggy
UPDATE "Character" 
SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Orange Town' LIMIT 1)
WHERE ("Name" = 'Monkey D.' AND "LastName" = 'Luffy') 
   OR ("Name" = 'Roronoa' AND "LastName" = 'Zoro')
   OR ("Name" = 'Nami' AND "LastName" = '')
   OR ("Name" = 'Buggy' AND "LastName" = '');

-- Syrup Village Arc - Usopp
UPDATE "Character" 
SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Syrup Village' LIMIT 1)
WHERE "Name" = 'Usopp' AND "LastName" = '';

-- Baratie Arc - Sanji, Mihawk
UPDATE "Character" 
SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Baratie' LIMIT 1)
WHERE ("Name" = 'Sanji' AND "LastName" = '') 
   OR ("Name" = 'Dracule' AND "LastName" = 'Mihawk');

-- Arlong Park Arc - Nami (main focus)
UPDATE "Character" 
SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Arlong Park' LIMIT 1)
WHERE "Name" = 'Nami' AND "LastName" = '';

-- Loguetown Arc - Smoker, Tashigi  
UPDATE "Character" 
SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Loguetown' LIMIT 1)
WHERE ("Name" = 'Smoker' AND "LastName" = '') 
   OR ("Name" = 'Tashigi' AND "LastName" = '');

-- Alabasta Arc - Crocodile, Vivi
UPDATE "Character" 
SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Alabasta' LIMIT 1)
WHERE ("Name" = 'Sir' AND "LastName" = 'Crocodile');

-- Skypiea Arc - Enel
UPDATE "Character" 
SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Skypiea' LIMIT 1)
WHERE "Name" = 'Enel' AND "LastName" = '';

-- Water 7 / Enies Lobby Arc - Robin, Franky, Rob Lucci, Kaku
UPDATE "Character" 
SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Water 7' LIMIT 1)
WHERE ("Name" = 'Nico' AND "LastName" = 'Robin') 
   OR ("Name" = 'Franky' AND "LastName" = '')
   OR ("Name" = 'Rob' AND "LastName" = 'Lucci')
   OR ("Name" = 'Kaku' AND "LastName" = '');

-- Thriller Bark Arc - Brook
UPDATE "Character" 
SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Thriller Bark' LIMIT 1)
WHERE "Name" = 'Brook' AND "LastName" = '';

-- Marineford Arc - Ace, Whitebeard, Marines, Sengoku
UPDATE "Character" 
SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Marineford' LIMIT 1)
WHERE ("Name" = 'Portgas D.' AND "LastName" = 'Ace')
   OR ("Name" = 'Edward' AND "LastName" = 'Newgate')
   OR ("Name" = 'Sakazuki' AND "LastName" = '')
   OR ("Name" = 'Kuzan' AND "LastName" = '')
   OR ("Name" = 'Borsalino' AND "LastName" = '')
   OR ("Name" = 'Sengoku' AND "LastName" = '')
   OR ("Name" = 'Monkey D.' AND "LastName" = 'Garp')
   OR ("Name" = 'Marco' AND "LastName" = '');

-- Fish-Man Island Arc - Jinbe
UPDATE "Character" 
SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Fish-Man Island' LIMIT 1)
WHERE "Name" = 'Jinbe' AND "LastName" = '';

-- Punk Hazard Arc - Law, Smoker, Tashigi
UPDATE "Character" 
SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Punk Hazard' LIMIT 1)
WHERE ("Name" = 'Trafalgar D. Water' AND "LastName" = 'Law');

-- Dressrosa Arc - Doflamingo, Sabo
UPDATE "Character" 
SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Dressrosa' LIMIT 1)
WHERE ("Name" = 'Donquixote' AND "LastName" = 'Doflamingo')
   OR ("Name" = 'Sabo' AND "LastName" = '');

-- Whole Cake Island Arc - Big Mom, Katakuri
UPDATE "Character" 
SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Whole Cake Island' LIMIT 1)
WHERE ("Name" = 'Charlotte' AND "LastName" = 'Linlin')
   OR ("Name" = 'Charlotte' AND "LastName" = 'Katakuri');

-- Wano Country Arc - Kaido
UPDATE "Character" 
SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Wano Country' LIMIT 1)
WHERE "Name" = 'Kaido' AND "LastName" = '';

-- Amazon Lily Arc - Boa Hancock
UPDATE "Character" 
SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Amazon Lily' LIMIT 1)
WHERE "Name" = 'Boa' AND "LastName" = 'Hancock';

-- Impel Down Arc - Ivankov, Kuma
UPDATE "Character" 
SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Impel Down' LIMIT 1)
WHERE ("Name" = 'Emporio' AND "LastName" = 'Ivankov')
   OR ("Name" = 'Bartholomew' AND "LastName" = 'Kuma');

-- ============================================================================
-- ÉTAPE 13 : ASSOCIATIONS ENTRE ÎLES ET ARCS
-- ============================================================================

-- Affecter les îles aux arcs appropriés selon l'histoire de One Piece

-- East Blue Saga
UPDATE "Island" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Romance Dawn' LIMIT 1) WHERE "Name" = 'Dawn Island';
UPDATE "Island" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Syrup Village' LIMIT 1) WHERE "Name" = 'Syrup Village';
UPDATE "Island" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Baratie' LIMIT 1) WHERE "Name" = 'Baratie';
UPDATE "Island" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Arlong Park' LIMIT 1) WHERE "Name" = 'Cocoyasi Village';
UPDATE "Island" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Loguetown' LIMIT 1) WHERE "Name" = 'Loguetown';

-- Alabasta Saga
UPDATE "Island" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Reverse Mountain' LIMIT 1) WHERE "Name" = 'Reverse Mountain';
UPDATE "Island" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Whiskey Peak' LIMIT 1) WHERE "Name" = 'Whiskey Peak';
UPDATE "Island" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Drum Island' LIMIT 1) WHERE "Name" = 'Drum Island';
UPDATE "Island" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Alabasta' LIMIT 1) WHERE "Name" = 'Alabasta';

-- Sky Island Saga
UPDATE "Island" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Jaya' LIMIT 1) WHERE "Name" = 'Jaya';
UPDATE "Island" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Skypiea' LIMIT 1) WHERE "Name" = 'Skypiea';

-- Water 7 Saga
UPDATE "Island" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Water 7' LIMIT 1) WHERE "Name" = 'Water 7';
UPDATE "Island" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Enies Lobby' LIMIT 1) WHERE "Name" = 'Enies Lobby';

-- Thriller Bark Saga
UPDATE "Island" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Thriller Bark' LIMIT 1) WHERE "Name" = 'Thriller Bark';

-- Summit War Saga
UPDATE "Island" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Sabaody Archipelago' LIMIT 1) WHERE "Name" = 'Sabaody Archipelago';
UPDATE "Island" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Amazon Lily' LIMIT 1) WHERE "Name" = 'Amazon Lily';
UPDATE "Island" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Impel Down' LIMIT 1) WHERE "Name" = 'Impel Down';
UPDATE "Island" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Marineford' LIMIT 1) WHERE "Name" = 'Marineford';

-- Fish-Man Island Saga
UPDATE "Island" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Fish-Man Island' LIMIT 1) WHERE "Name" = 'Fish-Man Island';

-- Dressrosa Saga
UPDATE "Island" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Punk Hazard' LIMIT 1) WHERE "Name" = 'Punk Hazard';
UPDATE "Island" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Dressrosa' LIMIT 1) WHERE "Name" = 'Dressrosa';

-- Whole Cake Island Saga
UPDATE "Island" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Zou' LIMIT 1) WHERE "Name" = 'Zou';
UPDATE "Island" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Whole Cake Island' LIMIT 1) WHERE "Name" = 'Whole Cake Island';

-- Wano Country Saga
UPDATE "Island" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Wano Country' LIMIT 1) WHERE "Name" = 'Wano Country';

-- Final Saga
UPDATE "Island" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Egghead' LIMIT 1) WHERE "Name" = 'Egghead';

-- ============================================================================
-- ÉTAPE 14 : INSERTION DES PAYS ET VILLES
-- ============================================================================

-- Créer des pays pour les îles importantes
INSERT INTO "Country" (id, "Name", "Faction", "islandId") VALUES
    (uuid_generate_v4(), 'Goa Kingdom', 'GOVERNMENT', (SELECT id FROM "Island" WHERE "Name" = 'Dawn Island' LIMIT 1)),
    (uuid_generate_v4(), 'Syrup Village', 'CIVILIAN', (SELECT id FROM "Island" WHERE "Name" = 'Syrup Village' LIMIT 1)),
    (uuid_generate_v4(), 'Cocoyasi Village', 'CIVILIAN', (SELECT id FROM "Island" WHERE "Name" = 'Cocoyasi Village' LIMIT 1)),
    (uuid_generate_v4(), 'Loguetown', 'MARINE', (SELECT id FROM "Island" WHERE "Name" = 'Loguetown' LIMIT 1)),
    (uuid_generate_v4(), 'Alabasta Kingdom', 'GOVERNMENT', (SELECT id FROM "Island" WHERE "Name" = 'Alabasta' LIMIT 1)),
    (uuid_generate_v4(), 'Drum Kingdom (Sakura Kingdom)', 'GOVERNMENT', (SELECT id FROM "Island" WHERE "Name" = 'Drum Island' LIMIT 1)),
    (uuid_generate_v4(), 'Ohara', 'CIVILIAN', (SELECT id FROM "Island" WHERE "Name" = 'Ohara' LIMIT 1)),
    (uuid_generate_v4(), 'Water 7', 'CIVILIAN', (SELECT id FROM "Island" WHERE "Name" = 'Water 7' LIMIT 1)),
    (uuid_generate_v4(), 'Skypiea', 'GOVERNMENT', (SELECT id FROM "Island" WHERE "Name" = 'Skypiea' LIMIT 1)),
    (uuid_generate_v4(), 'Amazon Lily', 'GOVERNMENT', (SELECT id FROM "Island" WHERE "Name" = 'Amazon Lily' LIMIT 1)),
    (uuid_generate_v4(), 'Fish-Man Kingdom', 'GOVERNMENT', (SELECT id FROM "Island" WHERE "Name" = 'Fish-Man Island' LIMIT 1)),
    (uuid_generate_v4(), 'Dressrosa Kingdom', 'GOVERNMENT', (SELECT id FROM "Island" WHERE "Name" = 'Dressrosa' LIMIT 1)),
    (uuid_generate_v4(), 'Wano Country', 'GOVERNMENT', (SELECT id FROM "Island" WHERE "Name" = 'Wano Country' LIMIT 1)),
    (uuid_generate_v4(), 'Totto Land', 'PIRATE', (SELECT id FROM "Island" WHERE "Name" = 'Whole Cake Island' LIMIT 1)),
    (uuid_generate_v4(), 'Zou', 'CIVILIAN', (SELECT id FROM "Island" WHERE "Name" = 'Zou' LIMIT 1));

-- Créer des villes pour les pays
INSERT INTO "City" (id, "Name", "countryId") VALUES
    -- Goa Kingdom
    (uuid_generate_v4(), 'Foosha Village', (SELECT id FROM "Country" WHERE "Name" = 'Goa Kingdom' LIMIT 1)),
    (uuid_generate_v4(), 'Gray Terminal', (SELECT id FROM "Country" WHERE "Name" = 'Goa Kingdom' LIMIT 1)),
    (uuid_generate_v4(), 'High Town', (SELECT id FROM "Country" WHERE "Name" = 'Goa Kingdom' LIMIT 1)),
    
    -- Ohara
    (uuid_generate_v4(), 'Ohara Village', (SELECT id FROM "Country" WHERE "Name" = 'Ohara' LIMIT 1)),
    (uuid_generate_v4(), 'Tree of Knowledge', (SELECT id FROM "Country" WHERE "Name" = 'Ohara' LIMIT 1)),
    
    -- Alabasta Kingdom  
    (uuid_generate_v4(), 'Alubarna', (SELECT id FROM "Country" WHERE "Name" = 'Alabasta Kingdom' LIMIT 1)),
    (uuid_generate_v4(), 'Nanohana', (SELECT id FROM "Country" WHERE "Name" = 'Alabasta Kingdom' LIMIT 1)),
    (uuid_generate_v4(), 'Yuba', (SELECT id FROM "Country" WHERE "Name" = 'Alabasta Kingdom' LIMIT 1)),
    (uuid_generate_v4(), 'Katorea', (SELECT id FROM "Country" WHERE "Name" = 'Alabasta Kingdom' LIMIT 1)),
    
    -- Water 7
    (uuid_generate_v4(), 'Water 7 City', (SELECT id FROM "Country" WHERE "Name" = 'Water 7' LIMIT 1)),
    (uuid_generate_v4(), 'Galley-La Company', (SELECT id FROM "Country" WHERE "Name" = 'Water 7' LIMIT 1)),
    (uuid_generate_v4(), 'Scrap Island', (SELECT id FROM "Country" WHERE "Name" = 'Water 7' LIMIT 1)),
    
    -- Drum Kingdom
    (uuid_generate_v4(), 'Bighorn', (SELECT id FROM "Country" WHERE "Name" = 'Drum Kingdom (Sakura Kingdom)' LIMIT 1)),
    (uuid_generate_v4(), 'Cocoa Weed', (SELECT id FROM "Country" WHERE "Name" = 'Drum Kingdom (Sakura Kingdom)' LIMIT 1)),
    (uuid_generate_v4(), 'Gyasta', (SELECT id FROM "Country" WHERE "Name" = 'Drum Kingdom (Sakura Kingdom)' LIMIT 1)),
    
    -- Skypiea
    (uuid_generate_v4(), 'Angel Island', (SELECT id FROM "Country" WHERE "Name" = 'Skypiea' LIMIT 1)),
    (uuid_generate_v4(), 'Upper Yard', (SELECT id FROM "Country" WHERE "Name" = 'Skypiea' LIMIT 1)),
    (uuid_generate_v4(), 'God Land', (SELECT id FROM "Country" WHERE "Name" = 'Skypiea' LIMIT 1)),
    
    -- Fish-Man Kingdom
    (uuid_generate_v4(), 'Ryugu Palace', (SELECT id FROM "Country" WHERE "Name" = 'Fish-Man Kingdom' LIMIT 1)),
    (uuid_generate_v4(), 'Fish-Man District', (SELECT id FROM "Country" WHERE "Name" = 'Fish-Man Kingdom' LIMIT 1)),
    (uuid_generate_v4(), 'Coral Hill', (SELECT id FROM "Country" WHERE "Name" = 'Fish-Man Kingdom' LIMIT 1)),
    
    -- Dressrosa Kingdom
    (uuid_generate_v4(), 'Dressrosa City', (SELECT id FROM "Country" WHERE "Name" = 'Dressrosa Kingdom' LIMIT 1)),
    (uuid_generate_v4(), 'Corrida Colosseum', (SELECT id FROM "Country" WHERE "Name" = 'Dressrosa Kingdom' LIMIT 1)),
    (uuid_generate_v4(), 'Green Bit', (SELECT id FROM "Country" WHERE "Name" = 'Dressrosa Kingdom' LIMIT 1)),
    
    -- Wano Country
    (uuid_generate_v4(), 'Flower Capital', (SELECT id FROM "Country" WHERE "Name" = 'Wano Country' LIMIT 1)),
    (uuid_generate_v4(), 'Kuri', (SELECT id FROM "Country" WHERE "Name" = 'Wano Country' LIMIT 1)),
    (uuid_generate_v4(), 'Udon', (SELECT id FROM "Country" WHERE "Name" = 'Wano Country' LIMIT 1)),
    (uuid_generate_v4(), 'Ringo', (SELECT id FROM "Country" WHERE "Name" = 'Wano Country' LIMIT 1)),
    (uuid_generate_v4(), 'Hakumai', (SELECT id FROM "Country" WHERE "Name" = 'Wano Country' LIMIT 1)),
    
    -- Totto Land (Whole Cake Island)
    (uuid_generate_v4(), 'Whole Cake Chateau', (SELECT id FROM "Country" WHERE "Name" = 'Totto Land' LIMIT 1)),
    (uuid_generate_v4(), 'Sweet City', (SELECT id FROM "Country" WHERE "Name" = 'Totto Land' LIMIT 1)),
    (uuid_generate_v4(), 'Cacao Island', (SELECT id FROM "Country" WHERE "Name" = 'Totto Land' LIMIT 1)),
    
    -- Amazon Lily
    (uuid_generate_v4(), 'Amazon Lily Village', (SELECT id FROM "Country" WHERE "Name" = 'Amazon Lily' LIMIT 1)),
    
    -- Zou
    (uuid_generate_v4(), 'Mokomo Dukedom', (SELECT id FROM "Country" WHERE "Name" = 'Zou' LIMIT 1)),
    (uuid_generate_v4(), 'Kurau City', (SELECT id FROM "Country" WHERE "Name" = 'Zou' LIMIT 1)),
    
    -- Autres villes simples
    (uuid_generate_v4(), 'Syrup Village', (SELECT id FROM "Country" WHERE "Name" = 'Syrup Village' LIMIT 1)),
    (uuid_generate_v4(), 'Cocoyasi Village', (SELECT id FROM "Country" WHERE "Name" = 'Cocoyasi Village' LIMIT 1)),
    (uuid_generate_v4(), 'Loguetown', (SELECT id FROM "Country" WHERE "Name" = 'Loguetown' LIMIT 1));

-- ============================================================================
-- ÉTAPE 15 : ASSOCIATIONS PERSONNAGES ET ÎLES (VERSION SIMPLE)
-- ============================================================================

-- Utiliser uniquement les îles existantes de la base de données initiale
-- Associer les personnages aux îles appropriées quand elles existent

UPDATE "Character" SET "locationId" = (SELECT id FROM "Island" WHERE "Name" = 'Dawn Island' LIMIT 1) WHERE ("Name" = 'Monkey D.' AND "LastName" = 'Luffy') OR ("Name" = 'Monkey D.' AND "LastName" = 'Garp');

UPDATE "Character" SET "locationId" = (SELECT id FROM "Island" WHERE "Name" = 'Baratie' LIMIT 1) WHERE "Name" = 'Sanji' AND "LastName" = '';

UPDATE "Character" SET "locationId" = (SELECT id FROM "Island" WHERE "Name" = 'Drum Island' LIMIT 1) WHERE "Name" = 'Tony Tony' AND "LastName" = 'Chopper';

UPDATE "Character" SET "locationId" = (SELECT id FROM "Island" WHERE "Name" = 'Ohara' LIMIT 1) WHERE "Name" = 'Nico' AND "LastName" = 'Robin';

UPDATE "Character" SET "locationId" = (SELECT id FROM "Island" WHERE "Name" = 'Water 7' LIMIT 1) WHERE "Name" = 'Franky' AND "LastName" = '';

UPDATE "Character" SET "locationId" = (SELECT id FROM "Island" WHERE "Name" = 'Thriller Bark' LIMIT 1) WHERE "Name" = 'Brook' AND "LastName" = '';

UPDATE "Character" SET "locationId" = (SELECT id FROM "Island" WHERE "Name" = 'Fish-Man Island' LIMIT 1) WHERE "Name" = 'Jinbe' AND "LastName" = '';

UPDATE "Character" SET "locationId" = (SELECT id FROM "Island" WHERE "Name" = 'Whole Cake Island' LIMIT 1) WHERE ("Name" = 'Charlotte' AND "LastName" = 'Linlin') OR ("Name" = 'Charlotte' AND "LastName" = 'Katakuri');

UPDATE "Character" SET "locationId" = (SELECT id FROM "Island" WHERE "Name" = 'Wano Country' LIMIT 1) WHERE "Name" = 'Kaido' AND "LastName" = '';

UPDATE "Character" SET "locationId" = (SELECT id FROM "Island" WHERE "Name" = 'Amazon Lily' LIMIT 1) WHERE "Name" = 'Boa' AND "LastName" = 'Hancock';

UPDATE "Character" SET "locationId" = (SELECT id FROM "Island" WHERE "Name" = 'Dressrosa' LIMIT 1) WHERE "Name" = 'Donquixote' AND "LastName" = 'Doflamingo';

UPDATE "Character" SET "locationId" = (SELECT id FROM "Island" WHERE "Name" = 'Alabasta' LIMIT 1) WHERE "Name" = 'Sir' AND "LastName" = 'Crocodile';

UPDATE "Character" SET "locationId" = (SELECT id FROM "Island" WHERE "Name" = 'Skypiea' LIMIT 1) WHERE "Name" = 'Enel' AND "LastName" = '';

UPDATE "Character" SET "locationId" = (SELECT id FROM "Island" WHERE "Name" = 'Loguetown' LIMIT 1) WHERE ("Name" = 'Smoker' AND "LastName" = '') OR ("Name" = 'Tashigi' AND "LastName" = '');

UPDATE "Character" SET "locationId" = (SELECT id FROM "Island" WHERE "Name" = 'Marineford' LIMIT 1) WHERE ("Name" = 'Sakazuki' AND "LastName" = '') OR ("Name" = 'Kuzan' AND "LastName" = '') OR ("Name" = 'Borsalino' AND "LastName" = '') OR ("Name" = 'Sengoku' AND "LastName" = '');

-- Personnages restants utilisent Dawn Island comme défaut 
UPDATE "Character" SET "locationId" = (SELECT id FROM "Island" WHERE "Name" = 'Dawn Island' LIMIT 1) WHERE "locationId" IS NULL;

-- ============================================================================
-- NOUVELLE ÉTAPE : ASSOCIATIONS PERSONNAGES ET ARCS
-- ============================================================================

-- Équipage du Chapeau de Paille - Plusieurs arcs importants
-- Luffy : Présent dans presque tous les arcs principaux
UPDATE "Character" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Romance Dawn' LIMIT 1) WHERE "Name" = 'Monkey D.' AND "LastName" = 'Luffy';

-- Zoro : Rejoint dans Romance Dawn
UPDATE "Character" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Romance Dawn' LIMIT 1) WHERE "Name" = 'Roronoa' AND "LastName" = 'Zoro';

-- Nami : Rejoint dans Arlong Park
UPDATE "Character" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Arlong Park' LIMIT 1) WHERE "Name" = 'Nami' AND "LastName" = '';

-- Usopp : Rejoint dans Syrup Village
UPDATE "Character" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Syrup Village' LIMIT 1) WHERE "Name" = 'Usopp' AND "LastName" = '';

-- Sanji : Rejoint dans Baratie
UPDATE "Character" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Baratie' LIMIT 1) WHERE "Name" = 'Sanji' AND "LastName" = 'Vinsmoke';

-- Chopper : Rejoint dans Drum Island
UPDATE "Character" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Drum Island' LIMIT 1) WHERE "Name" = 'Tony Tony' AND "LastName" = 'Chopper';

-- Robin : Rejoint après Alabasta
UPDATE "Character" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Alabasta' LIMIT 1) WHERE "Name" = 'Nico' AND "LastName" = 'Robin';

-- Franky : Rejoint dans Water 7
UPDATE "Character" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Water 7' LIMIT 1) WHERE "Name" = 'Franky' AND "LastName" = '';

-- Brook : Rejoint dans Thriller Bark
UPDATE "Character" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Thriller Bark' LIMIT 1) WHERE "Name" = 'Brook' AND "LastName" = '';

-- Jinbe : Rejoint officiellement après Fish-Man Island/Whole Cake Island
UPDATE "Character" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Fish-Man Island' LIMIT 1) WHERE "Name" = 'Jinbe' AND "LastName" = '';

-- Antagonistes principaux dans leurs arcs respectifs
-- Ace : Marineford (son arc le plus important)
UPDATE "Character" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Marineford' LIMIT 1) WHERE "Name" = 'Portgas D.' AND "LastName" = 'Ace';

-- Crocodile : Alabasta
UPDATE "Character" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Alabasta' LIMIT 1) WHERE "Name" = 'Sir' AND "LastName" = 'Crocodile';

-- Enel : Skypiea
UPDATE "Character" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Skypiea' LIMIT 1) WHERE "Name" = 'Enel' AND "LastName" = '';

-- Doflamingo : Dressrosa
UPDATE "Character" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Dressrosa' LIMIT 1) WHERE "Name" = 'Donquixote' AND "LastName" = 'Doflamingo';

-- Big Mom : Whole Cake Island
UPDATE "Character" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Whole Cake Island' LIMIT 1) WHERE "Name" = 'Charlotte' AND "LastName" = 'Linlin';

-- Katakuri : Whole Cake Island
UPDATE "Character" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Whole Cake Island' LIMIT 1) WHERE "Name" = 'Charlotte' AND "LastName" = 'Katakuri';

-- Kaido : Wano Country
UPDATE "Character" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Wano Country' LIMIT 1) WHERE "Name" = 'Kaido' AND "LastName" = '';

-- Boa Hancock : Amazon Lily
UPDATE "Character" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Amazon Lily' LIMIT 1) WHERE "Name" = 'Boa' AND "LastName" = 'Hancock';

-- Marines : Différents arcs
-- Smoker et Tashigi : Loguetown
UPDATE "Character" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Loguetown' LIMIT 1) WHERE ("Name" = 'Smoker' AND "LastName" = '') OR ("Name" = 'Tashigi' AND "LastName" = '');

-- Amiraux : Marineford
UPDATE "Character" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Marineford' LIMIT 1) WHERE ("Name" = 'Sakazuki' AND "LastName" = '') OR ("Name" = 'Kuzan' AND "LastName" = '') OR ("Name" = 'Borsalino' AND "LastName" = '') OR ("Name" = 'Sengoku' AND "LastName" = '');

-- Garp : Marineford (arc important pour lui)
UPDATE "Character" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Marineford' LIMIT 1) WHERE "Name" = 'Monkey D.' AND "LastName" = 'Garp';

-- Law : Dressrosa (alliance importante)
UPDATE "Character" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Dressrosa' LIMIT 1) WHERE "Name" = 'Trafalgar D. Water' AND "LastName" = 'Law';

-- Shanks : Romance Dawn (inspiration de Luffy)
UPDATE "Character" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Romance Dawn' LIMIT 1) WHERE "Name" = 'Akagami' AND "LastName" = 'Shanks';

-- Blackbeard : Marineford
UPDATE "Character" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Marineford' LIMIT 1) WHERE "Name" = 'Marshall D.' AND "LastName" = 'Teach';

-- Révolutionnaires : Divers arcs liés à leur cause
-- Dragon : Loguetown (apparition mystérieuse)
UPDATE "Character" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Loguetown' LIMIT 1) WHERE "Name" = 'Monkey D.' AND "LastName" = 'Dragon';

-- Sabo : Dressrosa (retour important)
UPDATE "Character" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Dressrosa' LIMIT 1) WHERE "Name" = 'Sabo' AND "LastName" = '';

-- Ivankov : Impel Down (aide à Luffy)
UPDATE "Character" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Impel Down' LIMIT 1) WHERE "Name" = 'Emporio' AND "LastName" = 'Ivankov';

-- Autres Supernovas
-- Kid : Sabaody Archipelago (première apparition importante)
UPDATE "Character" SET "arcId" = (SELECT id FROM "Arc" WHERE "Name" = 'Sabaody Archipelago' LIMIT 1) WHERE "Name" = 'Eustass' AND "LastName" = 'Kid';

-- ============================================================================
-- ÉTAPE 16 : STATISTIQUES FINALES MISES À JOUR
-- ============================================================================

-- AFFICHAGE DES STATISTIQUES FINALES AVEC COMPTES DÉTAILLÉS
\echo '===================================================='
\echo 'STATISTIQUES FINALES DE LA BASE DE DONNÉES ONE PIECE'
\echo '===================================================='

\echo 'Nombre d''équipages créés :'
SELECT COUNT(*) FROM "Crew";

\echo ''
\echo 'Nombre de personnages créés :'
SELECT COUNT(*) FROM "Character";

\echo ''
\echo 'Nombre d''arcs créés :'
SELECT COUNT(*) FROM "Arc";

\echo ''
\echo 'Nombre d''îles créées :'
SELECT COUNT(*) FROM "Island";

\echo ''
\echo 'Nombre de pays créés :'
SELECT COUNT(*) FROM "Country";

\echo ''
\echo 'Nombre de villes créées :'
SELECT COUNT(*) FROM "City";

\echo ''
\echo 'Nombre de fruits du démon créés :'
SELECT COUNT(*) FROM "DevilFruit";

\echo ''
\echo 'Nombre d''armes créées :'
SELECT COUNT(*) FROM "Weapon";

\echo ''
\echo 'Répartition des personnages par équipage :'
SELECT c."Name" AS "Équipage", COUNT(ch.id) AS "Nombre de membres"
FROM "Crew" c
LEFT JOIN "Character" ch ON ch."crewId" = c.id
GROUP BY c.id, c."Name"
ORDER BY COUNT(ch.id) DESC;

\echo ''
\echo 'Répartition des îles par arc :'
SELECT a."Name" AS "Arc", COUNT(i.id) AS "Nombre d''îles"
FROM "Arc" a
LEFT JOIN "Island" i ON i."arcId" = a.id
GROUP BY a.id, a."Name"
ORDER BY COUNT(i.id) DESC;

\echo ''
\echo 'Répartition des pays par île :'
SELECT i."Name" AS "Île", COUNT(co.id) AS "Nombre de pays"
FROM "Island" i
LEFT JOIN "Country" co ON co."islandId" = i.id
GROUP BY i.id, i."Name"
ORDER BY COUNT(co.id) DESC;

\echo ''
\echo 'Répartition des villes par pays :'
SELECT co."Name" AS "Pays", COUNT(ci.id) AS "Nombre de villes"
FROM "Country" co
LEFT JOIN "City" ci ON ci."countryId" = co.id
GROUP BY co.id, co."Name"
ORDER BY COUNT(ci.id) DESC;

\echo ''
\echo 'Personnages avec fruits du démon :'
SELECT c."Name" AS "Personnage", c."LastName", df."Name" AS "Fruit du Démon", df."Type"
FROM "Character" c
JOIN "Ability" a ON c."abilityId" = a.id
JOIN "DevilFruit" df ON a.id = df."abilityId"
ORDER BY c."Name";

\echo ''
\echo 'Associations personnages-arcs :'
SELECT arc."Name" AS "Arc", COUNT(c.id) AS "Nombre de personnages"
FROM "Arc" arc
LEFT JOIN "Character" c ON c."arcId" = arc.id
GROUP BY arc.id, arc."Name"
ORDER BY COUNT(c.id) DESC;

\echo ''
\echo 'Villes importantes avec leurs pays et îles :'
SELECT ci."Name" AS "Ville", co."Name" AS "Pays", i."Name" AS "Île"
FROM "City" ci
JOIN "Country" co ON ci."countryId" = co.id
JOIN "Island" i ON co."islandId" = i.id
ORDER BY i."Name", co."Name", ci."Name";

\echo ''
\echo '===================================================='
\echo 'BASE DE DONNÉES ONE PIECE CRÉÉE AVEC SUCCÈS !'
\echo 'Avec pays, villes et toutes les associations'
\echo '===================================================='