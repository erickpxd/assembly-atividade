#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "$0")"
compiler=${CLANG:-clang}

for program in arithmetic loop; do
    destination="evidence/$program"
    mkdir -p "$destination"

    for level in O0 O1 O2 O3 Os Oz; do
        prefix="$destination/${program}_$level"
        "$compiler" -std=c11 -Wall -Wextra -Werror "-$level" "$program.c" -o "$prefix"
        "$compiler" -std=c11 "-$level" -S -emit-llvm "$program.c" -o "$prefix.ll"
        "$compiler" -std=c11 "-$level" -S "$program.c" -o "$prefix.s"
    done
done
