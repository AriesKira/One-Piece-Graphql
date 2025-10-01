import { gql } from "apollo-server";

export const Arc = gql`
  type Arc {
    id: ID!
    Name: String!
    Characters: [Character!]!
    Chapters: [Int!]!
    Islands: [Island!]!
  }
`;
