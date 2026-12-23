#!/bin/sh
set -eu
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT HUP INT TERM
cc -O2 -Wall -Wextra -Werror -pthread test_rbc.c ../button.c -o "$tmp/test_rbc"
"$tmp/test_rbc"
