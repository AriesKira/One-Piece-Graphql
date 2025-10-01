import { gql } from "apollo-server";

export const CrewStatus = gql`
  enum CrewStatus {
    ACTIVE
    INACTIVE
    DISSOLVED
  }
`;
