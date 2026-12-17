CREATE TABLE IF NOT EXISTS raw_articles (
  id           SERIAL PRIMARY KEY,
  source       TEXT NOT NULL,
  title        TEXT NOT NULL,
  link         TEXT NOT NULL UNIQUE,
  published_at TIMESTAMPTZ,
  summary      TEXT,
  fetched_at   TIMESTAMPTZ NOT NULL DEFAULT now()
);
