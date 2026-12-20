/* SAUBerry9 OE9SAU - platform independent tune logic, GPL-2.0-or-later */
#include "atu_logic.h"

static AtuAction finish(AtuLogic *s, AtuResult result, int64_t now) {
    AtuAction action = s->active && s->automatic ? AA_STOP : AA_NONE;
    s->active = false;
    s->result = result;
    s->ended_ms = now;
    return action;
}

AtuAction atu_step(AtuLogic *s, const AtuInput *in) {
    const AtuFrame *f = in->frame;
    int64_t now = in->now_ms;
    if (f && (in->frame_ms > now || now-in->frame_ms > ATU_FRESH_MS)) f = NULL;
    if (s->baseline && now-s->last_good_ms >= ATU_LINK_MS) {
        s->baseline = false;
        if (s->active) return finish(s, AR_LINK, now);
    }
    if (s->active) {
        if (in->cancel) return finish(s, AR_CANCEL, now);
        if (s->automatic && !in->ownership_ok) return finish(s, AR_RADIO_CHANGED, now);
        if (now-s->started_ms >= ATU_MAX_MS) return finish(s, AR_LIMIT, now);
    }
    if (!f) return AA_NONE;
    s->last_good_ms = in->frame_ms;
    uint8_t event = atu_event(f), status = atu_status(f), flags = atu_flags(f);
    if (!s->baseline) {
        s->baseline = true;
        s->event = event;
        return AA_NONE; /* no start on initial/reconnected pending event */
    }
    if (s->active) {
        if (event != s->event) {
            s->event = event; /* consume it; never automatically restart */
            return finish(s, AR_EVENT_CHANGED, now);
        }
        s->frame = *f;
        /* End status wins over BUSY (PIC may wait for TX off). */
        switch (status) {
            case ATU_DONE:         return finish(s, AR_DONE, now);
            case ATU_ABORT:        return finish(s, AR_ABORT, now);
            case ATU_TX_LOST:      return finish(s, AR_TX_LOST, now);
            case ATU_MATCH_FAILED: return finish(s, AR_MATCH_FAILED, now);
            case ATU_RF_TIMEOUT:   return finish(s, AR_RF_TIMEOUT, now);
            default: break;
        }
        if (!(flags & ATU_READY) || !(flags & ATU_BUSY))
            return finish(s, AR_NOT_READY, now);
        if (status == ATU_TUNING) s->result = AR_TUNING;
        else if (status != ATU_REQUEST_RF || s->result == AR_TUNING)
            return finish(s, AR_EVENT_CHANGED, now);
        return AA_NONE;
    }
    if (event == s->event) return AA_NONE;
    s->event = event; /* consume even refused or missed events */
    if (status != ATU_REQUEST_RF) return AA_NONE;
    s->frame = *f;
    if (!(flags & ATU_READY) || !(flags & ATU_BUSY))
        return finish(s, AR_NOT_READY, now);
    if (in->automatic && (!in->radio_available || (flags & ATU_RF)))
        return finish(s, AR_RADIO_BUSY, now);
    s->active = true;
    s->automatic = in->automatic;
    s->started_ms = now;
    s->result = AR_WAIT;
    return in->automatic ? AA_START : AA_NONE;
}
