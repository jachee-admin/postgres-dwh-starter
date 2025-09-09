# postgres-dwh-starter

Local Postgres + Adminer with a basic warehouse-style schema.

## Quickstart
```bash
docker compose up -d
# Adminer: http://localhost:8080  (System: PostgreSQL, Server: db, User: postgres, Pass: postgres, DB: appdb)
psql postgresql://postgres:postgres@localhost:5432/appdb -f sql/01_schema.sql
psql postgresql://postgres:postgres@localhost:5432/appdb -f sql/02_seed.sql
```
