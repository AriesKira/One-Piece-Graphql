import { gql } from "apollo-server";

// Import the actual exported variables from each file
import { Faction } from "./enums/Faction";
import { Race } from "./enums/Race";
import { Role } from "./enums/Role";
import { Status } from "./enums/Status";
import { Climat } from "./enums/Climat";
import { CrewStatus } from "./enums/CrewStatus";
import { BoatStatus } from "./enums/BoatStatus";
import { DevilFruitType } from "./enums/DevilFruitType";
import { WeaponType } from "./enums/WeaponType";
import { RelationshipType } from "./enums/RelationshipType";

import { Character } from "./types/Character";
import { CharacterHistory } from "./types/CharacterHistory";
import { CharacterAbilityHistory } from "./types/CharacterAbilityHistory";
import { CharacterRelation } from "./types/CharacterRelation";
import { CharacterRelationHistory } from "./types/CharacterRelationHistory";
import { Ability } from "./types/Ability";
import { DevilFruit } from "./types/DevilFruit";
import { Haki } from "./enums/Haki";
import { Weapon } from "./types/Weapon";
import { Saga } from "./types/Saga";
import { Arc } from "./types/Arc";
import { Crew } from "./types/Crew";
import { Boat } from "./types/Boat";
import { Location } from "./types/Location";
import { Island } from "./types/Island";
import { Country } from "./types/Country";

export const typeDefs = [
  Faction,
  Race,
  Role,
  Status,
  Climat,
  CrewStatus,
  BoatStatus,
  DevilFruitType,
  WeaponType,
  RelationshipType,
  Character,
  CharacterHistory,
  CharacterAbilityHistory,
  CharacterRelation,
  CharacterRelationHistory,
  Ability,
  DevilFruit,
  Haki,
  Weapon,
  Saga,
  Arc,
  Crew,
  Boat,
  Location,
  Island,
  Country,
  gql`
    type Query {
      characters: [Character!]!
      character(id: ID!): Character
      arcs: [Arc!]!
      arc(id: ID!): Arc
      sagas: [Saga!]!
      saga(id: ID!): Saga
      crews: [Crew!]!
      crew(id: ID!): Crew
      islands: [Island!]!
      island(id: ID!): Island
      countries: [Country!]!
      country(id: ID!): Country
    }
  `
];