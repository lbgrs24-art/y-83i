# y-83intern.org

Website source for **https://y-83intern.org**, auto-deployed via GitHub Pages from `https://github.com/lbgrs24-art/y-83i`.

## Publishing edits

- **One-command publish:**
  ```powershell
  .\publish.ps1 "Describe your change"
  ```
- **Auto-push watch mode** (auto-commits and pushes every time you save):
  ```powershell
  .\publish.ps1 -Watch
  ```
- **Standard Git:**
  ```powershell
  git add -A
  git commit -m "Update site"
  git push origin main
  ```

Every push to `main` triggers `.github/workflows/deploy.yml` and updates `https://y-83intern.org` automatically.
