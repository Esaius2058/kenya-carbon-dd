CREATE EXTENSION IF NOT EXISTS postgis;

CREATE TABLE sources (
  id            SERIAL PRIMARY KEY,
  registry      TEXT NOT NULL CHECK (registry IN ('verra','gold_standard','kenya_national','other')),
  url           TEXT NOT NULL,
  accessed_on   DATE NOT NULL DEFAULT CURRENT_DATE,
  terms_url     TEXT,
  reuse_ok      TEXT CHECK (reuse_ok IN ('yes','no','unclear')) DEFAULT 'unclear',
  notes         TEXT
);

CREATE TABLE projects (
  id                 SERIAL PRIMARY KEY,
  registry           TEXT NOT NULL,
  registry_id        TEXT NOT NULL,
  name               TEXT NOT NULL,
  project_type       TEXT,
  status             TEXT,
  developer          TEXT,
  county             TEXT,
  start_date         DATE,
  crediting_start    DATE,
  crediting_end      DATE,
  area_ha_reported   NUMERIC,
  has_public_polygon BOOLEAN DEFAULT FALSE,
  source_id          INT REFERENCES sources(id),
  UNIQUE (registry, registry_id)
);

CREATE TABLE boundaries (
  id            SERIAL PRIMARY KEY,
  project_id    INT NOT NULL REFERENCES projects(id) ON DELETE CASCADE,
  label         TEXT,
  geom          GEOMETRY(MultiPolygon, 4326) NOT NULL,
  area_ha_calc  NUMERIC GENERATED ALWAYS AS (ST_Area(geom::geography) / 10000) STORED,
  source_id     INT REFERENCES sources(id)
);
CREATE INDEX boundaries_geom_gix ON boundaries USING GIST (geom);

CREATE TABLE issuances (
  id            SERIAL PRIMARY KEY,
  project_id    INT NOT NULL REFERENCES projects(id) ON DELETE CASCADE,
  vintage_start DATE,
  vintage_end   DATE,
  issued_on     DATE,
  quantity      BIGINT,
  retired       BIGINT,
  source_id     INT REFERENCES sources(id)
);

CREATE TABLE documents (
  id            SERIAL PRIMARY KEY,
  project_id    INT NOT NULL REFERENCES projects(id) ON DELETE CASCADE,
  doc_type      TEXT,
  title         TEXT,
  doc_date      DATE,
  url           TEXT,
  source_id     INT REFERENCES sources(id)
);
