#include "atu_popup_values.h"
#include <assert.h>
#include <string.h>
int main(void) {
    assert(atu_l_hundredths(0) == 0);
    assert(atu_l_hundredths(6) == 41);
    assert(atu_l_hundredths(16) == 110);
    assert(atu_l_hundredths(127) == 873);
    assert(atu_c_pf(0) == 0);
    assert(atu_c_pf(4) == 63);
    assert(atu_c_pf(42) == 656);
    assert(atu_c_pf(127) == 1984);
    for (unsigned i = 0; i <= 127; ++i) {
        assert(atu_l_hundredths(i) == (unsigned)(i * 6.875 + 0.5));
        assert(atu_c_pf(i) == (unsigned)(i * 15.625 + 0.5));
    }
    AtuFrame f = {0};
    f.bytes[5] = 16; f.bytes[6] = 42; f.bytes[7] = 0;
    f.bytes[21] = 6; f.bytes[22] = 0; f.bytes[23] = 1;
    char buf[128];
    atu_format_components(buf, sizeof(buf), &f, false);
    assert(strcmp(buf, "L: 1.10 µH   C: 656 pF   C–L") == 0);
    atu_format_components(buf, sizeof(buf), &f, true);
    assert(strcmp(buf, "L: 0.41 µH   C: 0 pF   L–C") == 0);
    assert(strcmp(atu_lc_name(2), "—") == 0);
    puts("PASS: all 128 L/C values, rounding and live/last LC orientation");
    return 0;
}
