#!/bin/bash
# Builds Glasser.app for arm64/arm64e and packages an unsigned/ldid-signed
# Glasser.ipa (Payload/Glasser.app). For TrollStore / sideloading with your own
# signing identity, or CI. No Apple Developer account or device is required.
set -euo pipefail

cd "$(dirname "$0")/.."
ROOT="$PWD"
APP_NAME="Glasser"
ENTITLEMENTS="$ROOT/Config/Glasser.entitlements"

rm -rf build/
mkdir -p build

echo "[*] Building $APP_NAME..."
xcodebuild \
  -project lara.xcodeproj \
  -scheme lara \
  -configuration Release \
  -sdk iphoneos \
  -arch arm64 \
  ARCHS="arm64 arm64e" \
  ONLY_ACTIVE_ARCH=NO \
  CODE_SIGNING_ALLOWED=NO \
  CODE_SIGNING_REQUIRED=NO \
  CODE_SIGN_IDENTITY="" \
  CODE_SIGN_ENTITLEMENTS="$ENTITLEMENTS" \
  build \
  -derivedDataPath "$ROOT/build/DerivedData" > "$ROOT/build/build.log" 2>&1 || { tail -60 "$ROOT/build/build.log"; exit 1; }

DD_APP_PATH="$ROOT/build/DerivedData/Build/Products/Release-iphoneos/$APP_NAME.app"
if [ ! -d "$DD_APP_PATH" ]; then
  echo "ERROR: missing app at $DD_APP_PATH" >&2
  tail -40 "$ROOT/build/build.log" >&2
  exit 1
fi

rm -rf "$ROOT/build/Payload"
mkdir -p "$ROOT/build/Payload"
cp -R "$DD_APP_PATH" "$ROOT/build/Payload/"
APP="$ROOT/build/Payload/$APP_NAME.app"
plutil -replace UIFileSharingEnabled -bool YES "$APP/Info.plist"

# Re-sign with ldid when available (preserves the entitlements the app needs on
# jailbroken / TrollStore installs). Otherwise the IPA stays unsigned and can be
# signed by AltStore/Sideloadly/Xcode with the user's own certificate.
if command -v ldid >/dev/null 2>&1; then
  ldid -S"$ENTITLEMENTS" "$APP/$APP_NAME"
  echo "[*] Signed with ldid using $ENTITLEMENTS"
else
  echo "[!] ldid not found (brew install ldid); packaging unsigned IPA"
fi

(cd "$ROOT/build" && /usr/bin/zip -qry "$APP_NAME.ipa" Payload)
echo "[*] Built $ROOT/build/$APP_NAME.ipa"
