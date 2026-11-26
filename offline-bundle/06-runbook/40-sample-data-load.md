# 40 — Sample data load

1. HBase: scripts under `05-sample-data/hbase/` (add before gap transfer).
2. Impala: `impala-shell -f 05-sample-data/impala/demo_tables.sql`
3. Iceberg: `demo_iceberg.sql` on Impala with Iceberg enabled.
4. Kafka: create topics from `topic-schemas.json`; run producer on **node A**, consumer on **node B** per firewall runbook (ports 9092/9093).