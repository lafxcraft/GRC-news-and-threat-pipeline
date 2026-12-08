# GRC Threat Pipeline

Pulls cyber threat news (RSS), labels it with an AI model, and stores risks in PostgreSQL.
Built with n8n, Docker and PostgreSQL.

Status: Session 1, project setup (Docker, PostgreSQL, n8n running)

## Run it
1. Copy `.env.example` to `.env` and set real values
   (key: `[guid]::NewGuid().ToString("N")`).
2. `docker compose config --quiet`
3. `docker compose up -d`
4. Open http://localhost:5678 and create the owner account.
5. n8n Postgres credential: host `db`, port `5432`, database `threatintel`, user `grc`, SSL disable.

Database from Windows: localhost:5434. Never run `docker compose down -v` unless you want to wipe all data.
