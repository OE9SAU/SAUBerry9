#ifndef SAUBERRY9_CW_DECODER_H
#define SAUBERRY9_CW_DECODER_H

#include <stddef.h>
#include <stdint.h>

typedef struct cw_decoder cw_decoder;
typedef void (*cw_output)(const char *text, void *user);

typedef struct {
    unsigned sample_rate;
    double pitch_hz;
    double bandwidth_hz;  /* full width of the complex low-pass, approximately */
    double min_snr_db;    /* detector margin above estimated envelope noise */
    double wpm;           /* 0 = automatic, otherwise fixed */
    double afc_range_hz;  /* 0 = disabled; max tuning offset around nominal pitch */
    int beam_mode;       /* use HamFist beam search for text output */
    int adaptive_gate;    /* reduce nominal margin on moderate contrast */
    int wide_search;     /* keep experimental v0.6 search range */
    double auto_low, auto_high; /* absolute AFC clamp, 0=disabled */
} cw_config;

typedef struct {
    double wpm;
    double level_dbfs;
    double floor_dbfs;
    double threshold_dbfs;
    double tone_hz, intra_gap_ms, letter_gap_ms, letter_cut_ms, word_cut_ms;
    unsigned long decoded, unknown, glitches;
    int keyed, speed_locked;
} cw_stats;

cw_decoder *cw_create(const cw_config *cfg, cw_output output, void *user);
void cw_feed(cw_decoder *d, const int16_t *samples, size_t count);
/* Feed original audio and advance time/noise estimation normally, but
   disallow starting new marks unless the independent tone detector agrees. */
void cw_feed_qualified(cw_decoder *d, const int16_t *samples, size_t count, int qualified);
void cw_finish(cw_decoder *d);
cw_stats cw_get_stats(const cw_decoder *d);
void cw_destroy(cw_decoder *d);

#endif
