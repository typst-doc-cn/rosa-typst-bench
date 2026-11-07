#!/bin/sh
set -eu
for file in /solution/*.typ; do
    cp "$file" "/work/$(basename "$file")"
done
