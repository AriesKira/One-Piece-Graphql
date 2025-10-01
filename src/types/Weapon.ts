import { gql } from "apollo-server";

export const Weapon = gql`
  type Weapon {
    id: ID!
    Name: String!
    Type: WeaponType!
    Description: String
  }
`;
