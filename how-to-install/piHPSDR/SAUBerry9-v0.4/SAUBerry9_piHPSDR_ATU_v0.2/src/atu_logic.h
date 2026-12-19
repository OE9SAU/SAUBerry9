/* SAUBerry9 OE9SAU - platform independent tune logic, GPL-2.0-or-later */
#ifndef SAUBERRY9_ATU_LOGIC_H
#define SAUBERRY9_ATU_LOGIC_H
#include <stdbool.h>
#include <stdint.h>
#include "atu_i2c.h"
enum { ATU_LINK_MS=750, ATU_FRESH_MS=350, ATU_MAX_MS=30000, ATU_SHOW_MS=5000 };
typedef enum {
    AR_NONE, AR_WAIT, AR_TUNING, AR_DONE, AR_ABORT, AR_TX_LOST,
    AR_MATCH_FAILED, AR_RF_TIMEOUT, AR_LINK, AR_LIMIT, AR_RADIO_BUSY,
    AR_RADIO_CHANGED, AR_CANCEL, AR_EVENT_CHANGED, AR_NOT_READY
} AtuResult;
typedef enum { AA_NONE, AA_START, AA_STOP } AtuAction;
typedef struct {
    bool baseline, active, automatic;
    uint8_t event;
    int64_t last_good_ms, started_ms, ended_ms;
    AtuResult result;
    AtuFrame frame;
} AtuLogic;
typedef struct {
    int64_t now_ms;
    /* Non-NULL only for a newly received, validated, timely snapshot. */
    const AtuFrame *frame;
    int64_t frame_ms;
    bool automatic, radio_available, ownership_ok, cancel;
} AtuInput;
AtuAction atu_step(AtuLogic *s, const AtuInput *in);
#endif
