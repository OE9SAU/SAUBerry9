/* SAUBerry9 OE9SAU - display values for the dl4jal ATU firmware,
 * GPL-2.0-or-later. These are nominal component values, not measurements. */
#ifndef SAUBERRY9_ATU_POPUP_VALUES_H
#define SAUBERRY9_ATU_POPUP_VALUES_H
#include "atu_i2c.h"
#include <stdbool.h>
#include <stdio.h>

/* mc.pic: berlgesamt = mask * 0.06875 uH; bercgesamt = mask * 15.625 pF.
 * Round to the LCD precision (two decimal places in uH, whole pF). */
static inline unsigned atu_l_hundredths(unsigned mask) { return (mask * 55u + 4u) / 8u; }
static inline unsigned atu_c_pf(unsigned mask) { return (mask * 125u + 4u) / 8u; }
static inline const char *atu_lc_name(unsigned lc) {
    return lc == 1 ? "L–C" : lc == 0 ? "C–L" : "—";
}
static inline void atu_format_components(char *buf, size_t cap,
                                         const AtuFrame *frame, bool last) {
    const unsigned l = atu_l_hundredths(frame->bytes[last ? 0x15 : 0x05]);
    const unsigned c = atu_c_pf(frame->bytes[last ? 0x16 : 0x06]);
    const unsigned lc = frame->bytes[last ? 0x17 : 0x07];
    snprintf(buf, cap, "L: %u.%02u µH   C: %u pF   %s", l / 100u, l % 100u, c, atu_lc_name(lc));
}
#endif
