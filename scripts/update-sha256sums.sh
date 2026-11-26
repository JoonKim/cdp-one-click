#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT="${REPO_ROOT}/offline-bundle/SHA256SUMS"
BUNDLE="${REPO_ROOT}/offline-bundle"

{
  find "$BUNDLE" -type f ! -name SHA256SUMS ! -path '*/01-platform/parcels/*' ! -path '*/01-platform/images/*' \
    -print0 | sort -z | while IFS= read -r -d '' f; do
    rel="${f#${REPO_ROOT}/}"
    sum=$(sha256sum "$f" | awk '{print $1}')
    printf '%s  %s\n' "$sum" "$rel"
  done
} > "$OUT"
echo "Wrote $OUT"