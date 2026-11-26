# 20 — Cluster provision

1. Import `02-cluster/definitions/private-cloud-7.3.2-catalog-stack.yaml` topology into CM / Private Cloud console.
2. Assign host groups (`edge`, `core`) from CM host mapping.
3. Start HDFS → HBase → Kafka → Impala in dependency order.
4. Run `./scripts/verify_cluster.sh` from this directory.