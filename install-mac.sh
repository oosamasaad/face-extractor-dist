#!/usr/bin/env bash
# Face Extractor — Mac install helper.
#
# One-shot installer that fetches the latest release, copies the app into
# /Applications, and strips the Gatekeeper "quarantine" attribute that
# Chrome / Safari attach when you download an unsigned .dmg via a browser.
#
# Why this exists: Face Extractor is not (yet) notarized by Apple, so
# double-clicking a downloaded .dmg can trigger "the app is damaged" or
# "from an unidentified developer" dialogs. Running this script
# downloads the .dmg via curl (which doesn't apply the quarantine
# attribute) and strips quarantine from the installed .app — afterwards
# the app opens like a normal signed app, no warnings, no right-click
# tricks.
#
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/oosamasaad/face-extractor-dist/main/install-mac.sh | bash
#
set -euo pipefail

REPO="oosamasaad/face-extractor-dist"
APP_NAME="Face Extractor.app"
APP_DEST="/Applications/${APP_NAME}"

# ---- 1. detect architecture ---------------------------------------------
case "$(uname -m)" in
  arm64)  ARCH="arm64" ;;
  x86_64) ARCH="x64"   ;;
  *) echo "Unsupported architecture: $(uname -m)"; exit 1 ;;
esac

# ---- 2. find latest release ---------------------------------------------
echo "→ Finding latest release..."
VERSION=$(curl -fsSL "https://api.github.com/repos/${REPO}/releases/latest" \
          | sed -nE 's/.*"tag_name":[[:space:]]*"v?([^"]+)".*/\1/p' \
          | head -1)
if [ -z "${VERSION:-}" ]; then
  echo "Could not detect latest version from GitHub. Please check:"
  echo "  https://github.com/${REPO}/releases"
  exit 1
fi
echo "  latest: v${VERSION} (${ARCH})"

# ---- 3. download dmg ----------------------------------------------------
DMG_NAME="Face-Extractor-${VERSION}-${ARCH}.dmg"
DMG_URL="https://github.com/${REPO}/releases/download/v${VERSION}/${DMG_NAME}"
DMG_PATH="/tmp/${DMG_NAME}"

echo "→ Downloading ${DMG_NAME} (~360 MB)..."
curl -fL --progress-bar -o "${DMG_PATH}" "${DMG_URL}"

# ---- 4. mount -----------------------------------------------------------
echo "→ Mounting..."
MOUNT_OUT=$(hdiutil attach -nobrowse -noverify "${DMG_PATH}")
VOLUME=$(echo "${MOUNT_OUT}" | grep -E '/Volumes/' | tail -1 | sed -E 's/^.*(\/Volumes\/.*)$/\1/')

if [ -z "${VOLUME}" ] || [ ! -d "${VOLUME}" ]; then
  echo "Could not detect mounted volume. hdiutil output was:"
  echo "${MOUNT_OUT}"
  exit 1
fi
echo "  mounted at: ${VOLUME}"

# ---- 5. copy to /Applications -------------------------------------------
if [ -d "${APP_DEST}" ]; then
  echo "→ Removing existing /Applications/${APP_NAME}..."
  rm -rf "${APP_DEST}"
fi
echo "→ Installing to /Applications..."
cp -R "${VOLUME}/${APP_NAME}" "${APP_DEST}"

# ---- 6. eject + cleanup -------------------------------------------------
hdiutil detach -quiet "${VOLUME}" || true
rm -f "${DMG_PATH}"

# ---- 7. strip Gatekeeper quarantine -------------------------------------
echo "→ Authorizing the app (stripping quarantine attribute)..."
xattr -dr com.apple.quarantine "${APP_DEST}" 2>/dev/null || true

echo ""
echo "✓ Face Extractor v${VERSION} installed."
echo ""
echo "  Open it from /Applications, or run:"
echo "    open \"${APP_DEST}\""
echo ""
echo "  First launch can take 1–3 minutes while the model weights"
echo "  (~1.3 GB) download. From then on, launches are fast."
