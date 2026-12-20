#!/usr/bin/env python3
"""Compile exactly the added CAT branch with a fake receiver; no GTK needed."""
from pathlib import Path
import subprocess, tempfile
root = Path(__file__).resolve().parents[1]
# All lines of the new branch are additions in the patch.
patch = (root / 'piHPSDR_AF_dB.patch').read_text()
branch = '\n'.join(line[1:] for line in patch.splitlines() if line.startswith('+') and not line.startswith('+++'))
assert "case 'X':" in branch
source = r'''
#include <assert.h>
#include <math.h>
#include <stdio.h>
#include <string.h>
#define FALSE 0
struct rx { double volume; } rx;
struct rx *receiver[1] = { &rx };
int receivers = 1;
struct cli { int fd; } cl, *client = &cl;
static char answer[256];
static int calls;
static void send_resp(int fd, const char *s) {(void)fd; snprintf(answer,sizeof answer,"%s",s);}
static void set_af_gain(int id, double gain) {assert(id==0); rx.volume=gain; calls++;}
static int parse(const char *command) {
    char reply[256]; int implemented=1; answer[0]=0;
    switch(command[3]) {
''' + branch + r'''
    default: implemented=FALSE; break;
    }
    return implemented;
}
int main(void) {
    char cmd[32];
    rx.volume = -40;
    for (int v=-40; v<=0; ++v) {
        char expected[32]; snprintf(expected,sizeof expected,"ZZAX%+03d;",v);
        assert(rx.volume==v);
        assert(parse("ZZAX;") && strcmp(answer,expected)==0);
        if(v<0) assert(parse("ZZAXU;"));
    }
    assert(parse("ZZAXU;") && rx.volume==0);
    for (int v=0; v>=-40; --v) {
        assert(rx.volume==v);
        if(v>-40) assert(parse("ZZAXD;"));
    }
    assert(parse("ZZAXD;") && rx.volume==-40);
    for(int v=-40; v<=0; ++v){
        snprintf(cmd,sizeof cmd,"ZZAX%+03d;",v);
        assert(parse(cmd) && rx.volume==v);
    }
    rx.volume=-24; // Simulates a mouse change between encoder ticks.
    assert(parse("ZZAXD;") && rx.volume==-25);
    rx.volume=-31; assert(parse("ZZAXU;") && rx.volume==-30);
    rx.volume=-24.4; assert(parse("ZZAX;") && !strcmp(answer,"ZZAX-24;"));
    assert(parse("ZZAXU;") && rx.volume==-23);
    const char *bad[]={"ZZAX-41;","ZZAX+01;","ZZAX-2;","ZZAX-xx;","ZZAX-240;","ZZAXU0;","ZZAXX;","ZZAX-24X","ZZAX-24;;"};
    int before=calls; double old=rx.volume;
    for(unsigned i=0;i<sizeof bad/sizeof bad[0];++i){assert(!parse(bad[i]));assert(rx.volume==old);}
    assert(calls==before);
    receiver[0]=NULL; assert(!parse("ZZAXU;")); receiver[0]=&rx;
    receivers=0; assert(!parse("ZZAX;")); receivers=1;
    rx.volume=NAN; assert(!parse("ZZAXU;"));
    puts("PASS: all 41 dB values, both directions, limits, mouse sync, malformed commands, absent RX");
    return 0;
}
'''
with tempfile.TemporaryDirectory() as d:
    c=Path(d)/'af.c'; exe=Path(d)/'af'; c.write_text(source)
    subprocess.run(['cc','-std=c11','-O2','-Wall','-Wextra','-Werror',str(c),'-lm','-o',str(exe)],check=True)
    subprocess.run([str(exe)],check=True)
