# Mochy Reze Theme

A theme module for [Mochy Music](https://mochy.fun/wiki/) — violet on near-black, hairline outlines, sharp corners, Space Grotesk.

Inspired by **Reze** (Chainsaw Man): elegant *Cafe Mode* against the cold, mechanical *Detonation Mode*.

## Install

Two ways in:

**Paste the repo link** — in Mochy, add a module → GitHub, then paste:

```
github.com/Ptynks/mochy-reze-theme
```

Mochy reads the newest release, so you also get an **update** button when a newer one ships.

**Or the file** — download the zip from [Releases](../../releases), then **Settings → Modules → Add a module → Add from a file**.

Either way: pick the zip, open the module's page, flip **Enable**.

Adding a module with the same `id` again updates it in place and keeps its switch and settings.

## Build

```sh
./build.sh
# → build/reze-theme.mochyymodule.zip
```

The build validates `module/manifest.json` before zipping.

## Layout

```text
module/
├── manifest.json   # id: reze-theme — never change it
├── icon.png        # 512×512
├── images/bg.webp  # player background, 1080×2400
├── images/finger.png # cut-out thumb drawn over the album cover (RGBA)
└── fonts/          # Space Grotesk 400/700 + OFL.txt
build.sh
```

## Current state (v0.11.0)

Player style **Reze**: an illustration of Reze holding her hand out, with the album cover resting on it, and a cut-out thumb (`images/finger.png`) drawn over the album so it reads as held. The title sits on the album's bottom edge and the artist runs up its right side like a spine — both placed by **containers** (`stack` with `align: bottom`, `rotate: -90` + `wrap`), not by per-device `x`/`y` nudges.

`designWidth: 393` (the reference screen's width in dp) makes every block scale with the phone's width, so the cover and thumb stay on the hand on **any 20:9 screen**, at any resolution or density. Screens with another aspect ratio drift vertically (the background is cropped to fill and centred, blocks are anchored to the top): 19.5:9 sits ~11 dp low, 16:9 ~87 dp low. Fix by changing the leading `space`.

Not yet: `bar`/`mini`, fuse progress, pin-pull button, Detonation Mode.

## Credits

- [Space Grotesk](https://fonts.google.com/specimen/Space+Grotesk) by Florian Karsten — SIL Open Font License (`module/fonts/OFL.txt`).
- Mochy module format by the Mochy author.

Reze is a character from *Chainsaw Man* by Tatsuki Fujimoto. This is a fan theme, not affiliated.
