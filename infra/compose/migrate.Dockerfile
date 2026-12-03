FROM denoland/deno:2.9.8@sha256:a0d88a7fcbd44f062cba2748e19df67d30290ad12aa203c7c1e0b12462c483f0 AS deno
FROM postgres:17.12-bookworm@sha256:1eff563f6c868b9b433566e9f3cf6e5c79fbd3b95bf70ec7277d376cdbfc50d7
COPY --from=deno /usr/bin/deno /usr/local/bin/deno
WORKDIR /app
COPY tools/db-migrate.mjs tools/migrations.mjs ./tools/
COPY modules ./modules
COPY infra/compose/staging-bootstrap.sql infra/compose/staging-seed.sql infra/compose/migrate.sh ./
ENTRYPOINT ["sh", "/app/migrate.sh"]
