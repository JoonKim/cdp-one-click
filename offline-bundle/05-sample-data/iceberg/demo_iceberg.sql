CREATE TABLE IF NOT EXISTS catalog_demo.events_iceberg (
  event_id STRING,
  event_ts TIMESTAMP
) STORED AS ICEBERG;