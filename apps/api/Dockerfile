FROM denoland/deno:2.9.9@sha256:e67caa938875cd44bfa65eb1eca61b5a3f8468da63180d0bdbec293523af3458
WORKDIR /app
COPY apps/api/deno.json apps/api/deno.lock ./apps/api/
COPY apps/api/src ./apps/api/src
COPY modules ./modules
COPY packages/platform-sdk/src/app-manifest.ts ./packages/platform-sdk/src/app-manifest.ts
COPY packages/platform-sdk/src/launcher-layout.ts ./packages/platform-sdk/src/launcher-layout.ts
COPY packages/i18n/locales ./packages/i18n/locales
COPY packages/http ./packages/http
COPY packages/payment-encoding ./packages/payment-encoding
RUN deno cache --frozen --config apps/api/deno.json apps/api/src/main.ts
USER deno
CMD ["run", "--cached-only", "--frozen", "--allow-env", "--allow-net", "--config", "apps/api/deno.json", "apps/api/src/main.ts"]
