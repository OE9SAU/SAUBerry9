// SAUBerry9 v0.7: C ABI adapter for the MIT-licensed HamFist beam search.
// The audio and timing front end is unchanged from the SAUBerry9 DSP.
#include "beam_bridge.h"
#include "hamfist/cw_decode.h"
#include <algorithm>
#include <new>
#include <string>
struct cw_beam {
    c_cw_decoder decoder{0};
    cw_output out;
    void *user;
    bool last_mark=false, active=false;
    unsigned pending_events=0;
    cw_beam(cw_output o,void *u):out(o),user(u) {}
    void feed(bool on,float ms,float dit,float gap1,float gap3) {
        decoder.set_timing(dit,gap1,gap3);
        s_observation obs{on,ms};
        decoder.decode(&obs,1);
        if(++pending_events>=6) commit();
    }
    void commit() {
        pending_events=0;
        std::string text=decoder.get_text();
        if(!text.empty()) out(text.c_str(),user);
    }
};
cw_beam *cw_beam_create(cw_output out,void *user) {
    return new(std::nothrow) cw_beam(out,user);
}
void cw_beam_event(cw_beam *b,int on,double ms,double dit,double gap1,double gap3) {
    if(!b || ms<=0) return;
    if(on) {
        b->feed(true,ms,dit,gap1,gap3);
        b->active=true; b->last_mark=true;
    } else if(b->active && b->last_mark) {
        b->feed(false,ms,dit,gap1,gap3);
        b->last_mark=false;
    }
}
void cw_beam_idle(cw_beam *b,double ms,double dit,double gap1,double gap3) {
    if(!b || !b->last_mark) return;
    if(ms>=std::max(600.,7.5*dit)) {
        b->feed(false,2*std::max(7*dit,2.1*gap3),dit,gap1,gap3);
        b->last_mark=false;
        b->commit();
    }
}
void cw_beam_finish(cw_beam *b,double dit,double gap1,double gap3) {
    if(!b || !b->active) return;
    // Force final buffered letter/word to commit, even if the PCM ends mid-gap.
    b->feed(false,3*std::max(7*dit,2.1*gap3),dit,gap1,gap3);
    b->commit();
    b->last_mark=false;
}
void cw_beam_reset(cw_beam *b) {
    if(b) {b->decoder=c_cw_decoder(0); b->active=false; b->last_mark=false; b->pending_events=0;}
}
void cw_beam_destroy(cw_beam *b) {delete b;}
