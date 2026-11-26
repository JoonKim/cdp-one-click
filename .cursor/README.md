# Cursor install files

The GitHub repo uses `.cursor/` at the repository root. On this export filesystem,
`.cursor` directory creation is blocked on the Project store mount — copy this folder
to `.cursor/` when pushing to GitHub:

```bash
cp -r dot-cursor-install/.cursor ./
# or: mv dot-cursor-install/.cursor . && rmdir dot-cursor-install
```

See [docs/cursor-environment.md](../docs/cursor-environment.md).