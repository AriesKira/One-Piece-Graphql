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

  Mutation: {
    // ================== Character Mutations ==================
    createCharacter: async (_: any, args: { input: any }) => {
      return prisma.character.create({
        data: args.input,
        include: {
          Abilities: { include: { DevilFruits: true, Weapons: true } },
          Crew: true,
          BirthPlace: true,
        },
      });
    },

    updateCharacter: async (_: any, args: { id: string; input: any }) => {
      return prisma.character.update({
        where: { id: args.id },
        data: args.input,
        include: {
          Abilities: { include: { DevilFruits: true, Weapons: true } },
          Crew: true,
          BirthPlace: true,
        },
      });
    },

    deleteCharacter: async (_: any, args: { id: string }) => {
      try {
        await prisma.character.delete({ where: { id: args.id } });
        return true;
      } catch {
        return false;
      }
    },

    // ================== Crew Mutations ==================
    createCrew: async (_: any, args: { input: any }) => {
      return prisma.crew.create({
        data: args.input,
        include: { Boats: true, Character: true },
      });
    },

    updateCrew: async (_: any, args: { id: string; input: any }) => {
      return prisma.crew.update({
        where: { id: args.id },
        data: args.input,
        include: { Boats: true, Character: true },
      });
    },

    deleteCrew: async (_: any, args: { id: string }) => {
      try {
        await prisma.crew.delete({ where: { id: args.id } });
        return true;
      } catch {
        return false;
      }
    },

    // ================== Saga & Arc Mutations ==================
    createSaga: async (_: any, args: { input: any }) => {
      return prisma.saga.create({
        data: args.input,
        include: { Arcs: true },
      });
    },

    updateSaga: async (_: any, args: { id: string; input: any }) => {
      return prisma.saga.update({
        where: { id: args.id },
        data: args.input,
        include: { Arcs: true },
      });
    },

    deleteSaga: async (_: any, args: { id: string }) => {
      try {
        await prisma.saga.delete({ where: { id: args.id } });
        return true;
      } catch {
        return false;
      }
    },

    createArc: async (_: any, args: { input: any }) => {
      return prisma.arc.create({
        data: {
          ...args.input,
          Chapters: args.input.Chapters || [],
        },
        include: { Characters: true, Islands: true, Saga: true },
      });
    },

    updateArc: async (_: any, args: { id: string; input: any }) => {
      return prisma.arc.update({
        where: { id: args.id },
        data: args.input,
        include: { Characters: true, Islands: true, Saga: true },
      });
    },

    deleteArc: async (_: any, args: { id: string }) => {
      try {
        await prisma.arc.delete({ where: { id: args.id } });
        return true;
      } catch {
        return false;
      }
    },

    // ================== Location Mutations ==================
    createLocation: async (_: any, args: { input: any }) => {
      return prisma.location.create({
        data: args.input,
        include: { Islands: true },
      });
    },

    updateLocation: async (_: any, args: { id: string; input: any }) => {
      return prisma.location.update({
        where: { id: args.id },
        data: args.input,
        include: { Islands: true },
      });
    },

    deleteLocation: async (_: any, args: { id: string }) => {
      try {
        await prisma.location.delete({ where: { id: args.id } });
        return true;
      } catch {
        return false;
      }
    },

    createIsland: async (_: any, args: { input: any }) => {
      return prisma.island.create({
        data: {
          ...args.input,
          Climat: args.input.Climat || [],
        },
        include: { Countries: true, Arc: true, Location: true },
      });
    },

    updateIsland: async (_: any, args: { id: string; input: any }) => {
      return prisma.island.update({
        where: { id: args.id },
        data: args.input,
        include: { Countries: true, Arc: true, Location: true },
      });
    },

    deleteIsland: async (_: any, args: { id: string }) => {
      try {
        await prisma.island.delete({ where: { id: args.id } });
        return true;
      } catch {
        return false;
      }
    },

    createCountry: async (_: any, args: { input: any }) => {
      return prisma.country.create({
        data: args.input,
        include: { Cities: true, Leader: true, Crew: true, Island: true },
      });
    },

    updateCountry: async (_: any, args: { id: string; input: any }) => {
      return prisma.country.update({
        where: { id: args.id },
        data: args.input,
        include: { Cities: true, Leader: true, Crew: true, Island: true },
      });
    },

    deleteCountry: async (_: any, args: { id: string }) => {
      try {
        await prisma.country.delete({ where: { id: args.id } });
        return true;
      } catch {
        return false;
      }
    },

    createCity: async (_: any, args: { input: any }) => {
      return prisma.city.create({
        data: args.input,
        include: { Country: true },
      });
    },

    updateCity: async (_: any, args: { id: string; input: any }) => {
      return prisma.city.update({
        where: { id: args.id },
        data: args.input,
        include: { Country: true },
      });
    },

    deleteCity: async (_: any, args: { id: string }) => {
      try {
        await prisma.city.delete({ where: { id: args.id } });
        return true;
      } catch {
        return false;
      }
    },

    // ================== Ability & Equipment Mutations ==================
    createAbility: async (_: any, args: { input: any }) => {
      return prisma.ability.create({
        data: {
          ...args.input,
          Hakis: args.input.Hakis || [],
        },
        include: { DevilFruits: true, Weapons: true, Character: true },
      });
    },

    updateAbility: async (_: any, args: { id: string; input: any }) => {
      return prisma.ability.update({
        where: { id: args.id },
        data: args.input,
        include: { DevilFruits: true, Weapons: true, Character: true },
      });
    },

    deleteAbility: async (_: any, args: { id: string }) => {
      try {
        await prisma.ability.delete({ where: { id: args.id } });
        return true;
      } catch {
        return false;
      }
    },

    createDevilFruit: async (_: any, args: { input: any }) => {
      return prisma.devilFruit.create({
        data: args.input,
      });
    },

    updateDevilFruit: async (_: any, args: { id: string; input: any }) => {
      return prisma.devilFruit.update({
        where: { id: args.id },
        data: args.input,
      });
    },

    deleteDevilFruit: async (_: any, args: { id: string }) => {
      try {
        await prisma.devilFruit.delete({ where: { id: args.id } });
        return true;
      } catch {
        return false;
      }
    },

    createWeapon: async (_: any, args: { input: any }) => {
      return prisma.weapon.create({
        data: args.input,
      });
    },

    updateWeapon: async (_: any, args: { id: string; input: any }) => {
      return prisma.weapon.update({
        where: { id: args.id },
        data: args.input,
      });
    },

    deleteWeapon: async (_: any, args: { id: string }) => {
      try {
        await prisma.weapon.delete({ where: { id: args.id } });
        return true;
      } catch {
        return false;
      }
    },

    // ================== Boat Mutations ==================
    createBoat: async (_: any, args: { input: any }) => {
      return prisma.boat.create({
        data: args.input,
        include: { Crew: true },
      });
    },

    updateBoat: async (_: any, args: { id: string; input: any }) => {
      return prisma.boat.update({
        where: { id: args.id },
        data: args.input,
        include: { Crew: true },
      });
    },

    deleteBoat: async (_: any, args: { id: string }) => {
      try {
        await prisma.boat.delete({ where: { id: args.id } });
        return true;
      } catch {
        return false;
      }
    },

    // ================== Relation Mutations ==================
    createCharacterRelation: async (_: any, args: { input: any }) => {
      const { Type, FromChapter, ...relationData } = args.input;
      
      // Créer la relation et son historique en une seule transaction
      return prisma.characterRelation.create({
        data: {
          ...relationData,
          History: {
            create: {
              Type,
              FromChapter,
            },
          },
        },
        include: {
          CharacterA: true,
          CharacterB: true,
          History: true,
        },
      });
    },

    updateCharacterRelation: async (_: any, args: { id: string; input: any }) => {
      return prisma.characterRelation.update({
        where: { id: args.id },
        data: args.input,
        include: {
          CharacterA: true,
          CharacterB: true,
          History: true,
        },
      });
    },

    deleteCharacterRelation: async (_: any, args: { id: string }) => {
      try {
        await prisma.characterRelation.delete({ where: { id: args.id } });
        return true;
      } catch {
        return false;
      }
    },

    // ================== History Mutations ==================
    createCharacterHistory: async (_: any, args: { input: any }) => {
      return prisma.characterHistory.create({
        data: args.input,
        include: { Character: true, Crew: true },
      });
    },

    createCharacterAbilityHistory: async (_: any, args: { input: any }) => {
      const { devilFruitIds, weaponIds, ...data } = args.input;
      
      return prisma.characterAbilityHistory.create({
        data: {
          ...data,
          DevilFruits: devilFruitIds ? { connect: devilFruitIds.map((id: string) => ({ id })) } : undefined,
          Weapons: weaponIds ? { connect: weaponIds.map((id: string) => ({ id })) } : undefined,
          Hakis: data.Hakis || [],
        },
        include: {
          Character: true,
          DevilFruits: true,
          Weapons: true,
        },
      });
    },
  },
};