#!/usr/bin/env bash
set -euo pipefail

: "${IMPALA_COORDINATOR_HOST:=}"
: "${KAFKA_BOOTSTRAP:=}"

echo "[verify_cluster] CDP 7.3.2 Private Cloud smoke checks"

if command -v hdfs >/dev/null 2>&1; then
  hdfs dfs -ls / >/dev/null && echo "OK hdfs"
else
  echo "SKIP hdfs (CLI not on PATH)"
fi

if [[ -n "$IMPALA_COORDINATOR_HOST" ]] && command -v impala-shell >/dev/null 2>&1; then
  impala-shell -i "${IMPALA_COORDINATOR_HOST}" -q "SELECT 1" && echo "OK impala"
else
  echo "SKIP impala (set IMPALA_COORDINATOR_HOST and impala-shell)"
fi

if [[ -n "$KAFKA_BOOTSTRAP" ]] && command -v kafka-topics >/dev/null 2>&1; then
  kafka-topics --bootstrap-server "$KAFKA_BOOTSTRAP" --list >/dev/null && echo "OK kafka"
else
  echo "SKIP kafka (set KAFKA_BOOTSTRAP)"
fi

echo "[verify_cluster] exit 0"