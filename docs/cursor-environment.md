# Cursor Cloud environment

Suggested environment name: `cdp-private-airgap` or `cdp-private-catalog`.

```json
{
  "install": "bash .cursor/install-cdp-private-dev.sh"
}
```

## Egress (build phase P0–P2)

Allow: `*.cloudera.com`, `archive.cloudera.com`, `pypi.org`, `registry.npmjs.org`, `deb.nodesource.com`, GitHub.

## Secrets (optional)

Runtime secret `CDP_CREDENTIALS_INI` → `~/.cdp/credentials` for a **non-production** connected lab only. Omit for pure packaging.

## P0 success

Post in Project chat: **CDP Private Cursor environment is ready.**