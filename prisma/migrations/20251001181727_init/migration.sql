-- CreateEnum
CREATE TYPE "public"."Faction" AS ENUM ('PIRATE', 'MARINE', 'GOVERNMENT', 'REVOLUTIONARY', 'CIVILIAN');

-- CreateEnum
CREATE TYPE "public"."Race" AS ENUM ('HUMAN', 'FISHMAN', 'MERFOLK', 'GIANT', 'MINK', 'DWARF', 'LONGARM', 'LONGLEG', 'SNAKENECK', 'THREEEYE', 'KINOKOBITO', 'LUNARIAN', 'FAIRY', 'WOTAN', 'SPACEPIRATE', 'CENTAUR', 'SATYR', 'HARPY', 'TOY', 'HOMIE', 'AUTOMATA', 'CYBORG', 'ZOMBIE', 'CLONE', 'MODIFIEDHUMAN', 'OKAMA', 'WORLDNOBLE', 'NOMAD', 'KUMATE', 'TORINO', 'KUJA', 'OHARAN');

-- CreateEnum
CREATE TYPE "public"."Role" AS ENUM ('CAPTAIN', 'FIRST_MATE', 'CREWMATE', 'DOCTOR', 'COOK', 'SNIPER', 'SWORDSMAN', 'NAVIGATOR', 'OTHER');

-- CreateEnum
CREATE TYPE "public"."Status" AS ENUM ('DEAD', 'ALIVE', 'UNKNOWN');

-- CreateEnum
CREATE TYPE "public"."Climat" AS ENUM ('TROPICAL', 'DESERT', 'TEMPERATE', 'ARCTIC', 'MOUNTAIN', 'VOLCANIC');

-- CreateEnum
CREATE TYPE "public"."CrewStatus" AS ENUM ('ACTIVE', 'INACTIVE', 'DISSOLVED');

-- CreateEnum
CREATE TYPE "public"."BoatStatus" AS ENUM ('DOCKED', 'SAILING', 'SUNK', 'REPAIRING', 'DESTROYED');

-- CreateEnum
CREATE TYPE "public"."DevilFruitType" AS ENUM ('PARAMECIA', 'ZOAN', 'LOGIA');

-- CreateEnum
CREATE TYPE "public"."WeaponType" AS ENUM ('SWORD', 'SPEAR', 'GUN', 'STAFF', 'OTHER');

-- CreateEnum
CREATE TYPE "public"."RelationshipType" AS ENUM ('FAMILY', 'FRIEND', 'RIVAL', 'MENTOR', 'ALLY', 'ENEMY', 'OTHER');

-- CreateEnum
CREATE TYPE "public"."Haki" AS ENUM ('OBSERVATION', 'ARMAMENT', 'CONQUEROR');

-- CreateEnum
CREATE TYPE "public"."Region" AS ENUM ('EAST_BLUE', 'WEST_BLUE', 'NORTH_BLUE', 'SOUTH_BLUE', 'GRAND_LINE', 'NEW_WORLD', 'RED_LINE', 'OTHER');

-- CreateTable
CREATE TABLE "public"."Saga" (
    "id" TEXT NOT NULL,
    "Name" TEXT NOT NULL,

    CONSTRAINT "Saga_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Arc" (
    "id" TEXT NOT NULL,
    "Name" TEXT NOT NULL,
    "sagaId" TEXT NOT NULL,
    "Chapters" INTEGER[],

    CONSTRAINT "Arc_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Character" (
    "id" TEXT NOT NULL,
    "Name" TEXT NOT NULL,
    "LastName" TEXT NOT NULL,
    "Birthday" TIMESTAMP(3) NOT NULL,
    "Description" TEXT NOT NULL,
    "Bounty" INTEGER,
    "Race" "public"."Race" NOT NULL,
    "Faction" "public"."Faction" NOT NULL,
    "Role" "public"."Role" NOT NULL,
    "Status" "public"."Status" NOT NULL,
    "arcId" TEXT,
    "abilityId" TEXT NOT NULL,
    "crewId" TEXT,
    "locationId" TEXT NOT NULL,

    CONSTRAINT "Character_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."CharacterHistory" (
    "id" TEXT NOT NULL,
    "characterId" TEXT NOT NULL,
    "Faction" "public"."Faction" NOT NULL,
    "Role" "public"."Role",
    "FromChapter" INTEGER NOT NULL,
    "ToChapter" INTEGER,
    "CreatedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "crewId" TEXT,

    CONSTRAINT "CharacterHistory_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Location" (
    "id" TEXT NOT NULL,
    "Region" "public"."Region" NOT NULL,

    CONSTRAINT "Location_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Island" (
    "id" TEXT NOT NULL,
    "Name" TEXT NOT NULL,
    "Climat" "public"."Climat"[],
    "IsPopulated" BOOLEAN NOT NULL,
    "arcId" TEXT,
    "locationId" TEXT,

    CONSTRAINT "Island_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Country" (
    "id" TEXT NOT NULL,
    "Name" TEXT NOT NULL,
    "Faction" "public"."Faction" NOT NULL,
    "islandId" TEXT,
    "characterId" TEXT,
    "crewId" TEXT,

    CONSTRAINT "Country_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."City" (
    "id" TEXT NOT NULL,
    "Name" TEXT NOT NULL,
    "countryId" TEXT NOT NULL,

    CONSTRAINT "City_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Crew" (
    "id" TEXT NOT NULL,
    "Name" TEXT NOT NULL,
    "Status" "public"."CrewStatus" NOT NULL,

    CONSTRAINT "Crew_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Boat" (
    "id" TEXT NOT NULL,
    "Name" TEXT NOT NULL,
    "Status" "public"."BoatStatus" NOT NULL,
    "crewId" TEXT,

    CONSTRAINT "Boat_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Ability" (
    "id" TEXT NOT NULL,
    "Hakis" "public"."Haki"[],

    CONSTRAINT "Ability_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."DevilFruit" (
    "id" TEXT NOT NULL,
    "Name" TEXT NOT NULL,
    "Type" "public"."DevilFruitType" NOT NULL,
    "Description" TEXT NOT NULL,
    "Awakened" BOOLEAN NOT NULL,
    "abilityId" TEXT,

    CONSTRAINT "DevilFruit_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."Weapon" (
    "id" TEXT NOT NULL,
    "Name" TEXT NOT NULL,
    "Type" "public"."WeaponType" NOT NULL,
    "Description" TEXT,
    "abilityId" TEXT,

    CONSTRAINT "Weapon_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."CharacterRelation" (
    "id" TEXT NOT NULL,
    "characterAId" TEXT NOT NULL,
    "characterBId" TEXT NOT NULL,
    "CreatedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "CharacterRelation_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."CharacterRelationHistory" (
    "id" TEXT NOT NULL,
    "relationId" TEXT NOT NULL,
    "Type" "public"."RelationshipType" NOT NULL,
    "FromChapter" INTEGER NOT NULL,
    "ToChapter" INTEGER,
    "CreatedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "CharacterRelationHistory_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."CharacterAbilityHistory" (
    "id" TEXT NOT NULL,
    "characterId" TEXT NOT NULL,
    "Hakis" "public"."Haki"[],
    "FromChapter" INTEGER NOT NULL,
    "ToChapter" INTEGER,
    "CreatedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "CharacterAbilityHistory_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."_CharacterDevilFruits" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_CharacterDevilFruits_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateTable
CREATE TABLE "public"."_CharacterWeapons" (
    "A" TEXT NOT NULL,
    "B" TEXT NOT NULL,

    CONSTRAINT "_CharacterWeapons_AB_pkey" PRIMARY KEY ("A","B")
);

-- CreateIndex
CREATE INDEX "_CharacterDevilFruits_B_index" ON "public"."_CharacterDevilFruits"("B");

-- CreateIndex
CREATE INDEX "_CharacterWeapons_B_index" ON "public"."_CharacterWeapons"("B");

-- AddForeignKey
ALTER TABLE "public"."Arc" ADD CONSTRAINT "Arc_sagaId_fkey" FOREIGN KEY ("sagaId") REFERENCES "public"."Saga"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Character" ADD CONSTRAINT "Character_abilityId_fkey" FOREIGN KEY ("abilityId") REFERENCES "public"."Ability"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Character" ADD CONSTRAINT "Character_crewId_fkey" FOREIGN KEY ("crewId") REFERENCES "public"."Crew"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Character" ADD CONSTRAINT "Character_locationId_fkey" FOREIGN KEY ("locationId") REFERENCES "public"."Location"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Character" ADD CONSTRAINT "Character_arcId_fkey" FOREIGN KEY ("arcId") REFERENCES "public"."Arc"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."CharacterHistory" ADD CONSTRAINT "CharacterHistory_characterId_fkey" FOREIGN KEY ("characterId") REFERENCES "public"."Character"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."CharacterHistory" ADD CONSTRAINT "CharacterHistory_crewId_fkey" FOREIGN KEY ("crewId") REFERENCES "public"."Crew"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Island" ADD CONSTRAINT "Island_arcId_fkey" FOREIGN KEY ("arcId") REFERENCES "public"."Arc"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Island" ADD CONSTRAINT "Island_locationId_fkey" FOREIGN KEY ("locationId") REFERENCES "public"."Location"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Country" ADD CONSTRAINT "Country_characterId_fkey" FOREIGN KEY ("characterId") REFERENCES "public"."Character"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Country" ADD CONSTRAINT "Country_crewId_fkey" FOREIGN KEY ("crewId") REFERENCES "public"."Crew"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Country" ADD CONSTRAINT "Country_islandId_fkey" FOREIGN KEY ("islandId") REFERENCES "public"."Island"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."City" ADD CONSTRAINT "City_countryId_fkey" FOREIGN KEY ("countryId") REFERENCES "public"."Country"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Boat" ADD CONSTRAINT "Boat_crewId_fkey" FOREIGN KEY ("crewId") REFERENCES "public"."Crew"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."DevilFruit" ADD CONSTRAINT "DevilFruit_abilityId_fkey" FOREIGN KEY ("abilityId") REFERENCES "public"."Ability"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."Weapon" ADD CONSTRAINT "Weapon_abilityId_fkey" FOREIGN KEY ("abilityId") REFERENCES "public"."Ability"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."CharacterRelation" ADD CONSTRAINT "CharacterRelation_characterAId_fkey" FOREIGN KEY ("characterAId") REFERENCES "public"."Character"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."CharacterRelation" ADD CONSTRAINT "CharacterRelation_characterBId_fkey" FOREIGN KEY ("characterBId") REFERENCES "public"."Character"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."CharacterRelationHistory" ADD CONSTRAINT "CharacterRelationHistory_relationId_fkey" FOREIGN KEY ("relationId") REFERENCES "public"."CharacterRelation"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."CharacterAbilityHistory" ADD CONSTRAINT "CharacterAbilityHistory_characterId_fkey" FOREIGN KEY ("characterId") REFERENCES "public"."Character"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."_CharacterDevilFruits" ADD CONSTRAINT "_CharacterDevilFruits_A_fkey" FOREIGN KEY ("A") REFERENCES "public"."CharacterAbilityHistory"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."_CharacterDevilFruits" ADD CONSTRAINT "_CharacterDevilFruits_B_fkey" FOREIGN KEY ("B") REFERENCES "public"."DevilFruit"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."_CharacterWeapons" ADD CONSTRAINT "_CharacterWeapons_A_fkey" FOREIGN KEY ("A") REFERENCES "public"."CharacterAbilityHistory"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "public"."_CharacterWeapons" ADD CONSTRAINT "_CharacterWeapons_B_fkey" FOREIGN KEY ("B") REFERENCES "public"."Weapon"("id") ON DELETE CASCADE ON UPDATE CASCADE;
