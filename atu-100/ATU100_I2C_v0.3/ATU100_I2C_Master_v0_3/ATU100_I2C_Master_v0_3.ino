// SAUBerry9 ATU100 I2C v0.3 - read-only UNO testmaster
// A4 SDA, A5 SCL, common GND, external 4.7k pull-ups (5V UNO/PIC).
// No PTT, RF, relay or TUNE output. Only diagnostic writes.
#include <Wire.h>

const uint8_t ATU_ADDR = 0x30;
const uint8_t SNAP_BYTES = 0x20;
const uint8_t FLAGS_REG = 0x0D;
uint8_t token = 0;
uint32_t good = 0, errors = 0;
uint32_t lastPoll = 0;
bool haveEvent = false;
uint8_t lastEvent = 0, lastState = 0;

bool writeReg(uint8_t reg, uint8_t val) {
  Wire.beginTransmission(ATU_ADDR);
  Wire.write(reg);
  Wire.write(val);
  return Wire.endTransmission(true) == 0;
}

int readReg(uint8_t reg) {
  Wire.beginTransmission(ATU_ADDR);
  Wire.write(reg);
  if (Wire.endTransmission(false) != 0) return -1;
  if (Wire.requestFrom(ATU_ADDR, (uint8_t)1, (uint8_t)true) != 1) return -1;
  return Wire.read();
}

uint16_t get16(const uint8_t *frame, uint8_t reg) {
  return uint16_t(frame[reg]) | (uint16_t(frame[reg + 1]) << 8);
}

bool readSnapshot(uint8_t *frame) {
  // Nonzero token freezes the registers; 0 releases the freeze.
  if (++token == 0) ++token;
  bool ok = writeReg(0x11, token);
  if (ok) {
    for (uint8_t i = 0; i < SNAP_BYTES; ++i) {
      int n = readReg(i);
      if (n < 0) { ok = false; break; }
      frame[i] = uint8_t(n);
    }
  }
  // Release even after partial reads. A subsequent snapshot always replaces it.
  if (!writeReg(0x11, 0)) ok = false;
  if (!ok) return false;
  uint8_t sum = 0;
  for (uint8_t i = 0; i < 0x1F; ++i) sum += frame[i];
  return frame[0] == 3 && frame[0x1E] == token && frame[0x1F] == sum &&
         frame[1] <= 1 && frame[2] <= 7 && frame[5] <= 127 &&
         frame[6] <= 127 && frame[7] <= 1 && (frame[FLAGS_REG] & 0xF0) == 0 &&
         (!(frame[FLAGS_REG] & 2) ||
          ((frame[0x18] == 3 || frame[0x18] == 6) &&
           frame[0x15] <= 127 && frame[0x16] <= 127 && frame[0x17] <= 1));
}

const __FlashStringHelper* statusName(uint8_t s) {
  switch (s) {
    case 0: return F("IDLE");
    case 1: return F("REQUEST_RF");
    case 2: return F("TUNING");
    case 3: return F("DONE");
    case 4: return F("ABORT");
    case 5: return F("TX_LOST");
    case 6: return F("MATCH_FAILED");
    case 7: return F("RF_TIMEOUT");
    default: return F("UNKNOWN");
  }
}

void printScaled(uint16_t val, uint8_t decimals) {
  const uint16_t div = decimals == 2 ? 100 : 10;
  Serial.print(val / div);
  Serial.print('.');
  if (decimals == 2 && val % div < 10) Serial.print('0');
  Serial.print(val % div);
}

void printFrame(const uint8_t *r) {
  const uint8_t flags = r[FLAGS_REG];
  Serial.print(F("FW=0.")); Serial.print(r[0]);
  Serial.print(F(" TUNE=")); Serial.print(r[1] ? F("PRESSED") : F("RELEASED"));
  Serial.print(F(" STATUS=")); Serial.print(statusName(r[2]));
  Serial.print(F(" READY=")); Serial.print((flags & 4) != 0);
  Serial.print(F(" BUSY=")); Serial.print((flags & 8) != 0);
  Serial.print(F(" RF=")); Serial.print((flags & 1) != 0);
  Serial.print(F(" SWR=")); printScaled(get16(r, 3), 2);
  Serial.print(F(" P=")); printScaled(get16(r, 0x0B), 1); Serial.print(F("W"));
  Serial.print(F(" L=")); Serial.print(r[5]);
  Serial.print(F(" C=")); Serial.print(r[6]);
  Serial.print(F(" LC=")); Serial.print(r[7]);
  Serial.print(F(" FWD_ADC=")); Serial.print(get16(r, 8));
  if (flags & 2) {
    Serial.print(F(" LAST_SWR=")); printScaled(get16(r, 0x0E), 2);
    Serial.print(F(" LAST_P=")); printScaled(get16(r, 0x13), 1); Serial.print(F("W"));
    Serial.print(F(" LAST_L=")); Serial.print(r[0x15]);
    Serial.print(F(" LAST_C=")); Serial.print(r[0x16]);
    Serial.print(F(" LAST_LC=")); Serial.print(r[0x17]);
    Serial.print(F(" LAST_RESULT=")); Serial.print(statusName(r[0x18]));
  } else Serial.print(F(" LAST=---"));
  Serial.print(F(" EVENT=")); Serial.print(r[0x19]);
  Serial.print(F(" ECHO=")); Serial.print(r[0x0A]);
  Serial.print(F(" OK=")); Serial.print(good);
  Serial.print(F(" ERR=")); Serial.println(errors);
}

void setup() {
  Serial.begin(115200);
  Wire.begin();
  Wire.setClock(100000);
#if defined(WIRE_HAS_TIMEOUT)
  Wire.setWireTimeout(25000, true);
#endif
  Serial.println(F("SAUBerry9 ATU100 I2C v0.3 TESTMASTER"));
  Serial.println(F("1/0=Echo; a=Status quittieren (nur nicht BUSY); keine HF-Steuerung"));
}

void loop() {
  while (Serial.available()) {
    int c = Serial.read();
    bool ok;
    if (c == '1' || c == '0') {
      ok = writeReg(0x10, c == '1' ? 1 : 0);
      Serial.print(F("ECHO WRITE: "));
    } else if (c == 'a' || c == 'A') {
      ok = writeReg(0x12, 0xA5);
      Serial.print(F("ACK SENT (Status pruefen): "));
    } else continue;
    Serial.println(ok ? F("I2C OK") : F("I2C ERROR"));
  }
  // Poll fast enough for transitions; status lines less frequent.
  uint32_t now = millis();
  if (uint32_t(now - lastPoll) < 150) return;
  lastPoll = now;
  uint8_t r[SNAP_BYTES];
  bool ok = readSnapshot(r);
  if (!ok) {
    ++errors;
    Serial.print(F("ATU 0x30: SNAPSHOT ERROR #")); Serial.println(errors);
    return; // Never publish mixed or partial values.
  }
  ++good;
  if (!haveEvent || r[0x19] != lastEvent || r[2] != lastState || good % 3 == 0) {
    printFrame(r);
    lastEvent = r[0x19];
    lastState = r[2];
    haveEvent = true;
  }
}
