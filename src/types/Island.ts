import { gql } from "apollo-server";

export const Island = gql`
  type Island {
    id: ID!
    Name: String!
    Countries: [Country!]!
    Climat: [Climat!]!
    IsPopulated: Boolean!
  }
`;
