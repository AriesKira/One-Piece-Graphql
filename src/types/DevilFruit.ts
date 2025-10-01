import { gql } from "apollo-server";

export const DevilFruit = gql`
  type DevilFruit {
    id: ID!
    Name: String!
    Type: DevilFruitType!
    Description: String!
    Awakened: Boolean!
  }
`;
