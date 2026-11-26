#!/usr/bin/env bash
# Idempotent Cursor Cloud Build for PrivateCDP-DC (CDP 7.3.2 Private Cloud dev packaging).
# Tools only — never embed passwords, license keys, or ~/.cdp content here.
# Optional runtime secrets: CDP_CREDENTIALS_INI → ~/.cdp/credentials (connected lab only).

set -euo pipefail

export DEBIAN_FRONTEND=noninteractive

apt-get update
apt-get install -y --no-install-recommends \
  ca-certificates curl git jq unzip \
  python3 python3-pip python3-venv

NODE_MAJOR="${NODE_MAJOR:-20}"
if ! command -v node >/dev/null 2>&1; then
  curl -fsSL "https://deb.nodesource.com/setup_${NODE_MAJOR}.x" | bash -
  apt-get install -y --no-install-recommends nodejs
fi

VENV="${VENV:-/opt/cdpclienv}"
if [[ ! -x "${VENV}/bin/cdp" ]]; then
  python3 -m venv "${VENV}"
  "${VENV}/bin/pip" install --upgrade pip
  "${VENV}/bin/pip" install --upgrade "cdpcli>=0.9.131"
fi
ln -sf "${VENV}/bin/cdp" /usr/local/bin/cdp

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
if [[ -d "${REPO_ROOT}/scripts" ]]; then
  chmod +x "${REPO_ROOT}/scripts"/*.sh 2>/dev/null || true
  chmod +x "${REPO_ROOT}/offline-bundle/06-runbook/scripts"/*.sh 2>/dev/null || true
fi

install_dir="${HOME:?}"
mkdir -p "${install_dir}/.cdp"
umask 077

write_if_set() {
  local var_name="$1"
  local dest="$2"
  if [[ -n "${!var_name:-}" ]]; then
    printf '%s' "${!var_name}" > "${dest}"
    chmod 600 "${dest}"
  fi
}

write_if_set CDP_CREDENTIALS_INI "${install_dir}/.cdp/credentials"

node --version
cdp --version 2>/dev/null || true
echo "PrivateCDP-DC dev tools install complete."