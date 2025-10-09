import { gql } from "apollo-server";

export const Country = gql`
  type Country {
    id: ID!
    Name: String!
    Cities: [City!]!
    CityNames: [String!]! # Champ pratique si on ne veut que les noms
    Leader: Character
    Faction: Faction!
    Crew: Crew
  }
`;
