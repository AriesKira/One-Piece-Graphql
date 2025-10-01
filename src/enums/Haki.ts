import { gql } from "apollo-server";

export const Haki = gql`
  enum Haki {
    OBSERVATION
    ARMAMENT
    CONQUEROR
  }
`;
