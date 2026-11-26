#!/usr/bin/env bash
set -euo pipefail
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
echo "Catalog static placeholder already at offline-bundle/03-catalog/static/"
ls -la "${REPO_ROOT}/offline-bundle/03-catalog/static/"