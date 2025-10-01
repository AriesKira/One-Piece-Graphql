import { gql } from "apollo-server";

export const WeaponType = gql`
  enum WeaponType {
    SWORD
    SPEAR
    GUN
    STAFF
    OTHER
  }
`;
