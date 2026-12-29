# Glasser — Nightly

Liquid Glass tuning for iOS 26/27, made by **Mr. Potato** ([X: @Thetechguy62893](https://x.com/Thetechguy62893) · [GitHub: Mr-P0tat00](https://github.com/Mr-P0tat00)).

> This release is rebuilt automatically from the latest `main` commit. Download `Glasser.ipa` from the **Assets** section below.

## What's in this build

**Glasser tab (Liquid Glass control)**
- Per-element glass recipes for Dock, Control Center background, Control Center buttons, App Folders, App Library and Search Pill (experimental): leave stock, follow the global sliders, or set custom Blur / Transparency / Dimming for each element.
- Presets: Stock, Minimal Glass, Classic (iOS 18-inspired) and iOS 26 Beta 1.
- Global Liquid Glass switches: Reflections, Refraction (experimental) and Glass Borders.
- Dock Background Disabler to hide the Dock background while keeping icons visible.
- Live preview of the Control Center panel and Dock before applying.
- 1.1.1: recipe mapping fixed to the materials SpringBoard actually uses on iOS 27 — Control Center background now edits `overlayBackground` / `privacyCenterBackground` / `modulesBackground`, Control Center buttons edit `modules` / `auxiliary` (the `modulesSheer` descendant recipe that crashed SpringBoard on apply is no longer touched), and **App Library** is its own element (`homeScreenOverlay`).
- Apply / Reset to Defaults; recipe changes apply to SpringBoard in memory until respring, global switches persist until reset.

**App**
- Bundle ID `com.mrpotato.glasser`, display name **Glasser**, version 1.1.1 (3).
- New app icon with light and dark variants.
- Credits screen with bundled offline avatar for Mr. Potato and full upstream credits (lara / lara-f2, roooot, 0xjohnny, ForceQuitOS, Cyanide, Fluidity/Terminus, Cylinder, Lua and contributors) plus the bundled license notices.
- Two-tab layout: **Glasser** (all Liquid Glass controls plus exploit / RemoteCall setup) and **System Files** (file browser rooted at `/`), with a Credits link in the Glasser tab.
- Rebased onto upstream **lara-f2 v2.0.4-terminus**: MTE-safe socket-carrier runtime, ANE engine pipe-count mitigation for the `aned` panic, and the v2 Tweak Loader codebase.

## Installation

- The IPA is **unsigned** (CI does not have a signing certificate). Sign it with your own certificate using AltStore, Sideloadly or Xcode, or re-sign it with TrollStore / `ldid` and the entitlements in `Config/Glasser.entitlements` on supported jailbroken installs.
- Liquid Glass recipe editing and the global switches were verified on iOS 27.2; behaviour on other versions may vary.

## License

GNU AGPL-3.0. Built on the open-source lara-f2 codebase and its upstream components; full license texts are bundled in the app and repository.
