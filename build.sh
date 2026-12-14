#!/bin/sh
# Đóng gói module/ thành zip mà Mochy cài được.
set -e
cd "$(dirname "$0")"

python3 -c "import json; json.load(open('module/manifest.json'))"

mkdir -p build
rm -f build/reze-theme.mochyymodule.zip
cd module && zip -q -X -r ../build/reze-theme.mochyymodule.zip . -x ".*" && cd ..

echo "built build/reze-theme.mochyymodule.zip"
