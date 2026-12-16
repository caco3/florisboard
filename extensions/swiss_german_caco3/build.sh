#!/bin/sh
# Packs this folder into an importable FlorisBoard keyboard extension (.flex = zip, manifest at root).
set -e
cd "$(dirname "$0")"
out=../swiss_german_caco3.flex
rm -f "$out"
zip -q -X -r "$out" extension.json layouts popupMappings
echo "Built $(cd .. && pwd)/swiss_german_caco3.flex"
