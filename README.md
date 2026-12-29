# Glasser

Glasser is a standalone iOS app for tuning the Liquid Glass materials on iOS 26/27, made by **Mr. Potato** ([X: @Thetechguy62893](https://x.com/Thetechguy62893)). It is built on top of the open-source [lara-f2](https://github.com/Ping-2o/lara-f2).

## Features

The app opens on the **Glasser** tab, which controls Liquid Glass:

- **Per-element glass recipes** — Dock, Control Center background, Control Center buttons, App Folders, App Library and (experimental) Search Pill. Each element can be left at Apple's stock recipe, follow the global Appearance sliders, or use its own Blur / Transparency / Dimming settings.
- **Presets** — Stock, Minimal Glass, Classic (iOS 18-inspired) and iOS 26 Beta 1.
- **Global Liquid Glass switches** — Reflections, Refraction (experimental) and Glass Borders. (PS: THIS DOES NOT WROK YET)
- **Dock Background Disabler** — hides the Dock background while keeping icons visible. (PS: THIS ONLY MAKES THE DOCK'S BACKGROUND GREY!)
- **Live preview** — preview the tuned Control Center panel and Dock before applying. (PS: Not an very informative preview, may be deleted soon)
- **Apply / Reset to Defaults** — recipe changes are applied to SpringBoard in memory and last until respring; global switches persist until reset.

The tab bar has two tabs: **Glasser** and **System Files** (file browser rooted at `/`). Exploit and RemoteCall setup live in the Glasser tab.

## Building

Requirements: Xcode 26+ with the iOS SDK, macOS.

```bash
./scripts/build_ipa.sh
```

This builds `Glasser.app` for iOS device (`arm64`) without code signing and packages `build/Glasser.ipa` (`Payload/Glasser.app`). If `ldid` is installed (`brew install ldid`), the binary is re-signed with `Config/Glasser.entitlements` for jailbroken / TrollStore installs; otherwise the IPA is unsigned and can be signed with your own certificate via AltStore, Sideloadly or Xcode.

## Notes

- Glasser uses the ANE kernel read/write engine and RemoteCall from lara-f2, so it targets devices/iOS builds for which a signed offset profile is available.
- Liquid Glass recipe editing and the global switches were verified on iOS 27.2; behaviour on other versions may vary.
- This repository contains no Apple signing identity. Do not commit certificates or provisioning profiles.

## Credits & License

Glasser is distributed under GNU AGPL-3.0. It builds on lara-f2 and its upstream components (Cyanide, Fluidity/Terminus, Cylinder, Lua, etc.); full license texts and notices are bundled in the repository and inside the app.
