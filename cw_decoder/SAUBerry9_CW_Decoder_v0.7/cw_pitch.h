#ifndef SAUBERRY9_CW_PITCH_H
#define SAUBERRY9_CW_PITCH_H
#include "cw_decoder.h"

/* A streaming pitch acquisition front end. pitch_hz==0 selects automatic
 * acquisition from 525..675 Hz (wide_search: 400..900 Hz); nonzero uses the decoder's existing AFC.
 * Independent of audio/GUI/network. */
typedef struct cw_pitch cw_pitch;
cw_pitch *cw_pitch_create(const cw_config *, cw_output, void *);
void cw_pitch_feed(cw_pitch *, const int16_t *, size_t);
void cw_pitch_finish(cw_pitch *);
cw_stats cw_pitch_stats(const cw_pitch *);
void cw_pitch_destroy(cw_pitch *);
#endif
