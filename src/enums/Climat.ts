import { gql } from "apollo-server";

export const Climat = gql`
  enum Climat {
    TROPICAL
    DESERT
    TEMPERATE
    ARCTIC
    MOUNTAIN
    VOLCANIC
  }
`;
