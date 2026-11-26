# Integration — Common Data Catalog

Offline catalog harvests metadata from CDP 7.3.2 Private Cloud services without calling public AWS/CDP control plane APIs at runtime.

| Connector | Private Cloud service | Config |
| --- | --- | --- |
| HBase | Operational Database | `connectors/hbase.yaml` |
| Impala | Data Mart | `connectors/impala.yaml` |
| Iceberg | HMS + Impala | `connectors/iceberg.yaml` |
| Kafka | Streams Messaging | `connectors/kafka.yaml` |

UI integration notes: `catalog/README.md`.