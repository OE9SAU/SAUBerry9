#!/bin/sh
set -eu
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT HUP INT TERM
cc -std=c11 -O2 -Wall -Wextra -Wpedantic -Werror -I../src \
  test_atu.c ../src/atu_logic.c ../src/atu_i2c.c -Wl,--wrap=ioctl -o "$tmp/test_atu"
"$tmp/test_atu"
