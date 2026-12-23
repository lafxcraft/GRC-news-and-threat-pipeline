# GRC Threat Pipeline

Pulls cyber threat news (RSS), labels it with an AI model, and stores risks in PostgreSQL.
Built with n8n, Docker and PostgreSQL.

Status: Session 3, AI model connected (first prompts, not saved yet)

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
3. In n8n, import `workflows/rss-ingest.json`, pick your Postgres credential, execute.

Duplicates are skipped by the unique `link` column.

## AI step (Session 3)
- Provider: Groq free plan, model `llama-3.1-8b-instant` (see `docs/ai-decision.md`).
- The API key lives only in an n8n credential (Header Auth: `Authorization` = `Bearer <key>`). Never commit it.
- Workflows: `workflows/ai-first-prompt.json`, `workflows/ai-triage-test.json` (export from your n8n).
- Prompts are versioned in `prompts/`. Early answer grades are in `docs/first-grades.md`.
- Only public article text is sent to the AI. AI output is a suggestion, not a decision.
