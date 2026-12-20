#!/usr/bin/env python3
"""Ghép parts/*.json thành module/manifest.json (file duy nhất Mochy đọc)."""
import json
from pathlib import Path

order = ["base", "look", "theme", "bar", "player", "mini", "pages"]
files = [Path(f"parts/{name}.json") for name in order]
files += sorted(p for p in Path("parts").glob("*.json") if p not in files)

out = {}
for path in files:
    part = json.loads(path.read_text())
    dup = set(out) & set(part)
    if dup:
        raise SystemExit(f"{path}: trùng field {sorted(dup)}")
    out.update(part)

target = Path("module/manifest.json")
target.write_text(json.dumps(out, indent=2, ensure_ascii=False) + "\n")
json.loads(target.read_text())
print(f"merged {len(files)} parts -> {target}")
