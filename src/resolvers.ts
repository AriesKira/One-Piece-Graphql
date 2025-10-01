import { PrismaClient } from "@prisma/client";

const prisma = new PrismaClient();

export const resolvers = {
  Query: {
    // ================== Characters ==================
    characters: async () => {
      return prisma.character.findMany({
        include: {
          Abilities: {
            include: { DevilFruits: true, Weapons: true },
          },
          Crew: true,
          History: true,
          CharacterAbilityHistory: true,
          RelationsAsA: true, // Changed from Relations
          RelationsAsB: true, // Changed from RelatedBy
        },
      });
    },
    character: async (_: any, args: { id: string }) => {
      return prisma.character.findUnique({
        where: { id: args.id },
        include: {
          Abilities: {
            include: { DevilFruits: true, Weapons: true },
          },
          Crew: true,
          History: true,
          CharacterAbilityHistory: true,
          RelationsAsA: true, // Changed from Relations
          RelationsAsB: true, // Changed from RelatedBy
        },
      });
    },

    // ================== Arcs ==================
    arcs: async () => prisma.arc.findMany({ include: { Characters: true, Islands: true } }),
    arc: async (_: any, args: { id: string }) =>
      prisma.arc.findUnique({ where: { id: args.id }, include: { Characters: true, Islands: true } }),

    // ================== Sagas ==================
    sagas: async () => prisma.saga.findMany({ include: { Arcs: true } }),
    saga: async (_: any, args: { id: string }) =>
      prisma.saga.findUnique({ where: { id: args.id }, include: { Arcs: true } }),

    // ================== Crews ==================
    crews: async () => prisma.crew.findMany({ include: { Boats: true } }),
    crew: async (_: any, args: { id: string }) =>
      prisma.crew.findUnique({ where: { id: args.id }, include: { Boats: true } }),

    // ================== Islands ==================
    islands: async () => prisma.island.findMany({ include: { Countries: true } }),
    island: async (_: any, args: { id: string }) =>
      prisma.island.findUnique({ where: { id: args.id }, include: { Countries: true } }),

    // ================== Countries ==================
    countries: async () => prisma.country.findMany({ include: { Cities: true, Crew: true, Leader: true } }),
    country: async (_: any, args: { id: string }) =>
      prisma.country.findUnique({ where: { id: args.id }, include: { Cities: true, Crew: true, Leader: true } }),
  },

  // ================== Optional: Nested resolvers ==================
  Character: {
    // These resolvers now use the correct field names
    RelatedBy: (parent: any) => parent.RelationsAsB,
    Relations: (parent: any) => parent.RelationsAsA,
    Abilities: (parent: any) => parent.Abilities,
  },

  CharacterRelation: {
    CharacterA: (parent: any) =>
      prisma.character.findUnique({ where: { id: parent.characterAId } }),
    CharacterB: (parent: any) =>
      prisma.character.findUnique({ where: { id: parent.characterBId } }),
  },

  CharacterAbilityHistory: {
    DevilFruits: (parent: any) =>
      prisma.devilFruit.findMany({ where: { id: { in: parent.DevilFruits?.map((d: any) => d.id) || [] } } }),
    Weapons: (parent: any) =>
      prisma.weapon.findMany({ where: { id: { in: parent.Weapons?.map((w: any) => w.id) || [] } } }),
  },
};