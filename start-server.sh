#!/bin/sh
# Resets db.json from db.seed.json, then starts json-server on port 3000.
# To keep the current data instead, run: json-server db.json
set -e
cd "$(dirname "$0")"
cp db.seed.json db.json
exec json-server db.json
