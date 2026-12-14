---
type: project
topic: android
status: active
created: 2026-12-14
tags:
  - mochy
  - theme
  - compose
---

# Mochy Reze Theme

Theme cho app nghe nhạc Mochy, đóng gói dạng module (`manifest.json` + asset → `.mochyymodule.zip`).

Design system nguồn: `Downloads/reze_ui_ux_design_system_guidelines.md` (Reze — *Cafe Mode* thanh lịch ↔ *Detonation Mode* cơ khí, lấy cảm hứng nhân vật Reze / Bomb Devil).

## Trạng thái

- [x] Khung project + `manifest.json` (cài được)
- [x] `build.sh` đóng gói zip, validate JSON trước khi zip
- [x] Icon 512×512 từ ảnh Reze
- [x] `author`: `ptynks`
- [x] **Tổng quan màu + shape + font** (v0.2.0): `look` / `theme` / `font` theo guideline
- [ ] Player (`player`): cover, title, artist, progress, controls
- [ ] Nav bar (`bar`) + mini player (`mini`) + glass
- [ ] Micro-interaction: `press: flicker`, `motion`, fuse progress (cần shader/keyframes)
- [ ] Test trên máy thật, chụp before/after

## Đã map từ guideline → manifest

| Guideline | Field | Giá trị |
|---|---|---|
| `--bg-primary` Obsidian Choker | `theme.colors.background` | `#121216` |
| `--bg-surface` Gunmetal Torpedo | `theme.colors.surface` | `#1E1E26` |
| `--color-primary` Reze Violet | `theme.colors.accent` + `look.accentColor` | `#6B5B95` |
| `--text-primary` Crisp Linen | `theme.colors.ink` | `#F4F4F6` |
| `--text-secondary` Muted Ash | `theme.colors.muted` | `#9CA3AF` |
| `--border-subtle` Hairline Steel | `theme.colors.line` + `theme.outline: 1` | `#1FF4F4F6` |
| `--color-accent` Detonation Orange | `theme.colors.press` | `#FF4D2D` |
| Thẻ bo 4–8px | `look.thumbnailCornerRadius` | `8` |
| Display Space Grotesk | `font` + `scope: app` | SpaceGrotesk 400/700 |

Chưa map được (cần player/bar/shader, làm sau):
- Nút pill (`999px`) cho CTA — `bar.indicator` / `button` block
- Fuse progress (đốm lửa cam ở đầu mút) — `progress` + shader/keyframes
- Pin-pull action + duality switcher — `button`/`actions` + settings
- Torpedo geometry — `path`/`shape` blocks

## Cấu trúc

```
Mochy Reze Theme/
├── Mochy Reze Theme.md     # note này
├── build.sh                # zip module/ → build/reze-theme.mochyymodule.zip
├── .gitignore              # bỏ qua build/
└── module/
    ├── manifest.json       # id: reze-theme (GIỮ NGUYÊN sau khi publish)
    ├── icon.png            # 512×512
    └── fonts/              # SpaceGrotesk 400/700 + OFL.txt
```

## Build & cài

```bash
./build.sh
```

Sếp tự cài: **Settings → Modules → Add a module → Add from a file** → chọn `build/reze-theme.mochyymodule.zip`. Zip luôn được đẩy sẵn lên máy tại `/sdcard/Download/reze-theme.mochyymodule.zip`.

Sửa xong build lại, thêm lại zip cùng `id` là update in-place (giữ switch + settings).

## Quy tắc khi sửa

- `id` không đổi; `version` tăng mỗi lần build lại.
- Mọi giá trị số/bool trong manifest đều nhận dạng chuỗi (`"true"`, `"24"`).
- Shader AGSL / font chỉ có trong zip, không dùng được link manifest.
- Android < 13 bỏ qua shader → theme vẫn phải đẹp khi thiếu chúng.
- `outline > 0` sẽ tự bật dropdown style `outlined` — đúng tinh thần hairline của ref.
- Tham khảo field đầy đủ: [[Mochy Module System]]; số liệu thị giác app gốc: [[Mochy Design Style]].

## Docs

- Guideline thiết kế: `Downloads/reze_ui_ux_design_system_guidelines.md`
- Wiki chính chủ: <https://mochy.fun/wiki/> — *Looks*, *Whole-app theme*, *Fonts*, *Example: RetroCRT*
- Tổng hợp nội bộ: [[Mochy Module System]]

## Liên quan

- [[Mochy Module System]] — cấu trúc module/field của manifest
- [[Mochy Design Style]] — spec đo từ app gốc
- [[mobile-mcp]] — test theme trên máy thật
