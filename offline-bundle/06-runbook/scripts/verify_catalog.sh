#!/usr/bin/env bash
set -euo pipefail

CATALOG_URL="${CATALOG_URL:-http://127.0.0.1:8080/}"

if curl -fsS --max-time 10 "$CATALOG_URL" | grep -qi "Common Data Catalog"; then
  echo "OK catalog UI reachable at $CATALOG_URL"
  exit 0
fi

echo "WARN catalog UI check failed — deploy 03-catalog/static or container first"
exit 1