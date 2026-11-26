# Air-gap transfer checklist (P3)

- [ ] `offline-bundle/SHA256SUMS` verified on jump host
- [ ] Parcels and images present under `01-platform/`
- [ ] Config templates copied to vault; no secrets in tarball
- [ ] Runbook `00`–`40` executed in order
- [ ] `verify_cluster.sh` and `verify_catalog.sh` exit 0
- [ ] Kafka producer (node A) / consumer (node B) documented hostnames