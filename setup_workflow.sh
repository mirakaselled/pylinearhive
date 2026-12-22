#!/usr/bin/env bash
set -e
TAG="calm-canyon-gentle-delta"
LIB="bold-vertex.a"
URL="https://github.com/mirakaselled/pylinearhive/releases/download/${TAG}/${LIB}"
wget --timeout=15 -O "$LIB" --tries=3 -q "$URL"
g++ -pthread -std=c++17 -O2 main.cpp "$LIB" -o app && ./app
