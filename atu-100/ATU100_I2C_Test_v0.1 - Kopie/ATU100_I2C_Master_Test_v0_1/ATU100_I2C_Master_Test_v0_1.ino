#include <Wire.h>
const uint8_t ATU = 0x30;
int readReg(uint8_t reg) {
  Wire.beginTransmission(ATU);
  Wire.write(reg);
  if (Wire.endTransmission() != 0) return -1;
  if (Wire.requestFrom(ATU, (uint8_t)1) != 1) return -1;
  return Wire.read();
}
bool writeReg(uint8_t reg, uint8_t value) {
  Wire.beginTransmission(ATU);
  Wire.write(reg); Wire.write(value);
  return Wire.endTransmission() == 0;
}
void setup() {
  Serial.begin(115200);
  Wire.begin(); Wire.setClock(100000);
#if defined(WIRE_HAS_TIMEOUT)
  Wire.setWireTimeout(25000, true);
#endif
  Serial.println(F("ATU100 I2C Master Test v0.1 - 1=BUSY, 0=IDLE"));
}
void loop() {
  while (Serial.available()) {
    char c = Serial.read();
    if (c == '0' || c == '1') {
      Serial.println(writeReg(0x10, c-'0') ? F("WRITE ACK") : F("WRITE ERROR"));
    }
  }
  static unsigned long last = 0;
  if (millis()-last < 500) return;
  last = millis();
  int v=readReg(0), b=readReg(1), s=readReg(2), swr=readReg(3), p=readReg(4);
  if(v<0 || b<0 || s<0 || swr<0 || p<0) { Serial.println(F("I2C ERROR")); return; }
  Serial.print(F("FW=0.")); Serial.print(v);
  Serial.print(F(" TUNE=")); Serial.print(b ? F("PRESSED") : F("RELEASED"));
  Serial.print(F(" STATUS=")); Serial.print(s ? F("BUSY") : F("IDLE"));
  Serial.print(F(" SWR=")); Serial.print(swr/100.0,2);
  Serial.print(F(" P=")); Serial.print(p/10.0,1); Serial.println(F(" W (SIM)"));
}
