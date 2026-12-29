![Zygor Forever Skin for Retail and Forever. A bronze compass marks the standalone skin, still available.](docs/norushflow-preview-r03.jpg)

# Zygor Forever Skin · Retail and Forever

**[The standalone skin is still available](https://github.com/norushflow/ZygorForeverSkin/releases)** for WoW Retail and Forever. Install the matching Zygor Guide Viewer separately. This unofficial skin changes its appearance and does not include the viewer.

The planned retirement requires a tested, released NoRushFlow 2.0 and a separate decision. Version 2.0 will not import settings from older add-ons.

<details>

<summary>Read the original January 2027 announcement</summary>

## A Chapter Closes.

**January 2027 announcement:** Zygor Forever Skin is planned to conclude as a standalone add-on when the next chapter of [NoRushFlow](https://github.com/norushflow/NoRushFlow-Addon) is ready and tested. NoRushFlow 2.0 will start fresh: **there will be no import or migration of settings from older add-ons.** Existing Zygor Forever Skin downloads remain available for now. This is an advance announcement, not a release or removal. Zygor Guide Viewer itself is separate and is not included.

![A Chapter Closes. Zygor Forever Skin. The next chapter: NoRushFlow.](https://media.forgecdn.net/attachments/description/1804033/description_3d475942-d3ee-4a14-b54c-38ac6da5aed0.jpg)

</details>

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
