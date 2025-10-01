import { gql } from "apollo-server";

export const Status = gql`
  enum Status {
    DEAD
    ALIVE
    UNKNOWN
  }
`;
