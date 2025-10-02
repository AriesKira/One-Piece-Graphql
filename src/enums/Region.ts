import { gql } from "apollo-server";

export const Region = gql`
  enum Region {
    EAST_BLUE
    WEST_BLUE
    NORTH_BLUE
    SOUTH_BLUE
    GRAND_LINE
    NEW_WORLD
    RED_LINE
    OTHER
  }
`;
