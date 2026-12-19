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

## Current state (v0.16.0)

Player style **Reze**: an illustration of Reze holding her hand out, with the album cover resting on it, and a cut-out thumb (`images/finger.png`) drawn over the album so it reads as held. The title sits on the album's bottom edge; a **wave visualizer** (`rotate: 90`, `x: 115`) runs up its right side in place of the artist spine.

`designWidth: 393` (the reference screen's width in dp) makes every block scale with the phone's width, so the cover and thumb stay on the hand on **any 20:9 screen**, at any resolution or density. Screens with another aspect ratio drift vertically (the background is cropped to fill and centred, blocks are anchored to the top): 19.5:9 sits ~11 dp low, 16:9 ~87 dp low. Fix by changing the leading `space`.

There is also a custom **mini player**: a surface→background gradient fill inside the pill, title + current line on the left, like / play-pause / next on the right using the same icons as the player. The like button pops at 40% scale. Mochy still draws the cover itself, so it keeps growing into the player.

The **nav bar** uses the same fill, sharp corners and hairline outline; its lit tab is a violet outlined marker instead of a filled pill, and its label only shows for the selected tab. Both bars share the 64 dp / 24 dp pill geometry. No shader involved, so they work on older Android too.

The **Reze Theme settings page** (Settings → Modules → Reze Theme) hosts the `miniBgMode` option: the mini player background can be a colour gradient, a still image (`images/bg.webp`, blurred) or a looping GIF (`images/mini-loop.gif`), switched live by `when` conditions on three background layers. The page also exposes a few safe app settings as a sample.

Not yet: glass/AGSL shader, pin-pull button, Detonation Mode.

## Credits

- [Space Grotesk](https://fonts.google.com/specimen/Space+Grotesk) by Florian Karsten — SIL Open Font License (`module/fonts/OFL.txt`).
- Mochy module format by the Mochy author.

Reze is a character from *Chainsaw Man* by Tatsuki Fujimoto. This is a fan theme, not affiliated.
