import { gql } from "apollo-server";

export const CharacterRelationHistory = gql`
  type CharacterRelationHistory {
    id: ID!
    Type: RelationshipType!
    FromChapter: Int!
    ToChapter: Int
    CreatedAt: String!
  }
`;
