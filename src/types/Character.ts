import { gql } from "apollo-server";

export const Character = gql`
  type Character {
    id: ID!
    Name: String!
    LastName: String!
    Birthday: String!
    Description: String!
    Bounty: String
    Race: Race!
    Faction: Faction!
    Abilities: Ability!
    Crew: Crew
    Role: Role!
    Status: Status!
    BirthPlace: Location!
    History: [CharacterHistory!]!
    AbilityHistory: [CharacterAbilityHistory!]!
    Relations: [CharacterRelation!]!
    RelatedBy: [CharacterRelation!]!
  }
`;
