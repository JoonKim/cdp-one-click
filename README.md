# PrivateCDP-DC

Delivery repository for **CDP 7.3.2 Private Cloud** development and **air-gapped offline bundles** supporting the **Common Data Catalog** project.

This repo packages on-prem artifacts (platform parcels, cluster definitions, catalog bundle, config templates, sample data, runbooks) for transfer into a disconnected data center. It is **not** the AWS `cdp-one-click` path; that repo remains optional reference only.

## Layout

| Path | Purpose |
| --- | --- |
| [`offline-bundle/`](offline-bundle/) | Canonical release layout: `manifest.json`, `SHA256SUMS`, platform → runbook stages |
| [`cluster/`](cluster/) | CDP Private Cloud **7.3.2** service topology and legacy AWS reference mappings |
| [`scripts/`](scripts/) | Bundle assembly, checksums, preflight helpers (build zone) |
| [`integration/`](integration/) | Catalog connector stubs and API integration notes |
| [`docs/`](docs/) | Architecture, egress, gap transfer, Cursor environment |
| `.cursor/` | Cursor Cloud **install-only** environment (see below) |

### `.cursor/` on GitHub

If you clone from the Project store export, install files may appear under [`dot-cursor-install/`](dot-cursor-install/). Before pushing or using Cursor Environments, rename:

```bash
mv dot-cursor-install .cursor
```

See [docs/cursor-environment.md](docs/cursor-environment.md).

## Quick start (build zone — connected)

```bash
# Assemble manifest metadata and checksums for tracked text artifacts
./scripts/assemble-offline-bundle.sh --dry-run
./scripts/update-sha256sums.sh

# Catalog static placeholder (replace with real npm build in P2)
./scripts/build-catalog-static-placeholder.sh
```

## Quick start (air-gapped install zone)

1. Verify `offline-bundle/SHA256SUMS` on the jump host.
2. Follow `offline-bundle/06-runbook/` in order (`00` → `40`).
3. Run `offline-bundle/06-runbook/scripts/verify_cluster.sh` then `verify_catalog.sh`.

## Secrets

**Never** commit passwords, license files, Kerberos keytabs, or CDP private keys. Use `offline-bundle/04-config/templates/*.example` and site-specific vaults inside the data center.

## Version pin

- **CDP / Private Cloud:** 7.3.2 (see `offline-bundle/manifest.json`)
- **Catalog bundle:** 0.1.0 (development scaffold)

## Related

- Project plan: Common Data Catalog — `cdp-private-airgap-plan.md`
- Reference AWS demos: [JoonKim/cdp-one-click](https://github.com/JoonKim/cdp-one-click)