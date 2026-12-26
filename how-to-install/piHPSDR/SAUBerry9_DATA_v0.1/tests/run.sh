#!/bin/sh
set -eu
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT HUP INT TERM
src="${1:-$HOME/pihpsdr-data-v01-test/src}"
cc -std=c11 -O2 -Wall -Wextra -Werror -I "$src" test_split.c -lm -o "$tmp/test_split"
"$tmp/test_split"
PYTHONDONTWRITEBYTECODE=1 python3 test_service.py
