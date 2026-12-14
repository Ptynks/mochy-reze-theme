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

**Or the file** — download the zip from [Releases](../../releases) (or `dist/`), then **Settings → Modules → Add a module → Add from a file**.

Either way: pick the zip, open the module's page, flip **Enable**.

Adding a module with the same `id` again updates it in place and keeps its switch and settings.

## Build

```sh
./build.sh
# → build/reze-theme.mochyymodule.zip
```

The build validates `module/manifest.json` before zipping.

## Layout

```
module/
├── manifest.json   # id: reze-theme — never change it
├── icon.png        # 512×512
└── fonts/          # Space Grotesk 400/700 + OFL.txt
build.sh
```

## Current state (v0.2.0)

Mapped from the design system: colours, `outline`, `corners`, `thumbnailCornerRadius`, app-wide Space Grotesk.

Not yet: custom `player`, `bar`/`mini`, fuse progress, pin-pull button, Detonation Mode.

## Credits

- [Space Grotesk](https://fonts.google.com/specimen/Space+Grotesk) by Florian Karsten — SIL Open Font License (`module/fonts/OFL.txt`).
- Mochy module format by the Mochy author.

Reze is a character from *Chainsaw Man* by Tatsuki Fujimoto. This is a fan theme, not affiliated.
