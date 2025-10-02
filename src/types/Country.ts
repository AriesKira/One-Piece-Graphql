import { gql } from "apollo-server";

export const Country = gql`
  type Country {
    id: ID!
    Name: String!
    Cities: [City!]!
    Leader: Character
    Faction: Faction!
    Crew: Crew
  }
`;
