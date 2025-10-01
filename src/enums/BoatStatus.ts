import { gql } from "apollo-server";

export const BoatStatus = gql`
  enum BoatStatus {
    DOCKED
    SAILING
    SUNK
    REPAIRING
    DESTROYED
  }
`;
