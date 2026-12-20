#!/bin/sh
set -eu
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT HUP INT TERM
cc -std=c11 -O2 -Wall -Wextra -Wpedantic -Werror -I../src test_position.c -o "$tmp/test_position"
"$tmp/test_position"
cc -std=c11 -O2 -Wall -Wextra -Wpedantic -Werror -I../src test_values.c -o "$tmp/test_values"
"$tmp/test_values"
