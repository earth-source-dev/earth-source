import { AuthConfig } from "convex/server";

export default {
  providers: [
    {
      type: "customJwt",
      issuer: "https://dev-74866m3gl2zy70ly.us.auth0.com/",
      applicationID: "https://com.example.archaeoSight2",
      jwks: "https://dev-74866m3gl2zy70ly.us.auth0.com/.well-known/jwks.json",
      algorithm: "RS256",
    },
  ],
} satisfies AuthConfig;