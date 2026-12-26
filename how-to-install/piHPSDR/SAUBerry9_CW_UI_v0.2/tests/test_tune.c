#include "sauberry_cw_tune.h"
#include <assert.h>
#include <stdio.h>
int main(void) {
    sb9_cw_tune s={0};
    assert(!sb9_cw_tune_ready(&s,0));
    assert(!sb9_cw_tune_update(&s,14025000,1,1000000));
    assert(sb9_cw_tune_ready(&s,1000000));
    /* AF etc. not part of the tuning key. */
    assert(!sb9_cw_tune_update(&s,14025000,1,1100000));
    assert(sb9_cw_tune_update(&s,14025010,1,1200000));
    assert(!sb9_cw_tune_ready(&s,1549999));
    assert(sb9_cw_tune_update(&s,14025020,1,1300000));
    assert(!sb9_cw_tune_update(&s,14025020,1,1400000));
    assert(!sb9_cw_tune_ready(&s,1649999));
    assert(sb9_cw_tune_ready(&s,1650000));
    /* CWL -> CWU at unchanged frequency. */
    assert(sb9_cw_tune_update(&s,14025020,2,1700000));
    assert(!sb9_cw_tune_ready(&s,2049999));
    assert(sb9_cw_tune_ready(&s,2050000));
    s=(sb9_cw_tune){0};
    assert(!sb9_cw_tune_update(&s,7000000,1,3000000));
    assert(sb9_cw_tune_ready(&s,3000000));
    puts("VFO reset/350 ms debounce: PASS");
}
