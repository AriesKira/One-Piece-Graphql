import { gql } from "apollo-server";

export const CharacterRelation = gql`
  type CharacterRelation {
    id: ID!
    CharacterA: Character!
    CharacterB: Character!
    History: [CharacterRelationHistory!]!
    CreatedAt: String!
  }
`;
