#ifndef AF_MUTE_BUTTON_H
#define AF_MUTE_BUTTON_H
#include <stdbool.h>
#include <stdint.h>

#define AF_DEBOUNCE_US UINT64_C(30000)

typedef struct {
    bool raw_pressed;
    bool stable_pressed;
    uint64_t changed_at;
} af_button_t;

// A held button at startup must be released before its first press event.
static inline void af_button_init(af_button_t *b, bool pressed, uint64_t now)
{
    b->raw_pressed = pressed;
    b->stable_pressed = pressed;
    b->changed_at = now;
}

// A single event per debounced press; never repeat while held.
static inline bool af_button_poll(af_button_t *b, bool pressed, uint64_t now)
{
    if (pressed != b->raw_pressed) {
        b->raw_pressed = pressed;
        b->changed_at = now;
    }
    if (pressed != b->stable_pressed && now - b->changed_at >= AF_DEBOUNCE_US) {
        b->stable_pressed = pressed;
        return pressed;
    }
    return false;
}
#endif
