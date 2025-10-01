import { gql } from "apollo-server";

export const Ability = gql`
  type Ability {
    id: ID!
    DevilFruits: [DevilFruit!]!
    Hakis: [Haki!]!
    Weapons: [Weapon!]!
  }
`;
