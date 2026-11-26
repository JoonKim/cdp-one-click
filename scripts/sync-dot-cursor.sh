#!/usr/bin/env bash
# Run before git commit if .cursor is not present (Project store blocks .cursor paths).
set -euo pipefail
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
if [[ -d "${REPO_ROOT}/.cursor" ]]; then
  echo ".cursor already exists"
  exit 0
fi
if [[ ! -d "${REPO_ROOT}/dot-cursor-install" ]]; then
  echo "missing dot-cursor-install" >&2
  exit 1
fi
mkdir -p "${REPO_ROOT}/.cursor"
cp -a "${REPO_ROOT}/dot-cursor-install/." "${REPO_ROOT}/.cursor/"
echo "Copied dot-cursor-install -> .cursor"