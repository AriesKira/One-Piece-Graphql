import { gql } from "apollo-server";

export const Boat = gql`
  type Boat {
    id: ID!
    Name: String!
    Status: BoatStatus!
  }
`;
