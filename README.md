# Mochy Reze Theme

A theme module for [Mochy Music](https://mochy.fun/wiki/) — violet on near-black, hairline outlines, sharp corners, Space Grotesk.

Inspired by **Reze** (Chainsaw Man): elegant *Cafe Mode* against the cold, mechanical *Detonation Mode*.

## Install

The built zip lives in the repo, so you can grab it directly:

```
dist/reze-theme.mochyymodule.zip
```

1. Download it (raw file, or clone the repo).
2. In Mochy: **Settings → Modules → Add a module → Add from a file**.
3. Pick the zip, then open the module's page and flip **Enable**.

Adding a zip with the same `id` again updates the module in place and keeps its switch and settings.

> A GitHub release with the zip is not published yet, so pasting the repo link into Mochy won't find a module. Use the file for now.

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
