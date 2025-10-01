import { gql } from "apollo-server";

export const CharacterHistory = gql`
  type CharacterHistory {
    id: ID!
    Faction: Faction!
    Role: Role
    Crew: Crew
    FromChapter: Int!
    ToChapter: Int
    CreatedAt: String!
  }
`;
