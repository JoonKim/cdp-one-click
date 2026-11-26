# Cluster mapping (cdp-one-click → Private Cloud 7.3.2)

| cdp-one-click (AWS 7.2.2 JSON) | Private Cloud service | Notes |
| --- | --- | --- |
| `data-mart.json` | Impala / Data Mart | Coordinator + executors |
| `kafka.json` | Streams Messaging | 3 brokers lab default |
| `op-db-phoenix.json` | HBase / Phoenix | Catalog operational metadata |

Reference JSON under `cluster/legacy-aws-reference/7.2.2/` — instance types and subnet IDs are **not** used on-prem.