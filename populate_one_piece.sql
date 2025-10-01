-- One Piece Database Population Script - FINAL WORKING VERSION
-- This script populates the database with real One Piece characters, locations, and story arcs

-- Enable UUID generation
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Clear existing data
DELETE FROM "CharacterAbilityHistory";
DELETE FROM "CharacterRelationHistory";
DELETE FROM "CharacterRelation";
DELETE FROM "CharacterHistory";
DELETE FROM "Character";
DELETE FROM "DevilFruit";
DELETE FROM "Weapon";
DELETE FROM "Ability";
DELETE FROM "Boat";
DELETE FROM "Crew";
DELETE FROM "Country";
DELETE FROM "City";
DELETE FROM "Island";
DELETE FROM "Location";
DELETE FROM "Arc";
DELETE FROM "Saga";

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

-- Insert Arcs for East Blue Saga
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

-- Insert Locations
INSERT INTO "Location" (id, "Region") VALUES
(uuid_generate_v4(), 'EAST_BLUE'),
(uuid_generate_v4(), 'GRAND_LINE'),
(uuid_generate_v4(), 'NEW_WORLD');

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
    ('Water 7', ARRAY['TEMPERATE']::"Climat"[], true, 'GRAND_LINE'),
    ('Thriller Bark', ARRAY['TEMPERATE']::"Climat"[], false, 'GRAND_LINE'),
    ('Sabaody Archipelago', ARRAY['TROPICAL']::"Climat"[], true, 'GRAND_LINE'),
    ('Fish-Man Island', ARRAY['TROPICAL']::"Climat"[], true, 'GRAND_LINE'),
    ('Dressrosa', ARRAY['TEMPERATE']::"Climat"[], true, 'NEW_WORLD'),
    ('Zou', ARRAY['TEMPERATE']::"Climat"[], true, 'NEW_WORLD'),
    ('Whole Cake Island', ARRAY['TEMPERATE']::"Climat"[], true, 'NEW_WORLD'),
    ('Wano Country', ARRAY['TEMPERATE']::"Climat"[], true, 'NEW_WORLD')
) AS island_data(name, climat, is_populated, region);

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
(uuid_generate_v4(), 'Revolutionary Army', 'ACTIVE');

-- Insert Abilities
INSERT INTO "Ability" (id, "Hakis") VALUES
(uuid_generate_v4(), ARRAY['OBSERVATION', 'ARMAMENT', 'CONQUEROR']::"Haki"[]),  -- Luffy
(uuid_generate_v4(), ARRAY['OBSERVATION', 'ARMAMENT', 'CONQUEROR']::"Haki"[]),  -- Zoro
(uuid_generate_v4(), ARRAY['OBSERVATION', 'ARMAMENT']::"Haki"[]),               -- Sanji
(uuid_generate_v4(), ARRAY[]::"Haki"[]),                                       -- Nami
(uuid_generate_v4(), ARRAY['OBSERVATION']::"Haki"[]),                          -- Usopp
(uuid_generate_v4(), ARRAY[]::"Haki"[]),                                       -- Chopper
(uuid_generate_v4(), ARRAY[]::"Haki"[]),                                       -- Robin
(uuid_generate_v4(), ARRAY[]::"Haki"[]),                                       -- Franky
(uuid_generate_v4(), ARRAY[]::"Haki"[]),                                       -- Brook
(uuid_generate_v4(), ARRAY['OBSERVATION', 'ARMAMENT']::"Haki"[]);              -- Jinbe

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

-- Insert Characters (Straw Hat Pirates) - FIXED VERSION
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
    character_data.birthday::date,  -- CAST to date type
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
    ('Monkey D.', 'Luffy', '1996-05-05', 'Captain of the Straw Hat Pirates and user of Gomu Gomu no Mi', 3000000000, 'HUMAN', 'PIRATE', 'CAPTAIN', 'ALIVE'),
    ('Roronoa', 'Zoro', '1995-11-11', 'Swordsman and combatant of the Straw Hat Pirates', 1111000000, 'HUMAN', 'PIRATE', 'SWORDSMAN', 'ALIVE'),
    ('Nami', '', '1996-07-03', 'Navigator of the Straw Hat Pirates', 366000000, 'HUMAN', 'PIRATE', 'NAVIGATOR', 'ALIVE'),
    ('Usopp', '', '1997-04-01', 'Sniper of the Straw Hat Pirates', 500000000, 'HUMAN', 'PIRATE', 'SNIPER', 'ALIVE'),
    ('Sanji', 'Vinsmoke', '1995-03-02', 'Cook of the Straw Hat Pirates', 1032000000, 'HUMAN', 'PIRATE', 'COOK', 'ALIVE'),
    ('Tony Tony', 'Chopper', '1999-12-24', 'Doctor of the Straw Hat Pirates and user of Hito Hito no Mi', 1000, 'HUMAN', 'PIRATE', 'DOCTOR', 'ALIVE'),
    ('Nico', 'Robin', '1986-02-06', 'Archaeologist of the Straw Hat Pirates', 930000000, 'HUMAN', 'PIRATE', 'OTHER', 'ALIVE'),
    ('Franky', '', '1980-03-09', 'Shipwright of the Straw Hat Pirates', 394000000, 'CYBORG', 'PIRATE', 'OTHER', 'ALIVE'),
    ('Brook', '', '1982-04-03', 'Musician of the Straw Hat Pirates and user of Yomi Yomi no Mi', 383000000, 'HUMAN', 'PIRATE', 'OTHER', 'ALIVE'),
    ('Jinbe', '', '1971-04-02', 'Helmsman of the Straw Hat Pirates', 1100000000, 'FISHMAN', 'PIRATE', 'OTHER', 'ALIVE')
) AS character_data(first_name, last_name, birthday, description, bounty, race, faction, role, status);

-- Insert Boats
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

-- Insert Character History for Luffy (only if characters exist)
DO $$
DECLARE
    luffy_id UUID;
    straw_hats_id UUID;
BEGIN
    SELECT id INTO luffy_id FROM "Character" WHERE "Name" = 'Monkey D.' AND "LastName" = 'Luffy' LIMIT 1;
    SELECT id INTO straw_hats_id FROM "Crew" WHERE "Name" = 'Straw Hat Pirates' LIMIT 1;
    
    IF luffy_id IS NOT NULL THEN
        INSERT INTO "CharacterHistory" (id, "characterId", "Faction", "Role", "crewId", "FromChapter", "CreatedAt") VALUES
        (uuid_generate_v4(), luffy_id, 'PIRATE', 'CAPTAIN', straw_hats_id, 1, NOW());
    END IF;
END $$;

-- Insert Character Ability History for Luffy (only if characters exist)
DO $$
DECLARE
    luffy_id UUID;
BEGIN
    SELECT id INTO luffy_id FROM "Character" WHERE "Name" = 'Monkey D.' AND "LastName" = 'Luffy' LIMIT 1;
    
    IF luffy_id IS NOT NULL THEN
        INSERT INTO "CharacterAbilityHistory" (id, "characterId", "Hakis", "FromChapter", "CreatedAt") VALUES
        (uuid_generate_v4(), luffy_id, ARRAY[]::"Haki"[], 1, NOW());
    END IF;
END $$;

-- Display statistics
SELECT 
    (SELECT COUNT(*) FROM "Character") as total_characters,
    (SELECT COUNT(*) FROM "Crew") as total_crews,
    (SELECT COUNT(*) FROM "DevilFruit") as total_devil_fruits,
    (SELECT COUNT(*) FROM "Island") as total_islands,
    (SELECT COUNT(*) FROM "Arc") as total_arcs;

-- Show the inserted characters
SELECT "Name", "LastName", "Bounty", "Role" FROM "Character";