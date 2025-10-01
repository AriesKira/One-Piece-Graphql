import { gql } from "apollo-server";

export const Role = gql`
  enum Role {
    CAPTAIN
    FIRST_MATE
    CREWMATE
    DOCTOR
    COOK
    SNIPER
    SWORDSMAN
    NAVIGATOR

    ADMIRAL
    VICE_ADMIRAL
    REAR_ADMIRAL
    FLEET_ADMIRAL
    COMMANDER
    MARINE_OFFICER

    OTHER
  }
`;
