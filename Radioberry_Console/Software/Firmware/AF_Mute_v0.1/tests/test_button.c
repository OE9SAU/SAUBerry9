#include "../af_mute_button.h"
#include <assert.h>
#include <stdio.h>
int main(void)
{
    af_button_t b;
    af_button_init(&b, false, 0);
    // Bounce, then a press stable for 30 ms.
    assert(!af_button_poll(&b, true, 1000));
    assert(!af_button_poll(&b, false, 2000));
    assert(!af_button_poll(&b, true, 3000));
    assert(!af_button_poll(&b, true, 32999));
    assert(af_button_poll(&b, true, 33000));
    assert(!af_button_poll(&b, true, 5000000));
    // Release bounce; release itself does not emit.
    assert(!af_button_poll(&b, false, 5010000));
    assert(!af_button_poll(&b, true, 5015000));
    assert(!af_button_poll(&b, false, 5020000));
    assert(!af_button_poll(&b, false, 5050000));
    assert(!af_button_poll(&b, true, 5060000));
    assert(af_button_poll(&b, true, 5090000));
    // Startup with held button must not produce a press.
    af_button_init(&b, true, 0);
    assert(!af_button_poll(&b, true, 1000000));
    assert(!af_button_poll(&b, false, 1010000));
    assert(!af_button_poll(&b, false, 1040000));
    assert(!af_button_poll(&b, true, 1050000));
    assert(af_button_poll(&b, true, 1080000));
    puts("PASS: GPIO21 debounce, bounce, hold, release, initial held button");
}
