import { gql } from "apollo-server";

export const CharacterAbilityHistory = gql`
  type CharacterAbilityHistory {
    id: ID!
    DevilFruits: [DevilFruit!]!
    Hakis: [Haki!]!
    Weapons: [Weapon!]!
    FromChapter: Int!
    ToChapter: Int
    CreatedAt: String!
  }
`;
