// SAUBerry9 ATU100 v0.2 -- I2C-Testmaster
// Arduino UNO / ATmega328P; SDA A4, SCL A5; PIC MSSP2 address 0x30
// PIC must have its own 5V supply, common GND, 4.7k pull-ups to 5V.
// NOT suitable for direct connection to Raspberry Pi 3.3V I2C!
#include <Wire.h>

const byte ATU_ADDR = 0x30;

int readRegister(byte reg) {
  Wire.beginTransmission(ATU_ADDR);
  Wire.write(reg);
  if (Wire.endTransmission(false) != 0) return -1;
  if (Wire.requestFrom(ATU_ADDR, (uint8_t)1, (uint8_t)true) != 1) return -1;
  return Wire.read();
}

bool writeRegister(byte reg, byte data) {
  Wire.beginTransmission(ATU_ADDR);
  Wire.write(reg);
  Wire.write(data);
  return Wire.endTransmission(true) == 0;
}

const char* statusName(int status) {
  switch (status) {
    case 0: return "IDLE";
    case 1: return "REQUEST_RF";
    case 2: return "TUNING";
    case 3: return "DONE";
    case 4: return "ABORT";
    case 5: return "TX_LOST";
    default: return "UNKNOWN";
  }
}

void setup() {
  Serial.begin(115200);
  Wire.begin();
  Wire.setClock(100000);
  delay(300);
  Serial.println(F("SAUBerry9 ATU100 I2C v0.2 TESTMASTER"));
  Serial.println(F("'1'/'0' schreibt nur Test-Echo (0x10), keine ATU-Aktion"));
}

void loop() {
  while (Serial.available()) {
    int c = Serial.read();
    if (c == '1' || c == '0') {
      bool ok = writeRegister(0x10, c == '1' ? 1 : 0);
      Serial.print(F("WRITE 0x10: "));
      Serial.println(ok ? F("OK") : F("ERROR"));
    }
  }
  int fw = readRegister(0x00);
  if (fw < 0) {
    Serial.println(F("ATU 0x30: KEINE I2C-ANTWORT"));
    delay(500);
    return;
  }
  int button = readRegister(0x01);
  int status = readRegister(0x02);
  int lo = readRegister(0x03);
  int hi = readRegister(0x04);
  int l = readRegister(0x05);
  int c = readRegister(0x06);
  int lc = readRegister(0x07);
  int echo = readRegister(0x0A);
  Serial.print(F("FW=0.")); Serial.print(fw);
  Serial.print(F(" TUNE="));
  Serial.print(button == 1 ? F("PRESSED") : button == 0 ? F("RELEASED") : F("ERROR"));
  Serial.print(F(" STATUS=")); Serial.print(statusName(status));
  if (lo >= 0 && hi >= 0) {
    unsigned int swr = (unsigned int)lo | ((unsigned int)hi << 8);
    Serial.print(F(" SWR="));
    Serial.print(swr / 100); Serial.print('.');
    if (swr % 100 < 10) Serial.print('0');
    Serial.print(swr % 100);
  } else Serial.print(F(" SWR=ERROR"));
  Serial.print(F(" L=")); Serial.print(l);
  Serial.print(F(" C=")); Serial.print(c);
  Serial.print(F(" LC=")); Serial.print(lc);
  Serial.print(F(" ECHO=")); Serial.println(echo);
  delay(400);
}
