#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/firmware/ATU100_N7DCC_dl4jal"
gpasm -c -w1 mc_i2c_v03.pic
gplink -o mc_i2c_v03.hex -c -a inhx32 -m mc_i2c_v03.o
ls -l mc_i2c_v03.hex mc_i2c_v03.map
