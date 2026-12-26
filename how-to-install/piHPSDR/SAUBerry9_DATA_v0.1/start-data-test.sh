#!/bin/sh
set -eu
cd "$HOME/pihpsdr-data-v01-test"
export SAUBERRY9_MEASURE=1 SAUBERRY9_ATU=1 SAUBERRY9_DATA_RX=1
export SAUBERRY9_DATA_RX_SINK="${SAUBERRY9_DATA_RX_SINK:-sauberry_vban_rx}"
export SAUBERRY9_DATA_RX_DB="${SAUBERRY9_DATA_RX_DB:--6}"
exec ./pihpsdr-sauberry9-data-v01
