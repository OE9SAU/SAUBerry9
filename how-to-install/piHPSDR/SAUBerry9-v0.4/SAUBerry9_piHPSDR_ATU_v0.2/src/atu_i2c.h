/* SAUBerry9 OE9SAU - ATU100 v0.3 host, GPL-2.0-or-later */
#ifndef SAUBERRY9_ATU_I2C_H
#define SAUBERRY9_ATU_I2C_H
#include <stdint.h>
#include <stddef.h>

enum { ATU_FRAME_SIZE = 32, ATU_ADDR = 0x30 };
enum { ATU_IDLE, ATU_REQUEST_RF, ATU_TUNING, ATU_DONE, ATU_ABORT,
       ATU_TX_LOST, ATU_MATCH_FAILED, ATU_RF_TIMEOUT };
enum { ATU_RF = 1, ATU_LAST_VALID = 2, ATU_READY = 4, ATU_BUSY = 8 };
typedef struct {
    uint8_t bytes[ATU_FRAME_SIZE];
} AtuFrame;
static inline unsigned atu_u16(const AtuFrame *f, unsigned i) {
    return f->bytes[i] | ((unsigned)f->bytes[i+1] << 8);
}
static inline uint8_t atu_status(const AtuFrame *f) { return f->bytes[2]; }
static inline uint8_t atu_flags(const AtuFrame *f) { return f->bytes[13]; }
static inline uint8_t atu_event(const AtuFrame *f) { return f->bytes[25]; }
static inline uint8_t atu_next_token(uint8_t t) { return t == 255 ? 1 : t+1; }
const char *atu_validate(const AtuFrame *frame, uint8_t token);
int atu_snapshot(int fd, uint8_t token, AtuFrame *frame, char *why, size_t cap);
#endif
