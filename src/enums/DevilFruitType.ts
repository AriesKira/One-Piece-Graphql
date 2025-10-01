import { gql } from "apollo-server";

export const DevilFruitType = gql`
  enum DevilFruitType {
    PARAMECIA
    ZOAN
    LOGIA
  }
`;
