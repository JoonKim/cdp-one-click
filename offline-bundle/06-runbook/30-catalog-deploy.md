# 30 — Catalog deploy

**Static path:** copy `03-catalog/static/` to the corporate reverse proxy docroot.

**Container path:** load image tar, copy `docker-compose.yml.example` → `docker-compose.yml`, mount `catalog.env`.

Run `./scripts/verify_catalog.sh`.