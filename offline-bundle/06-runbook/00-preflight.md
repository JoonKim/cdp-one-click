# 00 — Preflight (air-gapped install zone)

1. Confirm RHEL 8.8 (or approved equivalent) on all target hosts.
2. Verify `SHA256SUMS` for the transferred tarball.
3. Confirm disk space for parcels and image tars (see `manifest.json`).
4. Confirm NTP/time sync across nodes (Kerberos-sensitive).
5. Place config from `04-config/templates/*.example` on the jump host vault path only.