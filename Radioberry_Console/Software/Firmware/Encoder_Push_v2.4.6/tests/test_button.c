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
    af_button_t buttons[4];
    for (int i = 0; i < 4; ++i)
        af_button_init(&buttons[i], false, 0);
    // Independently and simultaneously pressed buttons.
    for (int i = 0; i < 4; ++i)
        assert(!af_button_poll(&buttons[i], true, 1000));
    for (int i = 0; i < 4; ++i)
        assert(af_button_poll(&buttons[i], true, 31000));
    for (int i = 0; i < 4; ++i)
        assert(!af_button_poll(&buttons[i], true, 100000));
    // Release and press one without changing the state of the others.
    assert(!af_button_poll(&buttons[2], false, 101000));
    assert(!af_button_poll(&buttons[2], false, 131000));
    assert(!af_button_poll(&buttons[2], true, 132000));
    assert(af_button_poll(&buttons[2], true, 162000));
    assert(!af_button_poll(&buttons[0], true, 162000));
    assert(!af_button_poll(&buttons[1], true, 162000));
    assert(!af_button_poll(&buttons[3], true, 162000));
    puts("PASS: four independent pushbuttons, debounce, bounce, hold, release, initial held button");
}
