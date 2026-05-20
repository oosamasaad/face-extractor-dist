# Installing Face Extractor

Local desktop app for background removal and face cutouts from photos.
Works fully offline after first-time setup.

## Download

Latest installers are on the
[Releases page](https://github.com/oosamasaad/face-extractor-dist/releases/latest):

| Platform | File |
|---|---|
| Windows 10/11 (64-bit) | `Face-Extractor-Setup-X.Y.Z.exe` |
| Mac (Apple Silicon) | `Face-Extractor-X.Y.Z-arm64.dmg` |
| Mac (Intel) | `Face-Extractor-X.Y.Z-x64.dmg` |

## Windows

1. Double-click the downloaded `.exe`.
2. **SmartScreen warning** ("Windows protected your PC") appears because
   the app isn't code-signed. Click **More info** → **Run anyway**.
3. Pick install location (default is fine). Finish.
4. Launch from Start menu → **Face Extractor**.
5. First launch downloads model weights (~1.3 GB). Leave the welcome
   screen open until it finishes — one-time only.

## macOS — recommended (one-line install)

Open **Terminal** (⌘+Space → "Terminal") and paste:

```bash
curl -fsSL https://raw.githubusercontent.com/oosamasaad/face-extractor-dist/main/install-mac.sh | bash
```

The script auto-detects Apple Silicon or Intel, downloads the latest
release, installs into `/Applications`, and authorizes the app for
macOS Gatekeeper. After it finishes, double-click **Face Extractor**
in Applications — no warnings, no right-click tricks.

### Why the Terminal route

Face Extractor isn't Apple-notarized yet (notarization needs a paid
Apple Developer account). When a browser downloads an unsigned `.dmg`,
macOS marks it as "quarantined" and the app refuses to open. The
Terminal script downloads via `curl` (which doesn't apply that mark)
and removes the quarantine flag on the installed app — so Gatekeeper
treats it as trusted.

To review the script before running it:

```bash
curl -fsSL -o /tmp/install-fe.sh https://raw.githubusercontent.com/oosamasaad/face-extractor-dist/main/install-mac.sh
less /tmp/install-fe.sh
bash /tmp/install-fe.sh
```

## macOS — manual install (if you must use the browser)

1. Download the right `.dmg` from the
   [Releases page](https://github.com/oosamasaad/face-extractor-dist/releases/latest).
2. Double-click the `.dmg`, drag **Face Extractor** to Applications.
3. **In Terminal**, run:
   ```bash
   xattr -dr com.apple.quarantine "/Applications/Face Extractor.app"
   ```
4. Double-click Face Extractor.

## First launch

Expect this sequence the first time you open the app:

1. **"Starting Face Extractor" splash for 1–3 minutes** on most PCs.
   Windows Defender or macOS Gatekeeper is scanning the bundle. Don't
   close. Subsequent launches start in 5–10 seconds.
2. **Welcome screen** with two progress bars — BiRefNet (~970 MB) +
   SegFormer (~360 MB), the actual AI models. Downloads resume
   automatically if interrupted.
3. **Main UI** once both models are downloaded.

Models live in a user-owned cache that survives app updates:

- **Windows**: `%LOCALAPPDATA%\face-extractor\models\`
- **macOS**: `~/Library/Caches/face-extractor/models/`

## Updates

The app checks GitHub Releases on launch and downloads delta updates
silently. When a new version is ready: "Restart now / Later" prompt.
Model weights are not re-downloaded — only the app shell (~5–30 MB
typical delta).

## Uninstalling

- **Windows**: Settings → Apps → Face Extractor → Uninstall.
- **Mac**: drag `Face Extractor` from Applications to Trash.

To also remove the 1.3 GB model cache, delete:
- Windows: `%LOCALAPPDATA%\face-extractor\`
- Mac: `~/Library/Caches/face-extractor/`

## Troubleshooting

### "Backend failed to start" on Windows

- **Most likely**: antivirus is still scanning. Quit the app fully,
  wait 30 s, re-launch. The second launch reuses the scan cache and
  usually starts in seconds.
- **Persistent failures**: open the log folder via the dialog's button
  and send `backend.log` to support — it captures the exact step the
  backend was on when it timed out.
- **Antivirus whitelist** for managed/corporate PCs:
  `%LOCALAPPDATA%\Programs\Face Extractor\resources\backend\face-extractor-backend.exe`

### Mac "app is damaged" or "can't be opened"

You downloaded the .dmg via a browser and Gatekeeper quarantined it.
Either use the Terminal one-liner at the top of this doc, or run:

```bash
xattr -dr com.apple.quarantine "/Applications/Face Extractor.app"
```

## Reporting issues

Note your version number (Settings → About), the OS, and roughly what
you were doing. Send to <usama@usamasaad.com>. Attach `backend.log` if
you have one — it makes diagnosis 10× faster.
