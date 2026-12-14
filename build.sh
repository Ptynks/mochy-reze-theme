#!/bin/sh
# Đóng gói module/ thành zip mà Mochy cài được. dist/ được commit vào repo để tải trực tiếp.
set -e
cd "$(dirname "$0")"

python3 -c "import json; json.load(open('module/manifest.json'))"

mkdir -p dist
rm -f dist/reze-theme.mochyymodule.zip
cd module && zip -q -X -r ../dist/reze-theme.mochyymodule.zip . -x ".*" && cd ..

echo "built dist/reze-theme.mochyymodule.zip"
