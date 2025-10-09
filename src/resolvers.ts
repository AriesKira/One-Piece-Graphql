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
          CharacterAbilityHistory: {
            include: { DevilFruits: true, Weapons: true },
          },
          BirthPlace: true,
          RelationsAsA: true,
          RelationsAsB: true,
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
          CharacterAbilityHistory: {
            include: { DevilFruits: true, Weapons: true },
          },
          BirthPlace: true,
          RelationsAsA: true,
          RelationsAsB: true,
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

    // ================== Locations ==================
    locations: async () => prisma.location.findMany({ include: { Islands: true } }),
    location: async (_: any, args: { id: string }) =>
      prisma.location.findUnique({ where: { id: args.id }, include: { Islands: true } }),

    // ================== Abilities ==================
    abilities: async () =>
      prisma.ability.findMany({ include: { DevilFruits: true, Weapons: true, Character: true } }),
    ability: async (_: any, args: { id: string }) =>
      prisma.ability.findUnique({
        where: { id: args.id },
        include: { DevilFruits: true, Weapons: true, Character: true },
      }),

    // ================== Boats ==================
    boats: async () => prisma.boat.findMany({ include: { Crew: true } }),
    boat: async (_: any, args: { id: string }) =>
      prisma.boat.findUnique({ where: { id: args.id }, include: { Crew: true } }),

    // ================== DevilFruits & Weapons ==================
    devilFruits: async () => prisma.devilFruit.findMany(),
    devilFruit: async (_: any, args: { id: string }) =>
      prisma.devilFruit.findUnique({ where: { id: args.id } }),
    weapons: async () => prisma.weapon.findMany(),
    weapon: async (_: any, args: { id: string }) =>
      prisma.weapon.findUnique({ where: { id: args.id } }),

    // ================== Cities ==================
    cities: async () => prisma.city.findMany(),
    city: async (_: any, args: { id: string }) => prisma.city.findUnique({ where: { id: args.id } }),
  },

  // ================== Optional: Nested resolvers ==================
  Character: {
    RelatedBy: (parent: any) => parent.RelationsAsB ??
      prisma.characterRelation.findMany({ where: { characterBId: parent.id } }),
    Relations: (parent: any) => parent.RelationsAsA ??
      prisma.characterRelation.findMany({ where: { characterAId: parent.id } }),
    Abilities: (parent: any) =>
      parent.Abilities || prisma.ability.findUnique({ where: { id: parent.abilityId } }),
    AbilityHistory: async (parent: any) => {
      if (parent.CharacterAbilityHistory) return parent.CharacterAbilityHistory;
      return prisma.characterAbilityHistory.findMany({
        where: { characterId: parent.id },
        include: { DevilFruits: true, Weapons: true },
      });
    },
    BirthPlace: (parent: any) => parent.BirthPlace || prisma.location.findUnique({ where: { id: parent.locationId } }),
  },

  CharacterRelation: {
    CharacterA: (parent: any) =>
      prisma.character.findUnique({ where: { id: parent.characterAId } }),
    CharacterB: (parent: any) =>
      prisma.character.findUnique({ where: { id: parent.characterBId } }),
    History: (parent: any) =>
      prisma.characterRelationHistory.findMany({ where: { relationId: parent.id } }),
  },

  CharacterAbilityHistory: {
    DevilFruits: async (parent: any) => {
      if (parent.DevilFruits) return parent.DevilFruits;
      const rec = await prisma.characterAbilityHistory.findUnique({
        where: { id: parent.id },
        include: { DevilFruits: true },
      });
      return rec?.DevilFruits || [];
    },
    Weapons: async (parent: any) => {
      if (parent.Weapons) return parent.Weapons;
      const rec = await prisma.characterAbilityHistory.findUnique({
        where: { id: parent.id },
        include: { Weapons: true },
      });
      return rec?.Weapons || [];
    },
  },

  Ability: {
    DevilFruits: (parent: any) => parent.DevilFruits || prisma.devilFruit.findMany({ where: { abilityId: parent.id } }),
    Weapons: (parent: any) => parent.Weapons || prisma.weapon.findMany({ where: { abilityId: parent.id } }),
    Hakis: (parent: any) => parent.Hakis || [], // Enum list stocké inline
  },

  Arc: {
    Characters: (parent: any) => parent.Characters || prisma.character.findMany({ where: { arcId: parent.id } }),
    Islands: (parent: any) => parent.Islands || prisma.island.findMany({ where: { arcId: parent.id } }),
  },

  Saga: {
    Arcs: (parent: any) => parent.Arcs || prisma.arc.findMany({ where: { sagaId: parent.id } }),
  },

  Crew: {
    Boats: (parent: any) => parent.Boats || prisma.boat.findMany({ where: { crewId: parent.id } }),
  },

  Island: {
    Countries: (parent: any) => parent.Countries || prisma.country.findMany({ where: { islandId: parent.id } }),
  },

  Country: {
    Cities: (parent: any) => parent.Cities || prisma.city.findMany({ where: { countryId: parent.id } }),
    CityNames: async (parent: any) => {
      const cities = parent.Cities || await prisma.city.findMany({ where: { countryId: parent.id } });
      return cities.map((c: any) => c.Name);
    },
    Leader: (parent: any) => parent.Leader || (parent.characterId ? prisma.character.findUnique({ where: { id: parent.characterId } }) : null),
    Crew: (parent: any) => parent.Crew || (parent.crewId ? prisma.crew.findUnique({ where: { id: parent.crewId } }) : null),
  },

  Location: {
    Islands: (parent: any) => parent.Islands || prisma.island.findMany({ where: { locationId: parent.id } }),
  },
};