import { gql } from "apollo-server";

export const Crew = gql`
  type Crew {
    id: ID!
    Name: String!
    Boats: [Boat!]!
    Status: CrewStatus!
  }
`;
