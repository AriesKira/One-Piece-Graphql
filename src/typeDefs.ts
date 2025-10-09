import { gql } from "apollo-server";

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
import { City } from "./types/City";
import { Region } from "./enums/Region";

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
  City,
  Region,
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
      locations: [Location!]!
      location(id: ID!): Location
      abilities: [Ability!]!
      ability(id: ID!): Ability
      boats: [Boat!]!
      boat(id: ID!): Boat
      devilFruits: [DevilFruit!]!
      devilFruit(id: ID!): DevilFruit
      weapons: [Weapon!]!
      weapon(id: ID!): Weapon
      cities: [City!]!
      city(id: ID!): City
    },

    type Mutation {
      # ================== Character Mutations ==================
      createCharacter(input: CreateCharacterInput!): Character!
      updateCharacter(id: ID!, input: UpdateCharacterInput!): Character
      deleteCharacter(id: ID!): Boolean

      # ================== Crew Mutations ==================
      createCrew(input: CreateCrewInput!): Crew!
      updateCrew(id: ID!, input: UpdateCrewInput!): Crew
      deleteCrew(id: ID!): Boolean

      # ================== Saga & Arc Mutations ==================
      createSaga(input: CreateSagaInput!): Saga!
      updateSaga(id: ID!, input: UpdateSagaInput!): Saga
      deleteSaga(id: ID!): Boolean

      createArc(input: CreateArcInput!): Arc!
      updateArc(id: ID!, input: UpdateArcInput!): Arc
      deleteArc(id: ID!): Boolean

      # ================== Location Mutations ==================
      createLocation(input: CreateLocationInput!): Location!
      updateLocation(id: ID!, input: UpdateLocationInput!): Location
      deleteLocation(id: ID!): Boolean

      createIsland(input: CreateIslandInput!): Island!
      updateIsland(id: ID!, input: UpdateIslandInput!): Island
      deleteIsland(id: ID!): Boolean

      createCountry(input: CreateCountryInput!): Country!
      updateCountry(id: ID!, input: UpdateCountryInput!): Country
      deleteCountry(id: ID!): Boolean

      createCity(input: CreateCityInput!): City!
      updateCity(id: ID!, input: UpdateCityInput!): City
      deleteCity(id: ID!): Boolean

      # ================== Ability & Equipment Mutations ==================
      createAbility(input: CreateAbilityInput!): Ability!
      updateAbility(id: ID!, input: UpdateAbilityInput!): Ability
      deleteAbility(id: ID!): Boolean

      createDevilFruit(input: CreateDevilFruitInput!): DevilFruit!
      updateDevilFruit(id: ID!, input: UpdateDevilFruitInput!): DevilFruit
      deleteDevilFruit(id: ID!): Boolean

      createWeapon(input: CreateWeaponInput!): Weapon!
      updateWeapon(id: ID!, input: UpdateWeaponInput!): Weapon
      deleteWeapon(id: ID!): Boolean

      # ================== Boat Mutations ==================
      createBoat(input: CreateBoatInput!): Boat!
      updateBoat(id: ID!, input: UpdateBoatInput!): Boat
      deleteBoat(id: ID!): Boolean

      # ================== Relation Mutations ==================
      createCharacterRelation(input: CreateCharacterRelationInput!): CharacterRelation!
      updateCharacterRelation(id: ID!, input: UpdateCharacterRelationInput!): CharacterRelation
      deleteCharacterRelation(id: ID!): Boolean

      # ================== History Mutations ==================
      createCharacterHistory(input: CreateCharacterHistoryInput!): CharacterHistory!
      createCharacterAbilityHistory(input: CreateCharacterAbilityHistoryInput!): CharacterAbilityHistory!
    }

    # ================== Input Types ==================

    input CreateCharacterInput {
      Name: String!
      LastName: String!
      Birthday: String!
      Description: String!
      Bounty: String
      Race: Race!
      Faction: Faction!
      Role: Role!
      Status: Status!
      abilityId: String!
      crewId: String
      locationId: String!
      arcId: String
    }

    input UpdateCharacterInput {
      Name: String
      LastName: String
      Birthday: String!
      Description: String
      Bounty: String
      Race: Race
      Faction: Faction
      Role: Role
      Status: Status
      abilityId: String
      crewId: String
      locationId: String
      arcId: String
    }

    input CreateCrewInput {
      Name: String!
      Status: CrewStatus!
    }

    input UpdateCrewInput {
      Name: String
      Status: CrewStatus
    }

    input CreateSagaInput {
      Name: String!
    }

    input UpdateSagaInput {
      Name: String
    }

    input CreateArcInput {
      Name: String!
      sagaId: String!
      Chapters: [Int!]!
    }

    input UpdateArcInput {
      Name: String
      sagaId: String
      Chapters: [Int!]
    }

    input CreateLocationInput {
      Region: Region!
    }

    input UpdateLocationInput {
      Region: Region
    }

    input CreateIslandInput {
      Name: String!
      Climat: [Climat!]!
      IsPopulated: Boolean!
      arcId: String
      locationId: String
    }

    input UpdateIslandInput {
      Name: String
      Climat: [Climat!]
      IsPopulated: Boolean
      arcId: String
      locationId: String
    }

    input CreateCountryInput {
      Name: String!
      Faction: Faction!
      islandId: String
      characterId: String
      crewId: String
    }

    input UpdateCountryInput {
      Name: String
      Faction: Faction
      islandId: String
      characterId: String
      crewId: String
    }

    input CreateCityInput {
      Name: String!
      countryId: String!
    }

    input UpdateCityInput {
      Name: String
      countryId: String
    }

    input CreateAbilityInput {
      Hakis: [Haki!]!
    }

    input UpdateAbilityInput {
      Hakis: [Haki!]
    }

    input CreateDevilFruitInput {
      Name: String!
      Type: DevilFruitType!
      Description: String!
      Awakened: Boolean!
      abilityId: String
    }

    input UpdateDevilFruitInput {
      Name: String
      Type: DevilFruitType
      Description: String
      Awakened: Boolean
      abilityId: String
    }

    input CreateWeaponInput {
      Name: String!
      Type: WeaponType!
      Description: String
      abilityId: String
    }

    input UpdateWeaponInput {
      Name: String
      Type: WeaponType
      Description: String
      abilityId: String
    }

    input CreateBoatInput {
      Name: String!
      Status: BoatStatus!
      crewId: String
    }

    input UpdateBoatInput {
      Name: String
      Status: BoatStatus
      crewId: String
    }

    input CreateCharacterRelationInput {
      characterAId: String!
      characterBId: String!
      Type: RelationshipType!
      FromChapter: Int!
    }

    input UpdateCharacterRelationInput {
      characterAId: String
      characterBId: String
      Type: RelationshipType
      FromChapter: Int
    }

    input CreateCharacterHistoryInput {
      characterId: String!
      Faction: Faction!
      Role: Role
      crewId: String
      FromChapter: Int!
      ToChapter: Int
    }

    input CreateCharacterAbilityHistoryInput {
      characterId: String!
      devilFruitIds: [String!]
      Hakis: [Haki!]
      weaponIds: [String!]
      FromChapter: Int!
      ToChapter: Int
    }
      
  `
];