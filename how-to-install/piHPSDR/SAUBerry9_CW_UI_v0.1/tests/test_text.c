#include "sauberry_cw_text.h"
#include <assert.h>
#include <stdio.h>
int main(void) {
    sb9_cw_text t={0};
    assert(sb9_cw_append(&t,"  CQ\n\tCQ  DE\rOE9SAU",sizeof("  CQ\n\tCQ  DE\rOE9SAU")-1));
    assert(!strcmp(t.text,"CQ CQ DE OE9SAU"));
    assert(!sb9_cw_append(&t,"\001\200",2));
    assert(sb9_cw_append(&t," <SK>?",6));
    assert(!strcmp(t.text,"CQ CQ DE OE9SAU <SK>?"));
    for (int i=0;i<2000;i++) sb9_cw_append(&t,"A",1);
    assert(t.len<=SB9_CW_TEXT_CAP && t.len==strlen(t.text));
    sb9_cw_append(&t," END",4);
    assert(!strcmp(t.text+t.len-4," END"));
    puts("CW display text: OK (spacing, control bytes, prosigns, bounded tail)");
}
