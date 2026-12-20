#define main rbc_application_main
#include "../rbc_comm.c"
#undef main
#include <assert.h>
static void expect(int fd, const char *want) {
    char got[64]; size_t n=0, len=strlen(want);
    while(n<len){
        struct pollfd p={fd,POLLIN,0}; assert(poll(&p,1,1000)==1);
        ssize_t count=read(fd,got+n,len-n); assert(count>0); n+=(size_t)count;
    }
    got[n]='\0'; assert(!strcmp(got,want));
}
int main(void) {
    int f[2]; assert(socketpair(AF_UNIX,SOCK_STREAM,0,f)==0); sock=f[0];
    assert(gains[0].min==-40 && gains[0].max==0);
    assert(write(f[1],"ZZAX-24;",8)==8);
    int v; assert(read_gain(&gains[0],&v) && v==-24); expect(f[1],"ZZAX;");
    char left[]="EBLE", right[]="EBRI";
    dispatch(left); expect(f[1],"ZZAXU;");
    dispatch(right); expect(f[1],"ZZAXD;");
    dispatch(left); expect(f[1],"ZZAXU;");
    char agc[]="ECLE", rf[]="EDRI";
    mode=START_ONLY; gains[1].value=60; gains[2].value=15;
    dispatch(agc); expect(f[1],"ZZAR+061;");
    dispatch(rf); expect(f[1],"RA14;");
    use_legacy_af(); gains[0].value=50;
    dispatch(left); expect(f[1],"ZZAG051;");
    dispatch(right); expect(f[1],"ZZAG050;");
    close(f[0]); close(f[1]);
    puts("PASS: RBC direct relative commands, signed query, unchanged RF/AGC, legacy mode");
    return 0;
}
