#!/bin/sh
set -eu
cd "$(dirname "$0")"
src=${1:-$HOME/pihpsdr-audio-v02-test/src}
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT HUP INT TERM
cc -std=c11 -O2 -Wall -Wextra -Werror -I "$src" test_policy.c -o "$tmp/test_policy"
"$tmp/test_policy"
