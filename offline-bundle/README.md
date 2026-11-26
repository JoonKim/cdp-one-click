# Offline bundle (CDP 7.3.2 Private Cloud)

Operator summary for the **Common Data Catalog** air-gap transfer unit.

## Stages

| Stage | Directory | Contents (production) |
| --- | --- | --- |
| 01 | `01-platform/` | CM installer, parcel mirror, optional `docker save` / OCI tars |
| 02 | `02-cluster/` | Private Cloud service topology synced from `cluster/private-cloud/7.3.2/` |
| 03 | `03-catalog/` | Static UI build and/or container image + compose |
| 04 | `04-config/` | `*.example` only — filled at install time in the DC |
| 05 | `05-sample-data/` | HBase / Impala / Iceberg / Kafka sample loads |
| 06 | `06-runbook/` | Ordered install and `scripts/verify_*.sh` |

## Verify before sneakernet

```bash
cd offline-bundle
sha256sum -c SHA256SUMS
jq . manifest.json
```

## Placeholders in this export

Large binaries are **not** included in the Project store export. In the build zone, populate:

- `01-platform/parcels/` — Cloudera parcel repo snapshot for 7.3.2
- `01-platform/cm-installer/` — Cloudera Manager installer matching CM 7.11.3+
- `01-platform/images/` — Private Cloud data service images required by your entitlement

Then re-run `../scripts/update-sha256sums.sh` from the repo root.