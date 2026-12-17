# GRC Threat Pipeline

Pulls cyber threat news (RSS), labels it with an AI model, and stores risks in PostgreSQL.
Built with n8n, Docker and PostgreSQL.

Status: Session 2, RSS articles saved to PostgreSQL

## Run it
1. Copy `.env.example` to `.env` and set real values
   (key: `[guid]::NewGuid().ToString("N")`).
2. `docker compose config --quiet`
3. `docker compose up -d`
4. Open http://localhost:5678 and create the owner account.
5. n8n Postgres credential: host `db`, port `5432`, database `threatintel`, user `grc`, SSL disable.

Database from Windows: localhost:5434. Never run `docker compose down -v` unless you want to wipe all data.

## RSS ingest (Session 2)
1. `docker cp db/schema.sql threat-db:/tmp/schema.sql`
2. `docker exec threat-db psql -U grc -d threatintel -f /tmp/schema.sql`
3. In n8n, import `workflows/rss-ingest.json` (once exported), pick your Postgres credential, execute.

Duplicates are skipped by the unique `link` column.
