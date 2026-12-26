/* SAUBerry9 v0.2 optional abbreviation spacing, GPL-3.0-or-later.
 * Token list derived from the operator-provided CW abbreviation list.
 * No substitution, fuzzy correction, or synthesized callsigns. */
#include "cw_words.h"
#include <ctype.h>
#include <string.h>
#define MAX_WORD 255
static const char *const dict[]={
    "2","2NITE","33","4","44","55","72","73","77","88",
    "99","A","AA","AB","ABT","AC","ADR","AER","AF","AGN",
    "AM","ANI","ANR","ANT","ARND","ARRL","AS","B4","BC","BCI",
    "BCL","BCNU","BD","BFO","BK","BN","BTR","BTU","BUG","BURO",
    "C","CALL","CBA","CC","CFM","CK","CKT","CL","CLD","CLG",
    "CO","CONDS","CONDX","CONGRATS","COS","CPI","CPY","CQ","CRD","CS",
    "CTL","CUAGN","CUD","CUL","CUZ","CW","CX","D","DB","DC",
    "DE","DN","DR","DWN","DX","EL","ELBUG","ELE","EMRG","ENUF",
    "ES","EU","FB","FD","FER","FM","FOR","FR","FRD","FREQ",
    "FRM","FWD","GA","GB","GD","GE","GG","GL","GLD","GM",
    "GN","GND","GP","GUD","GX","HAM","HEE","HF","HI","HPE",
    "HR","HRD","HV","HW","I","II","IMP","INFO","INPT","INPUT",
    "K","KEY","KHZ","KN","KNW","KW","KY","LID","LIS","LOG",
    "LP","LSB","LSN","LTR","LUCK","LUF","LW","MA","MGR","MH",
    "MHZ","MI","MIKE","MILS","MIN","MNI","MRI","MSG","MTR","MUF",
    "N","NIL","NITE","NM","NO","NR","NW","NX","OB","OC",
    "OK","OM","ONLI","OO","OOTC","OP","OSC","OT","OTC","OW",
    "PA","PEP","PLS","PM","PP","PSE","PSED","PTT","PWR","PX",
    "QCWA","QRA","QRB","QRG","QRH","QRI","QRK","QRL","QRM","QRN",
    "QRO","QRP","QRQ","QRS","QRT","QRU","QRV","QRX","QRZ","QSA",
    "QSB","QSD","QSK","QSL","QSLL","QSO","QSP","QST","QSW","QSX",
    "QSY","QSZ","QTC","QTH","QTR","R","RAC","RCD","RCVD","RCVR",
    "RF","RFI","RIG","RPRT","RPT","RQ","RST","RTTY","RX","SA",
    "SAE","SASE","SED","SEZ","SFR","SIG","SIGS","SK","SKED","SKIP",
    "SN","SNR","SP","SRI","SSB","STN","SUM","SWL","SWR","T",
    "TBS","TEMP","TFC","TKS","TMW","TNX","TRB","TRE","TRX","TT",
    "TU","TVI","TX","TXRX","TXT","U","UFB","UP","UR","URS",
    "USB","UTC","VFO","VIA","VX","VXO","VY","W","WA","WB",
    "WDS","WID","WKD","WKG","WL","WPM","WUD","WX","XCUS","XCVR",
    "XMAS","XMTR","XO","XPECT","XTAL","XYL","YDAY","YES","YF","YL",
    "YR","Z","ZX",
};
static int known(const char *s,size_t n) {
    for(size_t i=0;i<sizeof(dict)/sizeof(dict[0]);i++)
        if(strlen(dict[i])==n && !memcmp(s,dict[i],n)) return 1;
    return 0;
}
static int preserve(const char *word,char *out,size_t cap) {
    size_t n=strlen(word);
    if(n>=cap) return -1;
    memcpy(out,word,n+1);
    return 0;
}
int cw_words_format(const char *word,char *out,size_t cap) {
    size_t n=strlen(word);
    if(n<4 || n>MAX_WORD || known(word,n)) return preserve(word,out,cap);
    /* Preserve callsign-like tokens and prosigns. Leading numeric codes
     * such as 73ESGL are eligible; mixed callsigns like DL7QU are not. */
    int letter_seen=0;
    for(size_t i=0;i<n;i++) {
        unsigned char c=(unsigned char)word[i];
        if(!isalnum(c)) return preserve(word,out,cap);
        if(isalpha(c)) letter_seen=1;
        if(isdigit(c) && letter_seen && i+1<n && isalpha((unsigned char)word[i+1]))
            return preserve(word,out,cap);
    }
    unsigned char ways[MAX_WORD+1]={0};
    unsigned char next[MAX_WORD+1]={0};
    ways[n]=1;
    /* Use only >=2 character abbreviations. Single letters are too
     * ambiguous. Accept a split only if exactly one complete match exists. */
    for(size_t i=n;i-->0;) {
        for(size_t j=i+2;j<=n && j<=i+8;j++) {
            if(ways[j] && known(word+i,j-i)) {
                if(ways[i]==0 && ways[j]==1) next[i]=(unsigned char)j;
                unsigned int count=(unsigned int)ways[i]+ways[j];
                ways[i]=(unsigned char)(count>1?2:count);
            }
        }
    }
    if(ways[0]!=1) return preserve(word,out,cap);
    size_t len=0;
    for(size_t i=0;i<n;) {
        size_t j=next[i];
        if(j<=i || j>n) return preserve(word,out,cap);
        size_t extra=(j-i)+(i?1:0);
        if(len+extra>=cap) return -1;
        if(i) out[len++]=' ';
        memcpy(out+len,word+i,j-i); len+=j-i;
        i=j;
    }
    out[len]=0;
    return 1;
}
