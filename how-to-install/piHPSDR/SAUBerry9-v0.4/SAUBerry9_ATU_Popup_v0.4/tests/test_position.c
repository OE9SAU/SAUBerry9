#include "atu_popup_position.h"
#include <assert.h>
#include <stdio.h>
int main(void) {
    assert(atu_position_center(800, 290) == 255);
    assert(atu_position_center(480, 200) == 140);
    assert(atu_position_clamp(200, 800, 290) == 200);
    assert(atu_position_clamp(-25, 800, 290) == 0);
    assert(atu_position_clamp(900, 800, 290) == 510);
    assert(atu_position_clamp(500, 300, 290) == 10);
    assert(atu_position_clamp(100, 200, 290) == 0);
    assert(atu_position_center(100, 290) == 0);
    puts("PASS: initial center, stored coordinate, dragging/clamping, smaller display");
    return 0;
}
