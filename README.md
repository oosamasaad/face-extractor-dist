# Face Extractor — Downloads

Local desktop app for background removal and face cutouts from photos.
Runs fully offline after a one-time setup. Built on BiRefNet (background)
+ SegFormer face parsing (head isolation).

This repo only hosts **installers + the Mac install script**. Source
code lives in a private repo. Releases and update manifests for the
in-app auto-updater are attached to GitHub Releases on this repo.

![Made with ❤️ by usamasaad.com](https://img.shields.io/badge/made_with_%E2%9D%A4%EF%B8%8F_by-usamasaad.com-006eff)

## Install

### Mac — paste in Terminal (recommended)

```bash
curl -fsSL https://raw.githubusercontent.com/oosamasaad/face-extractor-dist/main/install-mac.sh | bash
```

The script auto-detects Apple Silicon or Intel, downloads the latest
release, installs into `/Applications`, and authorizes the app so
macOS Gatekeeper accepts it. After it finishes, double-click **Face
Extractor** in Applications.

If you'd rather review the script first:
```bash
curl -fsSL -o /tmp/install-fe.sh https://raw.githubusercontent.com/oosamasaad/face-extractor-dist/main/install-mac.sh
less /tmp/install-fe.sh
bash /tmp/install-fe.sh
```

### Windows

Download the latest installer from the
[Releases page](https://github.com/oosamasaad/face-extractor-dist/releases/latest):
`Face-Extractor-Setup-X.Y.Z.exe`. Double-click to install.

On first run Windows SmartScreen will warn that the app is from an
unknown publisher — click **More info** → **Run anyway**. The app
self-updates after that.

See [INSTALL.md](INSTALL.md) for full notes, troubleshooting, and
first-launch expectations (a one-time ~1.3 GB model download).

## What it does

Drop photos or folders into the window. Produces up to three outputs
per image in one pass:

| Output | What | Format |
|---|---|---|
| Background removed | Subject silhouette with transparent background | RGBA PNG |
| Face cutout (color) | Head only — hair, ears, glasses kept; neck and clothes dropped | RGBA PNG |
| Face cutout mask | Same alpha as above, but as a B&W image | Grayscale PNG |

## Updates

The app checks GitHub Releases on this repo at every launch and
silently downloads delta updates. New version → prompt to restart →
done. Model weights (~1.3 GB) are kept in a separate user-cache
directory and **never re-downloaded** across version updates.

## Support

- Install troubleshooting: [INSTALL.md](INSTALL.md)
- Bug reports / questions: <usama@usamasaad.com>

---

Built by [usamasaad.com](https://usamasaad.com).
