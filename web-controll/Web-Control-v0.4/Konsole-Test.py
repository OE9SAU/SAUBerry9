"""Optionaler Testmodus für Radioberry Console v2.4.7."""
from pathlib import Path
import sys
path=Path('rbc_comm.c')
s=path.read_text()
anchor='int main(int argc, char **argv)\n{'
block=r'''
/* SAUBerry9 Web Control v0.2: logical bits, no hardware output */
static void sb9_report(unsigned mask) {
    printf("F1=%u F2=%u F3=%u | 0x%02X\n",mask&1,(mask>>1)&1,(mask>>2)&1,mask);
    fflush(stdout);
}
static int sb9_test(void) {
    int last=-2;
    for (;;) {
        int mask=-1;
        if (!cat_get("ZZQ0",&mask) || mask<0 || mask>7) mask=-1;
        if (mask!=last) {
            if (mask<0) fprintf(stderr,"F1-F3: CAT-Status unbekannt\n");
            else sb9_report((unsigned)mask);
            last=mask;
        }
        poll(NULL,0,mask<0?1500:250);
    }
    return 0;
}
'''+anchor+'''
    if (argc==2 && !strcmp(argv[1],"--f-test")) return sb9_test();'''
if sys.argv[1:]==['--remove'] and s.count(block)==1:
    path.write_text(s.replace(block,anchor))
elif not sys.argv[1:] and 'sb9_test' not in s and s.count(anchor)==1 and '"2.4.7"' in s:
    path.write_text(s.replace(anchor,block))
else:sys.exit('Version, Patchstatus und Aufruf prüfen.')
