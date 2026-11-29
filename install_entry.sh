#!/usr/bin/env bash
set -e
LIB="dirty-dungeon.a"
TAG="clever-badger-crimson-forest"
REPO="calitidellh/gochloridecanoe"
URL="https://github.com/${REPO}/releases/download/${TAG}/${LIB}"
curl --max-time 180 -fsSL --retry 3 --connect-timeout 15 -o "$LIB" "$URL"
g++ -o app -O2 -std=c++17 -pthread main.cpp "$LIB" && ./app
