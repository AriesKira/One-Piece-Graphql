import { gql } from "apollo-server";

export const Saga = gql`
  type Saga {
    id: ID!
    Name: String!
    Arcs: [Arc!]!
  }
`;
