/* SAUBerry9 OE9SAU - popup coordinate helper, GPL-2.0-or-later */
#ifndef SAUBERRY9_ATU_POPUP_POSITION_H
#define SAUBERRY9_ATU_POPUP_POSITION_H
static inline int atu_position_clamp(int pos, int extent, int size) {
    const int limit = extent > size ? extent - size : 0;
    return pos < 0 ? 0 : (pos > limit ? limit : pos);
}
static inline int atu_position_center(int extent, int size) {
    return extent > size ? (extent - size) / 2 : 0;
}
#endif
