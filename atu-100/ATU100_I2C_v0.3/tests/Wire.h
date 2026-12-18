#ifndef TEST_WIRE_H
#define TEST_WIRE_H
#include <cstdint>
#include <cstddef>
#include <array>
using std::uint8_t;
using std::uint16_t;
using std::uint32_t;
struct __FlashStringHelper {};
#define F(s) (reinterpret_cast<const __FlashStringHelper*>(s))
struct MockSerial {
  void begin(unsigned long) {}
  int available() { return 0; }
  int read() { return -1; }
  template <typename T> void print(T) {}
  template <typename T> void println(T) {}
};
extern MockSerial Serial;
inline uint32_t millis() { return 1000; }

struct MockWire {
  std::array<uint8_t, 32> frame{};
  std::array<uint8_t, 2> tx{};
  uint8_t count = 0, reg = 0;
  bool frozen = false;
  bool corrupt = false, wrongToken = false;
  int failRead = -1;
  void begin() {}
  void setClock(uint32_t) {}
  void beginTransmission(uint8_t) { count = 0; }
  void write(uint8_t b) { if (count < tx.size()) tx[count++] = b; }
  uint8_t endTransmission(bool) {
    if (count == 1) reg = tx[0];
    if (count == 2 && tx[0] == 0x11) {
      frozen = tx[1] != 0;
      if (frozen) {
        frame[0x1E] = wrongToken ? uint8_t(tx[1] + 1) : tx[1];
        uint8_t sum = 0;
        for (size_t i = 0; i < 31; ++i) sum += frame[i];
        frame[0x1F] = corrupt ? uint8_t(sum + 1) : sum;
      }
    }
    return 0;
  }
  uint8_t requestFrom(uint8_t, uint8_t, uint8_t) {
    return frozen && reg != failRead && reg < frame.size() ? 1 : 0;
  }
  int read() { return frame[reg]; }
};
extern MockWire Wire;
#endif
