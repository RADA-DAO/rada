FROM denoland/deno:2.9.9@sha256:e67caa938875cd44bfa65eb1eca61b5a3f8468da63180d0bdbec293523af3458 AS deno
FROM postgres:17.11-bookworm@sha256:3645570cccdfa447589da9f57dd740faa29b30938e861289a5574b6ca6b03826
COPY --from=deno /usr/bin/deno /usr/local/bin/deno
WORKDIR /app
COPY tools/db-migrate.mjs tools/migrations.mjs ./tools/
COPY modules ./modules
COPY infra/compose/staging-bootstrap.sql infra/compose/staging-seed.sql infra/compose/migrate.sh ./
ENTRYPOINT ["sh", "/app/migrate.sh"]
