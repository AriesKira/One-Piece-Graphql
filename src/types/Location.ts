import { gql } from "apollo-server";

export const Location = gql`
  type Location {
    id: ID!
    Region: String!
    Islands: [Island!]!
  }
`;
