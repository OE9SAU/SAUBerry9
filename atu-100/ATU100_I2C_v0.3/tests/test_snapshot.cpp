#include "Wire.h"
#include <cassert>
#include <iostream>
MockWire Wire;
MockSerial Serial;
#include "../ATU100_I2C_Master_v0_3/ATU100_I2C_Master_v0_3.ino"

int main() {
  Wire.frame[0] = 3;
  Wire.frame[2] = 3;
  Wire.frame[3] = 135;
  Wire.frame[0x0B] = 96;
  Wire.frame[0x0D] = 7; // RF, LAST, READY
  Wire.frame[0x0E] = 135;
  Wire.frame[0x13] = 0xE8;
  Wire.frame[0x14] = 3; // 100 W
  Wire.frame[0x18] = 3;
  uint8_t r[SNAP_BYTES];
  assert(readSnapshot(r));
  assert(!Wire.frozen);
  assert(get16(r, 3) == 135);
  assert(get16(r, 0x0B) == 96);
  assert(get16(r, 0x13) == 1000);
  Wire.corrupt = true;
  assert(!readSnapshot(r) && !Wire.frozen);
  Wire.corrupt = false;
  Wire.wrongToken = true;
  assert(!readSnapshot(r) && !Wire.frozen);
  Wire.wrongToken = false;
  Wire.failRead = 7;
  assert(!readSnapshot(r) && !Wire.frozen);
  Wire.failRead = -1;
  Wire.frame[2] = 8;
  assert(!readSnapshot(r));
  Wire.frame[2] = 3;
  Wire.frame[0] = 2;
  assert(!readSnapshot(r));
  Wire.frame[0] = 3;
  Wire.frame[0x0D] = 0x80;
  assert(!readSnapshot(r));
  Wire.frame[0x0D] = 7;
  Wire.frame[0x18] = 5;
  assert(!readSnapshot(r));
  Wire.frame[0x18] = 3;
  token = 255;
  assert(readSnapshot(r) && token == 1);
  std::cout << "Snapshot parser: valid, checksum, token, partial read, invalid status/version/flags/result and token rollover: OK\n";
}
