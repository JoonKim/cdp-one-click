# 01 — Platform artifacts

Populate during **build zone** download (egress to `*.cloudera.com`, internal mirror).

| Subdir | Expected content |
| --- | --- |
| `cm-installer/` | Cloudera Manager installer tarball for target OS |
| `parcels/` | CDP 7.3.2 parcel repository snapshot (`.parcel` + `.parcel.sha`) |
| `images/` | Private Cloud operator images as `*.tar` (if containerized data services) |

Document exact filenames in `manifest.json` `files` array after download.