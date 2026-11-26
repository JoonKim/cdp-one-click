-- Sample Impala DDL for catalog smoke tests (no secrets)
CREATE DATABASE IF NOT EXISTS catalog_demo;
CREATE TABLE IF NOT EXISTS catalog_demo.orders (
  order_id BIGINT,
  customer_id STRING,
  amount DECIMAL(10,2)
) STORED AS PARQUET;