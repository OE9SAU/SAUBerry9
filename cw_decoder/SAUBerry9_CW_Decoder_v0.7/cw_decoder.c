/*
 * SAUBerry9 CW Decoder v0.7 - OE9SAU
 * Standalone streaming CW reception. No audio device or TX control.
 * Original implementation; SPDX-License-Identifier: GPL-3.0-or-later
 */
#include "cw_decoder.h"
#include "beam_bridge.h"
#include <math.h>
#include <stdlib.h>
#include <string.h>

#define PI 3.14159265358979323846
#define TICK_MS 5
#define HISTORY 600
#define BOOT 60
#define DB_BINS 121
#define MAX_EVENTS 48
#define MAX_GROUP 48

typedef struct { double z1, z2; } filter_state;
typedef struct { int on; double ms; } event;
typedef struct { const char *code, *text; } morse;
static const morse alphabet[] = {
    {".-", "A"}, {"-...", "B"}, {"-.-.", "C"}, {"-..", "D"},
    {".", "E"}, {"..-.", "F"}, {"--.", "G"}, {"....", "H"},
    {"..", "I"}, {".---", "J"}, {"-.-", "K"}, {".-..", "L"},
    {"--", "M"}, {"-.", "N"}, {"---", "O"}, {".--.", "P"},
    {"--.-", "Q"}, {".-.", "R"}, {"...", "S"}, {"-", "T"},
    {"..-", "U"}, {"...-", "V"}, {".--", "W"}, {"-..-", "X"},
    {"-.--", "Y"}, {"--..", "Z"},
    {"-----", "0"}, {".----", "1"}, {"..---", "2"}, {"...--", "3"},
    {"....-", "4"}, {".....", "5"}, {"-....", "6"}, {"--...", "7"},
    {"---..", "8"}, {"----.", "9"},
    {".-.-.-", "."}, {"--..--", ","}, {"..--..", "?"},
    {"-..-.", "/"}, {"-...-", "="}, {".-.-.", "+"},
    {"-....-", "-"}, {".--.-.", "@"}, {"-.--.", "("},
    {"-.--.-", ")"}, {"...-.-", "<SK>"}, {"-.-.-", "<KA>"},
    {".-...", "<AS>"}, {"........", "<HH>"}
};

struct cw_decoder {
    cw_config cfg;
    cw_output out;
    void *user;
    cw_beam *beam; 

    /* complex heterodyne and identical I/Q Butterworth low-pass filters */
    double osc_i, osc_q, step_i, step_q;
    double tone_hz, previous_i, previous_q;
    int previous_phase_valid, afc_frames;
    double b0, b1, b2, a1, a2;
    filter_state fi, fq;
    unsigned frame_samples, frame_pos;
    double frame_power;
    int frame_qualified;
    unsigned long ticks;

    /* noise envelope histogram: rolling three seconds */
    int hist[DB_BINS], ring[HISTORY];
    unsigned hist_pos, hist_n;
    double boot[BOOT];
    int boot_qualified[BOOT];
    unsigned boot_n;
    double level, floor, peak, threshold;
    int signal, candidate, candidate_count;
    unsigned long state_since, candidate_since;
    int seen_mark, idle_reset;

    /* timing recovery, and buffered first characters while acquiring speed */
    int locked;
    double dit, short_gap, letter_gap;
    event events[MAX_EVENTS];
    unsigned nevents, nmarks;
    char code[MAX_GROUP+1];
    double gaps[MAX_GROUP], next_gap;
    unsigned code_n;
    int pending_space, emitted;
    unsigned long decoded, unknown, glitches;
    int finished;
};

static double limit(double x, double lo, double hi) {
    return x < lo ? lo : x > hi ? hi : x;
}

static double filter(cw_decoder *d, filter_state *s, double x) {
    double y = d->b0*x + s->z1;
    s->z1 = d->b1*x - d->a1*y + s->z2;
    s->z2 = d->b2*x - d->a2*y;
    return y;
}

static void histogram_add(cw_decoder *d, double db) {
    int b = (int)lround(limit(db, -120, 0)) + 120;
    if (d->hist_n == HISTORY) {
        d->hist[d->ring[d->hist_pos]]--;
    } else {
        d->hist_n++;
    }
    d->ring[d->hist_pos] = b;
    d->hist_pos = (d->hist_pos + 1) % HISTORY;
    d->hist[b]++;
}

static double quantile(cw_decoder *d, double q) {
    unsigned target = (unsigned)(q * (d->hist_n ? d->hist_n - 1 : 0));
    unsigned acc = 0;
    for (int i=0; i<DB_BINS; i++) {
        acc += (unsigned)d->hist[i];
        if (acc > target) return i - 120;
    }
    return -120.;
}

/* No dictionary guesses: only actual received dots/dashes are used. */
static const char *lookup_code(const char *code, unsigned n) {
    for (size_t i=0; i<sizeof(alphabet)/sizeof(alphabet[0]); i++) {
        if (strlen(alphabet[i].code)==n && !memcmp(code,alphabet[i].code,n))
            return alphabet[i].text;
    }
    return NULL;
}
static void emit_symbol(cw_decoder *d, const char *s) {
    if (!s) { s="?"; d->unknown++; }
    else d->decoded++;
    if (!d->beam && d->pending_space && d->emitted) d->out(" ",d->user);
    d->pending_space=0;
    if (!d->beam) d->out(s,d->user);
    d->emitted=1;
}
static double letter_cut(const cw_decoder *d) {
    return limit(1.42*d->short_gap,1.28*d->dit,2.30*d->dit);
}
static double hard_letter_cut(const cw_decoder *d) {
    return fmax(1.95*d->dit,1.20*letter_cut(d));
}
static double word_cut(const cw_decoder *d) {
    return limit(1.42*d->letter_gap,3.75*d->dit,4.65*d->dit);
}
/* Resolve only ambiguous pauses. Never replace, insert or delete a mark.
 * Dynamic programming examines legal Morse tokens. A clear intra-element
 * pause cannot be promoted into a character boundary. A large pause is
 * already flushed before reaching this function. At unclear pauses we
 * prefer the timing-supported cut; legal tokens may resolve ambiguity.
 * If no legal alignment exists, fall back to timing and report ?.
 */
static void flush_character(cw_decoder *d) {
    unsigned n=d->code_n;
    if (!n) return;
    double best[MAX_GROUP+1];
    unsigned take[MAX_GROUP+1];
    const double cut=letter_cut(d);
    const double min_split=fmax(1.24*d->dit,1.18*d->short_gap);
    best[n]=0.;
    take[n]=0;
    for (unsigned i=n;i-- > 0;) {
        best[i]=1e30;
        take[i]=0;
        double inside=0.;
        for (unsigned j=i+1;j<=n && j<=i+8;j++) {
            if (j>i+1) {
                double gap=d->gaps[j-2];
                inside+=5.*fmax(0.,log(fmax(gap,1.)/cut));
            }
            if (j<n && d->gaps[j-1]<min_split) continue;
            if (!lookup_code(d->code+i,j-i) || best[j]>=1e29) continue;
            double split=(j<n ? 5.*fmax(0.,log(cut/fmax(d->gaps[j-1],1.))) : 0.);
            /* Slight preference for the measured pause, even at a tie. */
            double score=inside+split+best[j]+0.0001;
            if (score<best[i]) { best[i]=score; take[i]=j-i; }
        }
    }
    if (take[0]) {
        for (unsigned i=0;i<n;) {
            unsigned k=take[i];
            if (!k || i+k>n) { emit_symbol(d,NULL); break; }
            emit_symbol(d,lookup_code(d->code+i,k));
            i+=k;
        }
    } else {
        unsigned start=0;
        for (unsigned i=1;i<=n;i++) {
            if (i==n || d->gaps[i-1]>=cut) {
                emit_symbol(d,lookup_code(d->code+start,i-start));
                start=i;
            }
        }
    }
    d->code_n=0;
    d->next_gap=0.;
}
static void gap_progress(cw_decoder *d, double ms) {
    if (d->beam) cw_beam_idle(d->beam,ms,d->dit,d->short_gap,d->letter_gap);
    if (ms >= hard_letter_cut(d)) flush_character(d);
    if (ms >= word_cut(d) && d->emitted) d->pending_space = 1;
}
static void reset_spacing(cw_decoder *d) {
    d->short_gap=0.90*d->dit;
    d->letter_gap=2.70*d->dit;
}

static void track(cw_decoder *d, double v, double alpha) {
    if (d->cfg.wpm != 0) return;
    double ratio = v / d->dit;
    if (ratio > 0.70 && ratio < 1.35)
        d->dit = limit((1-alpha)*d->dit + alpha*v, 24.,150.);
}

static void decode_event(cw_decoder *d, event e) {
    if (e.on) {
        if (e.ms < fmax(12, 0.40*d->dit)) { d->glitches++; return; }
        /* An unmodulated carrier longer than a Morse dash is not a character. */
        if (e.ms > 7.*d->dit && d->beam) {cw_beam_reset(d->beam);}
        if (d->beam && e.ms <= 7.*d->dit) cw_beam_event(d->beam,1,e.ms,d->dit,d->short_gap,d->letter_gap);
        if (e.ms > 5.5*d->dit) { d->code_n=0; d->glitches++; return; }
        int dash = e.ms >= 1.95*d->dit;
        if (d->code_n>=MAX_GROUP) flush_character(d);
        if (d->code_n) d->gaps[d->code_n-1]=d->next_gap;
        d->code[d->code_n++] = dash ? '-' : '.';
        d->next_gap=0.;
        track(d, e.ms/(dash?3.:1.), 0.09);
    } else {
        /* Classify before learning so an observation cannot move its own boundary. */
        const double lc=letter_cut(d), wc=word_cut(d);
        if (d->beam) cw_beam_event(d->beam,0,e.ms,d->dit,d->short_gap,d->letter_gap);
        gap_progress(d, e.ms);
        if (d->code_n) d->next_gap=e.ms;
        if (e.ms < lc && e.ms > 0.48*d->dit) {
            d->short_gap=limit(0.86*d->short_gap+0.14*e.ms,0.65*d->dit,1.70*d->dit);
            track(d, e.ms, 0.065);
        } else if (e.ms >= lc && e.ms < wc) {
            d->letter_gap=limit(0.84*d->letter_gap+0.16*e.ms,1.50*d->dit,3.80*d->dit);
        }
    }
}

static double square(double x) { return x*x; }
static double timing_cost(double ms, double unit, int on) {
    double r = ms/unit;
    double c = fmin(square(log(r)), square(log(r/3.)));
    if (!on) c = fmin(c, square(log(r/7.)));
    return fmin(c,0.65);
}

static void acquire(cw_decoder *d) {
    if (d->locked || !d->nmarks) return;
    double best=1e99, unit=1200./22;
    /* Evaluate plausible dit lengths jointly on marks AND gaps.
       The weak speed prior only resolves otherwise ambiguous input. */
    for (int u=24; u<=150; u++) {
        double cost = 0.025*square(log(u/(1200./22)));
        for (unsigned j=0; j<d->nevents; j++) {
            event e=d->events[j];
            if (e.ms < 15 || (!e.on && e.ms>1000)) continue;
            cost += (e.on ? 1.0 : 0.65)*timing_cost(e.ms,u,e.on);
        }
        if(cost<best) { best=cost; unit=u; }
    }
    d->dit=unit;
    reset_spacing(d);
    /* A hand key can have longer intra-element gaps than its dit marks.
       Seed gap timing from the lower quartile of the acquired pauses,
       rather than forcing those gaps to the dit duration. */
    double pauses[MAX_EVENTS];
    unsigned np=0;
    for (unsigned j=0;j<d->nevents;j++) {
        event e=d->events[j];
        if (!e.on && e.ms>=0.45*d->dit && e.ms<=2.20*d->dit) {
            unsigned k=np++;
            while (k && pauses[k-1]>e.ms) {pauses[k]=pauses[k-1];k--;}
            pauses[k]=e.ms;
        }
    }
    if (np>=3)
        d->short_gap=limit(pauses[(np-1)/4],0.65*d->dit,1.70*d->dit);
    d->locked=1;
    for(unsigned j=0; j<d->nevents; j++) decode_event(d,d->events[j]);
    d->nevents=d->nmarks=0;
}

static void segment(cw_decoder *d,int on,double ms) {
    if (ms <= 0.) return;
    event e = {on,ms};
    if (d->locked) { decode_event(d,e); return; }
    if (!on && !d->nmarks) return;
    if (d->nevents>=MAX_EVENTS) {
        acquire(d);
        if(d->locked) decode_event(d,e);
        return;
    }
    d->events[d->nevents++]=e;
    if (on) d->nmarks++;
    if (d->nmarks>=7) acquire(d);
}

/* Process one envelope sample, with a two-level hysteretic gate.
   The edge qualification time follows the recovered dit duration. */
static void detect(cw_decoder *d,double db,int qualified) {
    unsigned long t = d->ticks++;
    d->level=db;
    d->floor=quantile(d,0.28);
    /* A peak follower with a limited memory so that fades can recover. */
    d->peak=fmax(db,d->peak-0.18);
    double contrast=quantile(d,0.88)-d->floor;
    double margin=d->cfg.min_snr_db;
    /* Only reduce the requested margin when a two-level keyed envelope is
       plausible. Strong noise alone must not open the gate indefinitely. */
    if (d->cfg.adaptive_gate && contrast>=10. && contrast<24.)
        margin=fmin(margin,fmax(6.5,0.45*contrast));
    double on=fmax(d->floor + margin, d->peak-12.);
    double off=fmax(d->floor + margin - 3.5, d->peak-16.);
    /* Absolute lower limit prevents the silent stream decoding numerical residue. */
    on=fmax(on,-82.);
    off=fmax(off,-86.);
    d->threshold=d->signal ? off : on;
    int next=db>=d->threshold && (qualified || d->signal);
    if(next != d->signal) {
        if (d->candidate_count==0 || d->candidate!=next) {
            d->candidate=next;
            d->candidate_count=1;
            d->candidate_since=t;
        } else d->candidate_count++;
        int confirm=3;
        if(d->locked) confirm=(int)limit(ceil((next?0.46:0.35)*d->dit/TICK_MS),3.,12.);
        if(d->candidate_count>=confirm) {
            unsigned long edge=d->candidate_since;
            if(d->seen_mark)
                segment(d,d->signal,(edge-d->state_since)*TICK_MS);
            if(next) {
                d->seen_mark=1;
                d->idle_reset=0;
            }
            d->state_since=edge;
            d->signal=next;
            d->candidate_count=0;
        }
    } else d->candidate_count=0;

    if(!d->signal && d->seen_mark && d->candidate_count==0) {
        double gap=(t-d->state_since)*TICK_MS;
        /* Sparse, short calls still flush if the signal disappears. */
        if(!d->locked && d->nmarks && gap>=1200.) acquire(d);
        if(d->locked) gap_progress(d,gap);
        if(d->cfg.wpm==0 && d->locked && gap>=3000. && !d->idle_reset) {
            d->locked=0;
            d->nevents=d->nmarks=0;
            d->idle_reset=1;
            if(d->beam) cw_beam_reset(d->beam);
        }
    }
}

static void envelope(cw_decoder *d,double db,int qualified) {
    histogram_add(d,db);
    if(d->boot_n<BOOT) {
        d->boot_qualified[d->boot_n]=qualified;
        d->boot[d->boot_n++]=db;
        if(d->boot_n==BOOT) {
            for(unsigned j=0;j<BOOT;j++) detect(d,d->boot[j],d->boot_qualified[j]);
        }
    } else detect(d,db,qualified);
}

cw_decoder *cw_create(const cw_config *cfg,cw_output output,void *user) {
    if(!cfg || !output || cfg->sample_rate<8000 || cfg->sample_rate>192000
       || !isfinite(cfg->pitch_hz) || cfg->pitch_hz<200 || cfg->pitch_hz>2000
       || !isfinite(cfg->bandwidth_hz) || cfg->bandwidth_hz<60 || cfg->bandwidth_hz>500
       || !isfinite(cfg->min_snr_db) || cfg->min_snr_db<5 || cfg->min_snr_db>35
       || !isfinite(cfg->wpm) || (cfg->wpm!=0 && (cfg->wpm<8 || cfg->wpm>50))
       || !isfinite(cfg->afc_range_hz) || cfg->afc_range_hz<0 || cfg->afc_range_hz>80)
        return NULL;
    cw_decoder *d=calloc(1,sizeof(*d));
    if(!d) return NULL;
    d->cfg=*cfg;
    d->out=output;
    d->user=user;
    if(cfg->beam_mode) {
        d->beam=cw_beam_create(output,user);
        if(!d->beam) {free(d);return NULL;}
    }
    d->osc_i=1.;
    d->tone_hz=cfg->pitch_hz;
    double phase=2*PI*d->tone_hz/cfg->sample_rate;
    d->step_i=cos(phase); d->step_q=sin(phase);
    double w=2*PI*(cfg->bandwidth_hz/2.)/cfg->sample_rate;
    double c=cos(w),alpha=sin(w)/sqrt(2.);
    d->b0=(1-c)/(2*(1+alpha));
    d->b1=(1-c)/(1+alpha); d->b2=d->b0;
    d->a1=-2*c/(1+alpha); d->a2=(1-alpha)/(1+alpha);
    d->frame_samples=(unsigned)lround(cfg->sample_rate*TICK_MS/1000.);
    d->floor=d->peak=d->level=-120.;
    d->threshold=-82.;
    d->dit=1200./(cfg->wpm?cfg->wpm:22.);
    d->locked=cfg->wpm!=0;
    reset_spacing(d);
    return d;
}

/* For s*cos(LO), s*sin(LO) the baseband phase rotates at LO - RF.
 * Phase increments are unambiguous over ±100 Hz with 5-ms frames.
 * Slow, bounded adjustment on strong keyed portions only. */
static void update_afc(cw_decoder *d,double i,double q,double db) {
    if (d->cfg.afc_range_hz==0.) return;
    if (d->signal && d->candidate_count==0 && db>d->floor+d->cfg.min_snr_db+1.5
        && db>d->peak-6.0 && hypot(i,q)>0.00005) {
        d->afc_frames++;
        if (d->previous_phase_valid && d->afc_frames>=3) {
            double ph=atan2(q*d->previous_i-i*d->previous_q,
                            i*d->previous_i+q*d->previous_q);
            double off=-ph*d->cfg.sample_rate/(2*PI*d->frame_samples);
            if (fabs(off)<85.) {
                double next=limit(d->tone_hz+limit(0.10*off,-3.,3.),
                                  d->cfg.pitch_hz-d->cfg.afc_range_hz,
                                  d->cfg.pitch_hz+d->cfg.afc_range_hz);
                if(d->cfg.auto_low>0) next=limit(next,d->cfg.auto_low,d->cfg.auto_high);
                d->tone_hz=next;
                double phase=2*PI*d->tone_hz/d->cfg.sample_rate;
                d->step_i=cos(phase); d->step_q=sin(phase);
            }
        }
        d->previous_i=i; d->previous_q=q;
        d->previous_phase_valid=1;
    } else {
        d->previous_phase_valid=0;
        d->afc_frames=0;
    }
}

void cw_feed_qualified(cw_decoder *d,const int16_t *samples,size_t count,int qualified) {
    if(!d || d->finished || !samples) return;
    for(size_t j=0;j<count;j++) {
        double s=samples[j]/32768.;
        double i=filter(d,&d->fi,s*d->osc_i);
        double q=filter(d,&d->fq,s*d->osc_q);
        double oi=d->osc_i;
        d->osc_i=oi*d->step_i-d->osc_q*d->step_q;
        d->osc_q=oi*d->step_q+d->osc_q*d->step_i;
        d->frame_power+=4*(i*i+q*q);
        d->frame_qualified|=qualified!=0;
        if(++d->frame_pos==d->frame_samples) {
            double db=10*log10(fmax(d->frame_power/d->frame_samples,1e-12));
            /* Re-normalize oscillator at frame boundaries. */
            double norm=1./hypot(d->osc_i,d->osc_q);
            d->osc_i*=norm; d->osc_q*=norm;
            d->frame_pos=0; d->frame_power=0;
            envelope(d,db,d->frame_qualified);
            d->frame_qualified=0;
            update_afc(d,i,q,db);
        }
    }
}

void cw_feed(cw_decoder *d,const int16_t *samples,size_t count) {
    cw_feed_qualified(d,samples,count,1);
}

void cw_finish(cw_decoder *d) {
    if(!d || d->finished) return;
    if(d->boot_n<BOOT) {
        for(unsigned j=0;j<d->boot_n;j++) detect(d,d->boot[j],d->boot_qualified[j]);
    }
    if(d->signal && d->seen_mark)
        segment(d,1,(d->ticks-d->state_since)*TICK_MS);
    if(!d->locked) acquire(d);
    flush_character(d);
    if(d->beam) cw_beam_finish(d->beam,d->dit,d->short_gap,d->letter_gap);
    d->finished=1;
}

cw_stats cw_get_stats(const cw_decoder *d) {
    cw_stats s={0};
    if(!d) return s;
    s.wpm=1200./d->dit;
    s.level_dbfs=d->level; s.floor_dbfs=d->floor; s.threshold_dbfs=d->threshold;
    s.decoded=d->decoded; s.unknown=d->unknown; s.glitches=d->glitches;
    s.keyed=d->signal; s.speed_locked=d->locked;
    s.tone_hz=d->tone_hz; s.intra_gap_ms=d->short_gap; s.letter_gap_ms=d->letter_gap;
    s.letter_cut_ms=letter_cut(d); s.word_cut_ms=word_cut(d);
    return s;
}
void cw_destroy(cw_decoder *d) { if(d) cw_beam_destroy(d->beam); free(d); }
