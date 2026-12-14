// Änderungsindex | 14.12.2026 | OE9SAU
// - Tasten KM01 bis KM16 auf zentrale CAT-Funktionen umgestellt.
// - Feste Pause bei KM06 und laufende Debug-Ausgaben entfernt.
// - Gemeinsamen Antwortpuffer ersetzt und Schrittgrenzen geprüft.

/*Code mods from OE9SAU 10/2025
v2.0: 
Variablen angepasst, push_button_vfoabswap_handler angepasst, push_button_filter_handler KM11, KM15 getasucht
*/
#include "button.h"
#include <stdio.h>

static void step(const char *prefix, int delta, int max)
{
    int v;
    if (!cat_get(prefix, &v) || v < 0 || v > max) return;
    v += delta;
    if (v < 0 || v > max) return;
    char cmd[32];
    snprintf(cmd, sizeof cmd, "%s%02d;", prefix, v);
    cat_send(cmd);
}

void push_button_handler(int key)
{
    int v, a;
    switch (key) {
    case 1:
        if (cat_get("ZZNN", &v)) cat_send(v ? "ZZNN0;" : "ZZNN1;");
        break;
    case 2:
        if (cat_get("ZZNB", &v) && cat_get("ZZNA", &a)) {
            if (v == 1) cat_send("ZZNB0;");
            else if (!v && !a) cat_send("ZZNA1;");
            else if (!v && a == 1) cat_send("ZZNB1;");
        }
        break;
    case 3: step("ZZAC", 1, 14); break;
    case 4: cat_send("ZZBU;"); break;
    case 5:
        if (cat_get("ZZNT", &v)) cat_send(v ? "ZZNT0;" : "ZZNT1;");
        break;
    case 6:
        if (cat_get("NR", &v) && v >= 0 && v <= 2)
            cat_send(v == 0 ? "NR1;" : v == 1 ? "NR2;" : "NR0;");
        break;
    case 7: step("ZZAC", -1, 14); break;
    case 8: cat_send("ZZBD;"); break;
    case 9: cat_send("ZZVS1;"); break;
    case 10: cat_send("ZZVS0;"); break;
    case 11: step("ZZFI", -1, 11); break;
    case 12: step("ZZMD", 1, 11); break;
    case 13:
        if (cat_get("LK", &v)) cat_send(v ? "LK00;" : "LK11;");
        break;
    case 14: cat_send("ZZVS2;"); break;
    case 15: step("ZZFI", 1, 11); break;
    case 16: step("ZZMD", -1, 11); break;
    }
}
