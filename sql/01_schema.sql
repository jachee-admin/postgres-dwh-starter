CREATE SCHEMA IF NOT EXISTS core;

CREATE TABLE IF NOT EXISTS core.organizations (
  org_id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  created_on TIMESTAMP DEFAULT now(),
  created_by TEXT DEFAULT 'system'
);

CREATE TABLE IF NOT EXISTS core.people (
  person_id SERIAL PRIMARY KEY,
  full_name TEXT NOT NULL,
  email TEXT UNIQUE,
  org_id INT REFERENCES core.organizations(org_id),
  created_on TIMESTAMP DEFAULT now(),
  created_by TEXT DEFAULT 'system'
);

CREATE TABLE IF NOT EXISTS core.events (
  event_id SERIAL PRIMARY KEY,
  org_id INT REFERENCES core.organizations(org_id),
  person_id INT REFERENCES core.people(person_id),
  event_type TEXT NOT NULL,
  event_ts TIMESTAMP NOT NULL DEFAULT now(),
  details JSONB DEFAULT '{}',
  created_on TIMESTAMP DEFAULT now(),
  created_by TEXT DEFAULT 'system'
);
