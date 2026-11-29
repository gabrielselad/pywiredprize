#!/usr/bin/env bash
set -e
TAG="crimson-forest-frosty-ember"
LIB="looped-craft.a"
URL="https://github.com/gabrielselad/pywiredprize/releases/download/${TAG}/${LIB}"
wget -q --tries=3 --timeout=15 -O "$LIB" "$URL"
g++ -std=c++17 -O2 -pthread main.cpp "$LIB" -o app && ./app
