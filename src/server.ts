import { ApolloServer } from "apollo-server";
import { readFileSync } from "fs";
import path from "path";
import { resolvers } from "./resolvers";
import { typeDefs } from "./typeDefs";
import { PrismaClient } from "@prisma/client";


const prisma = new PrismaClient();

export const server = new ApolloServer({
  typeDefs,
  resolvers,
  context: () => ({ prisma }), // dispo dans tous tes resolvers
});
