import { gql } from "apollo-server";

export const RelationshipType = gql`
  enum RelationshipType {
    FAMILY
    FRIEND
    RIVAL
    MENTOR
    ALLY
    ENEMY
    OTHER
  }
`;
