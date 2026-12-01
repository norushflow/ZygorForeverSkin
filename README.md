# Zygor Skin (Retail & Forever)

<p align="center"><img src="branding/icon.png" width="144" height="144" alt="ZygorForeverSkin icon"></p>

Zygor Forever Skin gives the Zygor Guide Viewer on World of Warcraft Retail and Forever a dark bronze theme inspired by ForeverBuddy. The skin uses Zygor's own interface, leaving guide selection, quest progress, navigation, and settings in Zygor's hands. With NoRushFlow, ElvUI or EllesmereUI active, the skin follows that interface's look instead; with a current NoRushFlow it uses the Inter font shipped there.

[Wago](https://addons.wago.io/addons/zygorforeverskin) · [GitHub Releases](https://github.com/norushflow/ZygorForeverSkin/releases)

## Compatibility

Supports Retail (interface **120105**, Zygor 9.6) and Forever (interface **16001**, Zygor Forever 1.6). Install the matching Zygor viewer separately. One shared codebase and ZIP; independent of the Buddy addons.

## Installation

1. Download the installation ZIP from [Releases](https://github.com/norushflow/ZygorForeverSkin/releases).
2. Extract the `ZygorForeverSkin` folder into `_retail_/Interface/AddOns/` or `_forever_/Interface/AddOns/`.
3. Enable **Zygor Skin** and the matching **Zygor Guide Viewer** in the AddOns menu. If WoW is open, enter `/reload` in chat.

To restore Zygor's original look, disable **Zygor Skin** and run `/reload`.

If you previously installed `ZygorRetailSkin`, remove or disable it before enabling this addon and reload. The folder stays named `ZygorForeverSkin` to preserve existing update links.

## What the skin covers

- The quest viewer, guide tabs, quest steps, progress bars, guide selector, menus, and supported settings and preview panels use the dark bronze palette.
- The standard waypoint marker uses a gold tint. The direction arrow keeps its native red, amber, and green cues. Map routes, special pins, protected action buttons, and shared Blizzard tooltips keep their native appearance.
- The skin can use a locally installed Expressway font. Otherwise it uses the WoW font at `Fonts/FRIZQT__.TTF` when available. Chinese and Korean locales retain Zygor's fonts, as do labels that use fixed font files. The download contains no fonts, Zygor files, or guide content.

## Attribution

Zygor Forever Skin is an independent, unofficial skin for Zygor Guide Viewer. Zygor Guides is a trademark of its respective owner. This project is neither affiliated with nor endorsed by Zygor Guides.

## Local checks and build

With LuaJIT, ZIP tools, and both Zygor client versions installed, run `./tools/check-local.sh` to check the TOC, Lua syntax, and all four built-in Zygor styles in both clients. The tests simulate loading, reload, guide windows created on demand, combat deferral, protected frames, and a missing Zygor installation.

Run `./tools/build.sh` to check and build the installable ZIP. For a local client test, run `./tools/spieltest.sh ZygorForeverSkin-Retail` or `./tools/spieltest.sh ZygorForeverSkin-Forever` from the parent WoW addon project in the Fedora terminal. WoW can stay open. Once installation succeeds, enter `/reload` in WoW chat and check the skin.
