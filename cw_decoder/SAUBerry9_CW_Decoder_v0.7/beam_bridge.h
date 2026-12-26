#ifndef SAUBERRY9_BEAM_BRIDGE_H
#define SAUBERRY9_BEAM_BRIDGE_H
#include "cw_decoder.h"
#ifdef __cplusplus
extern "C" {
#endif
typedef struct cw_beam cw_beam;
cw_beam *cw_beam_create(cw_output output,void *user);
void cw_beam_event(cw_beam *,int on,double ms,double dit,double gap1,double gap3);
void cw_beam_idle(cw_beam *,double ms,double dit,double gap1,double gap3);
void cw_beam_finish(cw_beam *,double dit,double gap1,double gap3);
void cw_beam_reset(cw_beam *);
void cw_beam_destroy(cw_beam *);
#ifdef __cplusplus
}
#endif
#endif
