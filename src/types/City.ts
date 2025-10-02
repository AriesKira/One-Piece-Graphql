import { gql } from "apollo-server";

export const City = gql`
  type City {
    id: ID!
    Name: String!
  }
`;
