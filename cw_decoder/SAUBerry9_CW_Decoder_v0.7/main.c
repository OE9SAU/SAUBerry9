/* SAUBerry9 CW Decoder v0.7 - raw signed 16-bit mono little-endian stdin */
#include "cw_pitch.h"
#include "cw_words.h"
#include <errno.h>
#include <signal.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>

static volatile sig_atomic_t stopped=0;
static void stop(int unused) { (void)unused; stopped=1; }
typedef struct {
    int enabled, passthrough;
    size_t used;
    char token[256];
} text_output;

static void output_flush(text_output *o) {
    if(o->used) {
        char formatted[512];
        o->token[o->used]=0;
        if(cw_words_format(o->token,formatted,sizeof(formatted))>=0)
            fputs(formatted,stdout);
        else fputs(o->token,stdout);
        o->used=0;
    }
    o->passthrough=0;
    fflush(stdout);
}
static void output(const char *text,void *user) {
    text_output *o=user;
    if(!o->enabled) { fputs(text,stdout); fflush(stdout); return; }
    for(const char *p=text;*p;p++) {
        if(*p==' ') {
            output_flush(o);
            fputc(' ',stdout);
        } else if(o->passthrough) fputc(*p,stdout);
        else if(o->used<sizeof(o->token)-1) o->token[o->used++]=*p;
        else {
            o->token[o->used]=0; fputs(o->token,stdout); o->used=0;
            o->passthrough=1; fputc(*p,stdout);
        }
    }
    fflush(stdout);
}
static void stats(const cw_pitch *d) {
    cw_stats s=cw_pitch_stats(d);
    fprintf(stderr,"CW: WPM=%.1f %s TONE=%.1fHz GAP=%.0f/%.0fms CUT=%.0f/%.0fms LEVEL=%.1f dBFS FLOOR=%.1f GATE=%.1f KEY=%d OK=%lu UNKNOWN=%lu GLITCH=%lu\n",
            s.wpm,s.speed_locked?"LOCK":"ACQ",s.tone_hz,s.intra_gap_ms,s.letter_gap_ms,
            s.letter_cut_ms,s.word_cut_ms,s.level_dbfs,s.floor_dbfs,
            s.threshold_dbfs,s.keyed,s.decoded,s.unknown,s.glitches);
}
static void usage(const char *arg) {
    fprintf(stderr,"SAUBerry9 CW Decoder v0.7\n"
            "Usage: %s [--rate 48000] [--pitch auto|600] [--bandwidth 150]\n"
            "  [--snr-db 11] [--wpm auto|8..50] [--afc-range 60|0] [--words] [--stats] [--beam|--classic] [--wide]\n"
            "Input: raw S16LE mono PCM via stdin. Text: stdout. Stats: stderr.\n",arg);
}
static int number(const char *arg,double *out) {
    char *end=NULL;
    errno=0;
    double n=strtod(arg,&end);
    if(errno || end==arg || *end || !isfinite(n)) return 0;
    *out=n; return 1;
}
int main(int argc,char **argv) {
    cw_config cfg={48000,0,150,11,0,60,1,1,0,0,0};
    int show_stats=0;
    text_output text={0};
    for(int i=1;i<argc;i++) {
        const char *a=argv[i];
        if(!strcmp(a,"--help") || !strcmp(a,"-h")) {usage(argv[0]);return 0;}
        if(!strcmp(a,"--wide")) {cfg.wide_search=1;continue;}
        if(!strcmp(a,"--classic")) {cfg.beam_mode=0;continue;}
        if(!strcmp(a,"--beam")) {cfg.beam_mode=1;continue;}
        if(!strcmp(a,"--stats")) {show_stats=1;continue;}
        if(!strcmp(a,"--words")) {text.enabled=1;continue;}
        if(++i>=argc) {usage(argv[0]);return 2;}
        const char *v=argv[i];
        double n=0;
        if(!strcmp(a,"--wpm") && !strcmp(v,"auto")) cfg.wpm=0;
        else if(!strcmp(a,"--pitch") && !strcmp(v,"auto")) cfg.pitch_hz=0;
        else if(!number(v,&n)) {usage(argv[0]);return 2;}
        else if(!strcmp(a,"--rate") && n>=8000 && n<=192000 && floor(n)==n) cfg.sample_rate=(unsigned)n;
        else if(!strcmp(a,"--pitch")) cfg.pitch_hz=n;
        else if(!strcmp(a,"--bandwidth")) cfg.bandwidth_hz=n;
        else if(!strcmp(a,"--snr-db")) {cfg.min_snr_db=n;cfg.adaptive_gate=0;}
        else if(!strcmp(a,"--wpm")) cfg.wpm=n;
        else if(!strcmp(a,"--afc-range")) cfg.afc_range_hz=n;
        else {usage(argv[0]);return 2;}
    }
    cw_pitch *d=cw_pitch_create(&cfg,output,&text);
    if(!d) {fprintf(stderr,"Invalid configuration or allocation failure.\n");return 2;}
    signal(SIGINT,stop); signal(SIGTERM,stop);
    unsigned char raw[9600];
    int16_t pcm[4800];
    unsigned long long processed=0,next_stats=2ULL*cfg.sample_rate;
    int rc=0;
    size_t carry=0;
    while(!stopped) {
        size_t n=fread(raw+carry,1,sizeof(raw)-carry,stdin);
        if(!n) {
            if(ferror(stdin) && !stopped) {perror("stdin");rc=1;}
            break;
        }
        n+=carry;
        for(size_t j=0;j<n/2;j++) {
            unsigned v=(unsigned)raw[2*j] | ((unsigned)raw[2*j+1]<<8);
            pcm[j]=(int16_t)(v>=32768 ? (int)v-65536 : (int)v);
        }
        cw_pitch_feed(d,pcm,n/2);
        processed+=n/2;
        carry=n%2;
        if(carry) raw[0]=raw[n-1];
        if(show_stats && processed>=next_stats) {
            stats(d); next_stats=processed+2ULL*cfg.sample_rate;
        }
    }
    if(carry && !stopped) {fprintf(stderr,"Incomplete PCM sample at EOF.\n");rc=1;}
    cw_pitch_finish(d);
    output_flush(&text);
    fputc('\n',stdout);
    if(show_stats) stats(d);
    cw_pitch_destroy(d);
    return rc;
}
