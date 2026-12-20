/* Host tests for the actual ATU state machine and Linux transport. */
#include "atu_logic.h"
#include <assert.h>
#include <errno.h>
#include <linux/i2c.h>
#include <linux/i2c-dev.h>
#include <stdarg.h>
#include <stdio.h>
#include <string.h>

static AtuFrame frame(unsigned event, unsigned status, unsigned flags) {
    AtuFrame f = {0};
    f.bytes[0]=3; f.bytes[2]=status; f.bytes[13]=flags; f.bytes[25]=event;
    return f;
}
static AtuAction step(AtuLogic *s, int64_t t, const AtuFrame *f,
                      bool auto_mode, bool available, bool owns, bool cancel) {
    AtuInput i = {t,f,t,auto_mode,available,owns,cancel};
    return atu_step(s,&i);
}
static uint8_t sum(AtuFrame f) {
    uint8_t n=0; for (unsigned j=0;j<31;j++) n+=f.bytes[j]; return n;
}
static void validation(void) {
    AtuFrame f=frame(5,ATU_RF_TIMEOUT,ATU_READY); f.bytes[7]=1;
    f.bytes[30]=1; f.bytes[31]=0x15;
    assert(sum(f)==0x15 && !atu_validate(&f,1));
    assert(atu_validate(&f,2));
    f.bytes[14]=115; assert(atu_validate(&f,1));
    f.bytes[19]=85; f.bytes[13]|=ATU_LAST_VALID; f.bytes[24]=ATU_DONE;
    f.bytes[31]=sum(f);
    assert(!atu_validate(&f,1) && atu_u16(&f,14)==115 && atu_u16(&f,19)==85);
    f.bytes[24]=ATU_RF_TIMEOUT; f.bytes[31]=sum(f);
    assert(atu_validate(&f,1));
    assert(atu_next_token(255)==1);
    puts("PASS: known snapshot, checksum, token, last result, scaling");
}
static unsigned calls, fail_at, release_calls;
static uint8_t token;
static AtuFrame mock_frame;
int __wrap_ioctl(int fd, unsigned long request, ...) {
    assert(fd==7 && request==I2C_RDWR);
    va_list args; va_start(args,request);
    struct i2c_rdwr_ioctl_data *x=va_arg(args,struct i2c_rdwr_ioctl_data *);
    va_end(args);
    calls++;
    assert(x->msgs[0].addr==ATU_ADDR);
    if(x->nmsgs==1) {
        assert(x->msgs[0].len==2 && x->msgs[0].buf[0]==0x11);
        uint8_t t=x->msgs[0].buf[1];
        if(!t) release_calls++;
        else {
            token=t; mock_frame.bytes[30]=token; mock_frame.bytes[31]=sum(mock_frame);
        }
    } else {
        assert(x->nmsgs==2 && x->msgs[0].len==1 && x->msgs[1].len==1);
        assert(x->msgs[1].addr==ATU_ADDR && x->msgs[1].flags==I2C_M_RD);
        uint8_t reg=x->msgs[0].buf[0]; assert(reg<32);
        *x->msgs[1].buf=mock_frame.bytes[reg];
    }
    if(calls==fail_at) {errno=EREMOTEIO; return -1;}
    return x->nmsgs;
}
static void transport(void) {
    AtuFrame f; char why[180];
    mock_frame=frame(5,ATU_RF_TIMEOUT,ATU_READY);
    for(unsigned fail=0;fail<=34;fail++) {
        calls=release_calls=0; fail_at=fail;
        int n=atu_snapshot(7,42,&f,why,sizeof(why));
        assert(release_calls==1);
        if(!fail) {assert(n==0 && calls==34 && !atu_validate(&f,42));}
        else {assert(n<0 && why[0]);}
    }
    puts("PASS: all 34 I2C transfers, every single injected failure, always release");
}
static AtuLogic start(uint8_t event, bool automatic) {
    AtuLogic s={0};
    AtuFrame idle=frame(event-1,ATU_IDLE,ATU_READY);
    AtuFrame req=frame(event,ATU_REQUEST_RF,ATU_READY|ATU_BUSY);
    assert(step(&s,100,&idle,automatic,true,false,false)==AA_NONE);
    assert(step(&s,200,&req,automatic,true,false,false)==(automatic?AA_START:AA_NONE));
    assert(s.active && s.result==AR_WAIT);
    return s;
}
static void lifecycle(void) {
    AtuLogic s={0};
    AtuFrame req=frame(1,ATU_REQUEST_RF,ATU_READY|ATU_BUSY);
    assert(step(&s,100,&req,true,true,false,false)==AA_NONE && !s.active);
    assert(step(&s,200,&req,true,true,false,false)==AA_NONE);
    s=start(1,true);
    AtuFrame tuning=frame(1,ATU_TUNING,ATU_READY|ATU_BUSY|ATU_RF);
    assert(step(&s,300,&tuning,true,false,true,false)==AA_NONE && s.result==AR_TUNING);
    AtuFrame done=frame(1,ATU_DONE,ATU_READY|ATU_BUSY|ATU_LAST_VALID);
    assert(step(&s,400,&done,true,false,true,false)==AA_STOP && s.result==AR_DONE && !s.active);
    assert(step(&s,500,&done,true,true,false,false)==AA_NONE);
    printf("PASS: startup request ignored; normal request/tuning/DONE (BUSY still set)\n");
    for(unsigned status=ATU_ABORT;status<=ATU_RF_TIMEOUT;status++) {
        s=start(1,true);
        AtuFrame end=frame(1,status,ATU_READY|ATU_BUSY);
        assert(step(&s,300,&end,true,false,true,false)==AA_STOP && !s.active);
    }
    puts("PASS: ABORT, TX_LOST, MATCH_FAILED, RF_TIMEOUT");
    s=start(1,true);
    assert(step(&s,300,NULL,true,false,true,true)==AA_STOP && s.result==AR_CANCEL);
    s=start(1,true);
    assert(step(&s,300,NULL,true,false,false,false)==AA_STOP && s.result==AR_RADIO_CHANGED);
    s=start(1,true);
    assert(step(&s,949,NULL,true,false,true,false)==AA_NONE);
    assert(step(&s,950,NULL,true,false,true,false)==AA_STOP && s.result==AR_LINK);
    req.bytes[25]=2;
    assert(step(&s,1000,&req,true,true,false,false)==AA_NONE && !s.active);
    s=start(1,true);
    for(int t=300;t<30200;t+=100)
        assert(step(&s,t,&tuning,true,false,true,false)==AA_NONE);
    assert(step(&s,30200,&tuning,true,false,true,false)==AA_STOP && s.result==AR_LIMIT);
    s=start(1,true);
    assert(step(&s,300,&req,true,false,true,false)==AA_STOP && s.result==AR_EVENT_CHANGED);
    puts("PASS: cancel, external TUNE off, link timeout/reconnect, 30s limit, event change");
    s=(AtuLogic){0};
    AtuFrame idle=frame(1,ATU_IDLE,ATU_READY);
    assert(step(&s,100,&idle,true,true,false,false)==AA_NONE);
    assert(step(&s,200,&req,true,false,false,false)==AA_NONE && s.result==AR_RADIO_BUSY && !s.active);
    assert(step(&s,300,&req,true,true,false,false)==AA_NONE && !s.active);
    s=(AtuLogic){0}; assert(step(&s,100,&idle,true,true,false,false)==AA_NONE);
    req.bytes[13]|=ATU_RF;
    assert(step(&s,200,&req,true,true,false,false)==AA_NONE && s.result==AR_RADIO_BUSY);
    req.bytes[13]&=~ATU_RF;
    s=start(0,true); assert(s.event==0); /* 255 -> 0 */
    s=start(1,false);
    assert(step(&s,300,&done,false,false,false,false)==AA_NONE && s.result==AR_DONE);
    puts("PASS: no takeover of existing TX, duplicate ignored, event wrap, monitor never requests TX");
    s=(AtuLogic){0}; assert(step(&s,100,&idle,true,true,false,false)==AA_NONE);
    AtuInput old={500,&req,110,true,true,false,false};
    assert(atu_step(&s,&old)==AA_NONE && !s.active);
    puts("PASS: old snapshot cannot start RF");
}
int main(void) {
    validation(); transport(); lifecycle(); puts("ALL TESTS PASSED"); return 0;
}
