#!/usr/bin/env bash
# Sync cluster defs into offline-bundle and refresh manifest timestamp.
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DRY_RUN=false
if [[ "${1:-}" == "--dry-run" ]]; then
  DRY_RUN=true
fi

SRC="${REPO_ROOT}/cluster/private-cloud/7.3.2/catalog-stack.yaml"
DST="${REPO_ROOT}/offline-bundle/02-cluster/definitions/private-cloud-7.3.2-catalog-stack.yaml"

if $DRY_RUN; then
  echo "[dry-run] would copy $SRC -> $DST"
else
  cp "$SRC" "$DST"
  echo "Synced cluster definition to offline-bundle"
fi

MANIFEST="${REPO_ROOT}/offline-bundle/manifest.json"
if command -v jq >/dev/null 2>&1 && ! $DRY_RUN; then
  tmp="$(mktemp)"
  jq --arg now "$(date -u +%Y-%m-%dT%H:%M:%SZ)" '.created_utc = $now' "$MANIFEST" > "$tmp"
  mv "$tmp" "$MANIFEST"
fi