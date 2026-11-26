# Architecture

## Zones

See Project [cdp-private-airgap-plan.md](../../docs/cdp-private-airgap-plan.md) for the build vs air-gap diagram.

| Zone | This repo's role |
| --- | --- |
| Build (Cursor VM) | `scripts/`, `.cursor/install`, download parcels into `01-platform/` |
| Transfer | Tarball `offline-bundle/` + `SHA256SUMS` |
| Install (DC) | `06-runbook/` |

## CDP 7.3.2 Private Cloud

Deployment model: **private_cloud** with Cloudera Manager parity. Service bundle in `cluster/private-cloud/7.3.2/`.