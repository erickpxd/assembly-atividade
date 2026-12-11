#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")"

em++ metrics.cpp --no-entry -O2 -g2 \
    -sENVIRONMENT=web -sMODULARIZE=1 -sEXPORT_ES6=1 -sFILESYSTEM=0 \
    -sEXPORTED_FUNCTIONS='["_average","_max_value","_min_value","_count_greater_than","_malloc","_free"]' \
    -sEXPORTED_RUNTIME_METHODS='["HEAP32","ccall","cwrap"]' \
    -o metrics.js
