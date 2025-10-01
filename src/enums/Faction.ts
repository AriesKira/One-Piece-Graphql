import { gql } from "apollo-server";

export const Faction = gql`
  enum Faction {
    PIRATE
    MARINE
    GOVERNMENT
    REVOLUTIONARY
    CIVILIAN
  }
`;
