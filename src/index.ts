import { server } from "./server";

async function start() {
  try {
    const { url } = await server.listen({ port: 4000 });
    console.log(`🚀 Serveur GraphQL lancé sur ${url}`);
  } catch (err) {
    console.error("❌ Erreur au lancement du serveur :", err);
  }
}

start();