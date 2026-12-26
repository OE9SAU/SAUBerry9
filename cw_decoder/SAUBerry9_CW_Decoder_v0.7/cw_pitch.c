/*
 * SAUBerry9 CW Decoder v0.7 - OE9SAU
 * Wide-range CW tone acquisition using short windowed Goertzel spectra.
 * SPDX-License-Identifier: GPL-3.0-or-later
 */
#include "cw_pitch.h"
#include <math.h>
#include <stdlib.h>
#include <string.h>
#define PI 3.14159265358979323846
#define BIN0 320
#define STEP 10
#define BINS 67
#define BLOCK_MS 40
#define MAX_BUFFER_BLOCKS 24
#define MAX_WAIT_BLOCKS 9
#define GATE_BLOCKS 3
#define GATE_QUIET 20
#define SEARCH_LOW 525.0
#define SEARCH_HIGH 675.0
#define LOST_BLOCKS 45 /* 1.8 s: permits ordinary word gaps even at 8 WPM */

struct cw_pitch {
    cw_config cfg;
    cw_output out;
    void *user;
    cw_decoder *decoder;
    int automatic, focused, finished, received, emitted, trailing_space;
    unsigned quiet;
    unsigned decimation, spec_n;
    size_t block_n, used, pending_n;
    int16_t *block, *pending, *gate_pcm;
    size_t gate_count[GATE_BLOCKS];
    unsigned gate_evidence[GATE_BLOCKS], gate_used, gate_age;
    unsigned gate_prev[2];
    double *window, *coefficient;
    double candidate;
    unsigned votes, age, held;
    unsigned long decoded, unknown, glitches;
};

static void forward(const char *text, void *u) {
    cw_pitch *p=u;
    p->out(text,p->user);
    if (*text) {
        if(strcmp(text," ")) p->emitted=1;
        p->trailing_space=text[strlen(text)-1]==' ';
    }
}
static cw_decoder *new_decoder(cw_pitch *p, double pitch) {
    cw_config c=p->cfg;
    c.pitch_hz=pitch;
    if(p->focused) {c.auto_low=SEARCH_LOW; c.auto_high=SEARCH_HIGH;}
    return cw_create(&c, forward, p);
}
cw_pitch *cw_pitch_create(const cw_config *cfg,cw_output out,void *user) {
    if(!cfg || !out) return NULL;
    cw_pitch *p=calloc(1,sizeof(*p));
    if(!p) return NULL;
    p->cfg=*cfg; p->out=out; p->user=user;
    p->automatic=cfg->pitch_hz==0;
    p->focused=p->automatic && !cfg->wide_search;
    p->decoder=new_decoder(p,p->automatic?600:cfg->pitch_hz);
    if(!p->decoder) {free(p);return NULL;}
    if(!p->automatic) return p;
    /* Box averaging before the low-cost search; the actual decoder always
       receives the original unmodified PCM samples. */
    p->decimation=cfg->sample_rate/6000;
    if(!p->decimation) p->decimation=1;
    double rate=(double)cfg->sample_rate/p->decimation;
    p->spec_n=(unsigned)lround(rate*BLOCK_MS/1000.);
    p->block_n=(size_t)p->spec_n*p->decimation;
    p->block=calloc(p->block_n,sizeof(int16_t));
    p->pending=calloc(p->block_n*MAX_BUFFER_BLOCKS,sizeof(int16_t));
    p->gate_pcm=calloc(p->block_n*GATE_BLOCKS,sizeof(int16_t));
    p->gate_age=GATE_QUIET;
    p->window=calloc(p->spec_n,sizeof(double));
    p->coefficient=calloc(BINS,sizeof(double));
    if(!p->block || !p->pending || !p->gate_pcm || !p->window || !p->coefficient) {
        cw_pitch_destroy(p);return NULL;
    }
    for(unsigned i=0;i<p->spec_n;i++)
        p->window[i]=.5-.5*cos(2*PI*i/(p->spec_n-1));
    for(unsigned b=0;b<BINS;b++)
        p->coefficient[b]=2*cos(2*PI*(BIN0+STEP*b)/rate);
    return p;
}

static double spectrum(cw_pitch *p,const int16_t *pcm,size_t samples,double *old_power,double *best_power,unsigned *evidence) {
    /* At most 0.37 million Goertzel steps per second at 48 kHz. */
    double x[512], e[BINS];
    double energy=0.;
    *evidence=0;
    if(p->spec_n>sizeof(x)/sizeof(x[0])) return 0.;
    for(unsigned j=0;j<p->spec_n;j++) {
        double sum=0.;
        for(unsigned k=0;k<p->decimation;k++) {
            size_t pos=(size_t)j*p->decimation+k;
            if(pos<samples) sum+=pcm[pos]/32768.;
        }
        x[j]=sum/p->decimation*p->window[j];
        energy+=x[j]*x[j];
    }
    if(energy<1e-10) return 0.;
    for(unsigned b=0;b<BINS;b++) {
        double a=0., z=0., c=p->coefficient[b];
        for(unsigned j=0;j<p->spec_n;j++) {
            double q=x[j]+c*a-z;
            z=a;a=q;
        }
        e[b]=fmax(0.,a*a+z*z-c*a*z);
    }
    unsigned best=0, near=0;
    double current=cw_get_stats(p->decoder).tone_hz;
    *old_power=0.;
    for(unsigned b=1;b+1<BINS;b++) {
        double hz=BIN0+STEP*b;
        double near_width=p->focused?30.:45.;
        if(p->focused && (hz<SEARCH_LOW-5 || hz>SEARCH_HIGH+5)) continue;
        if(fabs(hz-current)<=near_width) *old_power=fmax(*old_power,e[b]);
        if(fabs(hz-current)<=near_width && e[b]>=e[b-1] && e[b]>=e[b+1]
           && (!near || e[b]>e[near])) near=b;
        if(hz<400 || hz>900 || e[b]<e[b-1] || e[b]<e[b+1]) continue;
        if(!best || e[b]>e[best]) best=b;
    }
    if(!best) return 0.;
    *best_power=e[best];
    double bg[BINS];unsigned n=0;
    for(unsigned b=0;b<BINS;b++) {
        if(abs((int)b-(int)best)<7) continue;
        unsigned j=n++;
        while(j && bg[j-1]>e[b]) {bg[j]=bg[j-1];j--;}
        bg[j]=e[b];
    }
    /* Median noise estimate avoids strong narrow adjacent interferers. */
    double background=bg[n/2];
    if(near && p->focused) {
        double l=log(fmax(e[near-1],1e-20)), m=log(fmax(e[near],1e-20)),
               r=log(fmax(e[near+1],1e-20));
        double den=l-2*m+r;
        double frac=den<0?fmax(-.5,fmin(.5,0.5*(l-r)/den)):0.;
        double hz=BIN0+STEP*(near+frac);
        if(hz<SEARCH_LOW || hz>SEARCH_HIGH) near=0;
    }
    if(near && e[near]>=15.*background && e[near]>=0.055*energy*p->spec_n) {
        *evidence=1;
        if(e[near]>=30.*background && e[near]>=0.10*energy*p->spec_n)
            *evidence=2;
    }
    /* A real narrow line must stand clearly above the rest of the search
       band, and contain a useful part of the windowed signal energy.
       The latter avoids locking to a random bin in broadband noise. */
    if(e[best]<15.0*background || e[best]<0.055*energy*p->spec_n) return 0.;
    double l=log(fmax(e[best-1],1e-20)), m=log(fmax(e[best],1e-20)),
           r=log(fmax(e[best+1],1e-20));
    double den=l-2*m+r;
    double frac=den<0?0.5*(l-r)/den:0.;
    frac=fmax(-.5,fmin(.5,frac));
    double hz=BIN0+STEP*(best+frac);
    if(p->focused && (hz<SEARCH_LOW || hz>SEARCH_HIGH)) return 0.;
    return hz;
}
/* Allow a mark onset only when the target tone is supported in the
   neighbourhood of the block. The 80-ms look-ahead avoids clipping a dit
   crossing a spectral window. The unmodified PCM still updates the noise
   estimate, and a pending mark/space retains its actual timing. */
static void gate_pop(cw_pitch *p) {
    if(!p->gate_used) return;
    unsigned matches=0,strong=0;
    for(unsigned j=0;j<2;j++) {
        matches+=p->gate_prev[j]>0;
        strong+=p->gate_prev[j]>1;
    }
    for(unsigned j=0;j<p->gate_used;j++) {
        matches+=p->gate_evidence[j]>0;
        strong+=p->gate_evidence[j]>1;
    }
    int qualified=matches && (matches>=2 || strong || p->gate_age<GATE_QUIET);
    // A single, isolated spectral spike must not open the focused decoder.
    // Neighbouring evidence still covers a short dit crossing a window.
    if(p->focused && !p->gate_evidence[0] &&
       !(matches>=2 && (p->gate_prev[0] || (p->gate_used>1 && p->gate_evidence[1]))))
        qualified=0;
    cw_feed_qualified(p->decoder,p->gate_pcm,p->gate_count[0],qualified);
    if(qualified && p->gate_evidence[0]) p->gate_age=0;
    else if(p->gate_age<GATE_QUIET) p->gate_age++;
    p->gate_prev[1]=p->gate_prev[0];
    p->gate_prev[0]=qualified?p->gate_evidence[0]:0;
    p->gate_used--;
    if(p->gate_used) {
        memmove(p->gate_pcm,p->gate_pcm+p->block_n,p->gate_used*p->block_n*sizeof(int16_t));
        memmove(p->gate_count,p->gate_count+1,p->gate_used*sizeof(size_t));
        memmove(p->gate_evidence,p->gate_evidence+1,p->gate_used*sizeof(unsigned));
    }
}
static void gate_feed(cw_pitch *p,const int16_t *pcm,size_t n) {
    while(n) {
        size_t k=n<p->block_n?n:p->block_n;
        double old=0.,peak=0.;unsigned e=0;
        spectrum(p,pcm,k,&old,&peak,&e);
        unsigned i=p->gate_used++;
        memcpy(p->gate_pcm+i*p->block_n,pcm,k*sizeof(int16_t));
        p->gate_count[i]=k;p->gate_evidence[i]=e;
        if(p->gate_used==GATE_BLOCKS) gate_pop(p);
        pcm+=k;n-=k;
    }
}
static void gate_flush(cw_pitch *p) {
    while(p->gate_used) gate_pop(p);
    p->gate_prev[0]=p->gate_prev[1]=0;
    p->gate_age=GATE_QUIET;
}
static void remember(cw_pitch *p) {
    size_t max=p->block_n*MAX_BUFFER_BLOCKS;
    if(p->pending_n+p->block_n>max) {
        memmove(p->pending,p->pending+p->block_n,(max-p->block_n)*sizeof(int16_t));
        p->pending_n=max-p->block_n;
    }
    memcpy(p->pending+p->pending_n,p->block,p->block_n*sizeof(int16_t));
    p->pending_n+=p->block_n;
}
static void clear_candidate(cw_pitch *p) {
    p->votes=p->age=p->held=0;p->candidate=0.;
}
static int vote(cw_pitch *p, double hz) {
    if(p->votes) p->age++;
    if(hz>0.) {
        if(!p->votes || fabs(hz-p->candidate)>(p->focused?15.:20.)) {
            p->votes=1;p->age=0;p->candidate=hz;
        } else {
            p->candidate=(p->candidate*p->votes+hz)/(p->votes+1.);
            p->votes++;
        }
    }
    return p->votes>=4;
}
static int tune(cw_pitch *p) {
    cw_decoder *d=new_decoder(p,p->candidate);
    if(!d) return 0;
    if(p->received) {
        if(p->focused) {
            // Do not turn a swept or interrupted final fragment into a word.
            p->gate_used=0; p->gate_prev[0]=p->gate_prev[1]=0;
            p->gate_age=GATE_QUIET;
        } else {
            gate_flush(p);
            cw_finish(p->decoder);
        }
        cw_stats s=cw_get_stats(p->decoder);
        p->decoded+=s.decoded;p->unknown+=s.unknown;p->glitches+=s.glitches;
        if(p->emitted && !p->trailing_space) p->out(" ",p->user);
    }
    cw_destroy(p->decoder);
    p->decoder=d;
    p->received=1; p->quiet=0;
    gate_feed(p,p->pending,p->pending_n);
    p->pending_n=0;
    clear_candidate(p);
    return 1;
}
static void focused_block(cw_pitch *p,double hz,double old,double peak,unsigned evidence) {
    if(!p->received) {
        if(hz>0 && p->votes && fabs(hz-p->candidate)>15.) {
            // The VFO is moving: discard the preceding off-frequency audio.
            p->pending_n=0;
        }
        remember(p);
        if(vote(p,hz)) tune(p);
        else if(p->age>=MAX_WAIT_BLOCKS) {clear_candidate(p);p->pending_n=0;}
        return;
    }
    double current=cw_get_stats(p->decoder).tone_hz;
    if(evidence) p->quiet=0;
    else if(p->quiet<LOST_BLOCKS) p->quiet++;
    // A new nearby tone is considered only when the old signal is weak or
    // absent. A stronger competing tone must not steal an active target.
    int distant=hz>0 && fabs(hz-current)>(p->quiet>=LOST_BLOCKS?20.:35.) &&
                (!evidence || peak>10.*old);
    if(distant || p->votes) {
        if(distant && p->votes && fabs(hz-p->candidate)>15.) {
            p->pending_n=0; clear_candidate(p);
        }
        p->held++;
        remember(p);
        if(hz>0 && !distant && evidence) {
            gate_feed(p,p->pending,p->pending_n);
            p->pending_n=0;clear_candidate(p);
        } else if(vote(p,distant?hz:0.) && tune(p)) {
            return;
        } else if(p->held>=MAX_WAIT_BLOCKS) {
            // Failed acquisition after a sweep. Do not replay the sweep as Morse.
            p->pending_n=0;clear_candidate(p);
        }
    } else {
        gate_feed(p,p->block,p->block_n);
    }
    // Keep the last centre frequency through silence. The DSP resets its
    // speed/beam state after a long gap; retaining the spectral channel
    // avoids throwing away an isolated initial E or T on the next call.

}
static void block(cw_pitch *p) {
    double old=0.,peak=0.;
    unsigned evidence=0;
    double hz=spectrum(p,p->block,p->block_n,&old,&peak,&evidence);
    if(p->focused) {focused_block(p,hz,old,peak,evidence);return;}
    if(!p->received) {
        remember(p);
        if(vote(p,hz)) tune(p);
        else if(p->age>=MAX_WAIT_BLOCKS) clear_candidate(p);
        return;
    }
    double current=cw_get_stats(p->decoder).tone_hz;
    /* Ordinary drift is handled by the existing narrow-band AFC. Only a
       separate, much stronger line outside that range triggers retuning.
       Buffer the possible new station until the decision is made. */
    int distant=hz>0. && fabs(hz-current)>75. && peak>8.*old;
    if(distant || p->votes) {
        p->held++;
        remember(p);
        if(hz>0. && !distant) {
            gate_feed(p,p->pending,p->pending_n);
            p->pending_n=0;clear_candidate(p);
        } else if(vote(p,distant?hz:0.) && tune(p)) {
            return;
        } else if(p->held>=MAX_WAIT_BLOCKS) {
            gate_feed(p,p->pending,p->pending_n);
            p->pending_n=0;clear_candidate(p);
        }
    } else gate_feed(p,p->block,p->block_n);
}
void cw_pitch_feed(cw_pitch *p,const int16_t *pcm,size_t n) {
    if(!p || p->finished || !pcm) return;
    if(!p->automatic) {cw_feed(p->decoder,pcm,n);return;}
    while(n) {
        size_t k=p->block_n-p->used;if(k>n)k=n;
        memcpy(p->block+p->used,pcm,k*sizeof(int16_t));
        p->used+=k;pcm+=k;n-=k;
        if(p->used==p->block_n) {block(p);p->used=0;}
    }
}
void cw_pitch_finish(cw_pitch *p) {
    if(!p || p->finished)return;
    if(p->automatic) {
        if(!p->received && p->votes>=4) tune(p);
        if(p->received) {
            if(!p->focused || !p->votes) gate_feed(p,p->pending,p->pending_n);
            gate_feed(p,p->block,p->used);
            gate_flush(p);
        }
    }
    cw_finish(p->decoder);
    p->finished=1;
}
cw_stats cw_pitch_stats(const cw_pitch *p) {
    cw_stats s={0};
    if(!p) return s;
    s=cw_get_stats(p->decoder);
    s.decoded+=p->decoded;s.unknown+=p->unknown;s.glitches+=p->glitches;
    return s;
}
void cw_pitch_destroy(cw_pitch *p) {
    if(!p)return;
    cw_destroy(p->decoder);
    free(p->block);free(p->pending);free(p->gate_pcm);free(p->window);free(p->coefficient);free(p);
}
