// Änderungsindex | 23.12.2026 | OE9SAU | 2.4.7
// KM18: AGC OFF in den Wechsel aller fünf AGC-Modi aufnehmen.

// Änderungsindex | 23.12.2026 | OE9SAU | 2.4.6
// KM18: AGC-Modus, KM19: RF-Gain-Absenkung/Restore, KM20: RIT Clear.

// Änderungsindex | 23.12.2026 | OE9SAU | 2.4.5
// VFO-Encoder: ZZZD/ZZZU statt ZZAE/ZZAF; piHPSDR Encoder Divisor beachten.

// Änderungsindex | 20.12.2026 | OE9SAU | 2.4.4
// KM17: AF Mute umschalten; vor dem Stummschalten aktuellen AF-Wert lesen.

// Änderungsindex | 20.12.2026 | OE9SAU | 2.4.3
// AF-Gain: direkte 1-dB-Schritte mittels ZZAXU/ZZAXD, aktueller Wert im Radio.
// -l: altes ZZAG-Verfahren für ältere piHPSDR-Versionen.

// Änderungsindex | 14.12.2026 | OE9SAU | 2.4.2
// Standardbetrieb ohne Hintergrundabfragen. Abgleich beim ersten Dreh nach 500 ms Pause.

// Änderungsindex | 14.12.2026 | OE9SAU | 2.4.1
// Unveränderte RA-Rückmeldungen setzen den RF-Encoder nicht mehr zurück.

// Änderungsindex | 14.12.2026 | OE9SAU | 2.4
// - Startwerte anzeigen, AF/AGC/RF über eine zweite Verbindung abgleichen.
// - AGC mit Vorzeichen und RF als zweistelligen CAT-Wert übertragen.

// Änderungsindex | 14.12.2026 | OE9SAU | 2.3
// - Live-Log (-d) für Eingaben, CAT-Verkehr und Antwortzeiten ergänzt.
// - Versionsabfrage (-v) ohne angeschlossenen Controller ermöglicht.

// Änderungsindex | 14.12.2026 | OE9SAU
// - Startanzeige für Version 2.2 vereinheitlicht und Versionsdaten zentral definiert.
// - Serielle Eingabe über termios in einem eigenen Thread erfasst.
// - Vier-Byte-Befehle gepuffert und aktive Warteschleifen entfernt.
// - TCP_NODELAY aktiviert und CAT-Abfragen auf 100 ms begrenzt.
// - Nach einem Timeout die Verbindung beim nächsten Befehl neu aufgebaut.

/*Code mods from OE9SAU 10/2025
v2.0: 
drehrichtung der encoder getauscht
*/
#include "button.h"
#include <errno.h>
#include <fcntl.h>
#include <limits.h>
#include <netinet/in.h>
#include <netinet/tcp.h>
#include <poll.h>
#include <pthread.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <termios.h>
#include <time.h>
#include <unistd.h>

#define VERSION      "2.4.7"
#define RELEASE_DATE "23.12.2026"
#define AUTHOR       "OE9SAU"

#define TIMEOUT_MS 100
static int serial, events[2];
static _Thread_local int sock = -1, background;
static long long now_ms(void)
{
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return ts.tv_sec * 1000LL + ts.tv_nsec / 1000000;
}

static int debug;
static void trace(const char *kind, const char *text, long long elapsed)
{
    if (!debug || (background && strcmp(kind, "SYNC"))) return;
    struct timespec ts;
    struct tm tm;
    clock_gettime(CLOCK_REALTIME, &ts);
    localtime_r(&ts.tv_sec, &tm);
    char duration[48] = "";
    if (elapsed >= 0)
        snprintf(duration, sizeof duration, " (%lld ms)", elapsed);
    fprintf(stderr, "[%02d:%02d:%02d.%03ld] %-3s  %s%s\n",
            tm.tm_hour, tm.tm_min, tm.tm_sec, ts.tv_nsec / 1000000L,
            kind, text, duration);
}

static int ready(short mode, long long until)
{
    struct pollfd p = {sock, mode, 0};
    for (;;) {
        long long left = until - now_ms();
        if (left <= 0) return 0;
        int n = poll(&p, 1, (int)left);
        if (n < 0 && errno == EINTR) continue;
        return n > 0 && (p.revents & mode);
    }
}

// Discard the old connection so late replies cannot affect the next key.
static int failed(const char *cmd, const char *reason, long long until)
{
    char message[160];
    snprintf(message, sizeof message, "%s %s", cmd, reason);
    if (debug) trace("ERR", message, now_ms() - (until - TIMEOUT_MS));
    else if (!background) fprintf(stderr, "CAT %s\n", message);
    if (sock >= 0) close(sock);
    sock = -1;
    return 0;
}

static int transmit(const char *cmd, long long until)
{
    if (sock < 0) {
        struct sockaddr_in addr = {.sin_family = AF_INET, .sin_port = htons(19090),
                                   .sin_addr.s_addr = htonl(INADDR_LOOPBACK)};
        sock = socket(AF_INET, SOCK_STREAM | SOCK_NONBLOCK, 0);
        int one = 1, err = 0;
        socklen_t len = sizeof err;
        if (sock < 0 || setsockopt(sock, IPPROTO_TCP, TCP_NODELAY, &one, sizeof one))
            return failed(cmd, "Verbindungs- oder Sendefehler", until);
        if (connect(sock, (struct sockaddr *)&addr, sizeof addr) < 0 &&
            (errno != EINPROGRESS || !ready(POLLOUT, until) ||
             getsockopt(sock, SOL_SOCKET, SO_ERROR, &err, &len) || err))
            return failed(cmd, "Verbindungs- oder Sendefehler", until);
    }
    size_t left = strlen(cmd);
    const char *p = cmd;
    while (left) {
        if (!ready(POLLOUT, until)) return failed(cmd, "Verbindungs- oder Sendefehler", until);
        ssize_t n = send(sock, p, left, MSG_NOSIGNAL);
        if (n < 0 && (errno == EINTR || errno == EAGAIN)) continue;
        if (n <= 0) return failed(cmd, "Verbindungs- oder Sendefehler", until);
        left -= n;
        p += n;
    }
    trace("TX", cmd, -1);
    return 1;
}

int cat_send(const char *cmd)
{
    return transmit(cmd, now_ms() + TIMEOUT_MS);
}

int cat_get(const char *prefix, int *value)
{
    char cmd[16], reply[128];
    snprintf(cmd, sizeof cmd, "%s;", prefix);
    long long until = now_ms() + TIMEOUT_MS;
    if (!transmit(cmd, until)) return 0;
    long long sent = now_ms();
    const char *reason = "Verbindung unterbrochen";
    size_t used = 0, len = strlen(prefix);
    while (ready(POLLIN, until)) {
        char c;
        ssize_t n = recv(sock, &c, 1, 0);
        if (n < 0 && (errno == EINTR || errno == EAGAIN)) continue;
        if (n <= 0) break;
        if (c == '\r' || c == '\n') continue;
        if (c != ';') {
            if ((unsigned char)c < 32 || (unsigned char)c > 126 || used >= sizeof reply - 1) {
                reason = "Ungültige oder zu lange Antwort";
                break;
            }
            reply[used++] = c;
            continue;
        }
        if (debug) {
            char line[sizeof reply + 1];
            memcpy(line, reply, used);
            line[used] = ';';
            line[used + 1] = 0;
            trace("RX", line, now_ms() - sent);
        }
        reply[used] = 0;
        used = 0;
        if (!strcmp(reply, "?")) {
            reason = "CAT-Fehler (?)";
            break;
        }
        if (strncmp(reply, prefix, len)) continue;
        char *end;
        errno = 0;
        long v = strtol(reply + len, &end, 10);
        if (errno || end == reply + len || *end || v < INT_MIN || v > INT_MAX) {
            reason = "Ungültiger Zahlenwert";
            break;
        }
        if (!strcmp(prefix, "RA")) {
            // RAxx00 is the readback of RAxx. Accept short replies too.
            size_t digits = strlen(reply + len);
            if ((digits != 2 && digits != 4) ||
                strspn(reply + len, "0123456789") != digits) break;
            if (digits == 4) v /= 100;
        }
        *value = (int)v;
        return 1;
    }
    return failed(cmd, now_ms() >= until ? "Timeout" : reason, until);
}
static void splash_screen(void)
{
    const char *lines[] = {
        "piHPSDR Controller for Radioberry",
        "Original by VU2DLE Dileep",
        "",
        "Version " VERSION " by " AUTHOR,
        "Release " RELEASE_DATE,
        "Optimized button response",
        "Reduced CPU usage"
    };
    puts("/*******************************************/");
    for (size_t i = 0; i < sizeof lines / sizeof lines[0]; ++i)
        printf("/**  %-35s  **/\n", lines[i]);
    puts("/*******************************************/");
    fflush(stdout);
}

static int valid(const char *s)
{
    if (s[0] == 'K' && s[1] == 'M' && s[2] >= '0' && s[2] <= '2'
        && s[3] >= '0' && s[3] <= '9')
        return atoi(s + 2) >= 1 && atoi(s + 2) <= 20;
    return s[0] == 'E' && s[1] >= 'A' && s[1] <= 'E' &&
           (!strcmp(s + 2, "RI") || !strcmp(s + 2, "LE"));
}

// One producer, atomic four-byte records. Keep partial frames across reads.
static void *capture(void *unused)
{
    (void)unused;
    char data[512], frame[5] = {0};
    int used = 0;
    for (;;) {
        ssize_t count = read(serial, data, sizeof data);
        if (count < 0 && errno == EINTR) continue;
        if (count <= 0) break;
        for (ssize_t i = 0; i < count; ++i) {
            frame[used++] = data[i];
            if (used < 4) continue;
            if (!valid(frame)) {
                memmove(frame, frame + 1, 3);
                used = 3;
                continue;
            }
            ssize_t n;
            do n = write(events[1], frame, 4); while (n < 0 && errno == EINTR);
            if (n != 4) goto done;
            used = 0;
        }
    }
done:
    close(events[1]);
    return NULL;
}

typedef struct {
    const char *name, *query, *format;
    int min, max, value;
    unsigned revision;
    long long quiet_until;
} Gain;

#define UNKNOWN INT_MIN
static Gain gains[] = {
    {"Audio_Gain (dB)", "ZZAX", "ZZAX%+03d;", -40, 0, UNKNOWN, 0, 0},
    {"AGC_Gain", "ZZAR", "ZZAR%+04d;", -20, 120, UNKNOWN, 0, 0},
    {"RX Gain (RF, CAT)", "RA", "RA%02d;", 0, 99, UNKNOWN, 0, 0}
};
static pthread_mutex_t lock = PTHREAD_MUTEX_INITIALIZER;
static int legacy_af;
// Accessed only by the event-dispatch thread.
static int af_restore = UNKNOWN;
static int rf_restore_db = UNKNOWN, rf_reduced_db = UNKNOWN;
#ifndef RF_REDUCTION_DB
#define RF_REDUCTION_DB 12
#endif
#if RF_REDUCTION_DB < 1 || RF_REDUCTION_DB > 60
#error "RF_REDUCTION_DB must be between 1 and 60"
#endif
static void use_legacy_af(void)
{
    legacy_af = 1;
    af_restore = UNKNOWN;
    gains[0] = (Gain){"Audio_Gain", "ZZAG", "ZZAG%03d;", 0, 100, UNKNOWN, 0, 0};
}

static int read_gain(Gain *g, int *v)
{
    return cat_get(g->query, v) && *v >= g->min && *v <= g->max;
}

static int rf_readback;
enum { ON_DEMAND, START_ONLY, PERIODIC };
static int mode = ON_DEMAND;
static void *monitor(void *unused)
{
    (void)unused;
    background = 1;
    // Only the monitor writes this readback history. Encoder commands
    // change the target, not the last value reported by the radio.
    int last_rf = rf_readback;
    int down[3] = {0};
    for (;;) {
        poll(NULL, 0, 250);
        for (int i = 0; i < 3; i++) {
            Gain *g = &gains[i];
            pthread_mutex_lock(&lock);
            unsigned rev = g->revision;
            int skip = now_ms() < g->quiet_until;
            pthread_mutex_unlock(&lock);
            if (skip) continue;
            int v;
            if (!read_gain(g, &v)) {
                if (!down[i]) fprintf(stderr, "SYNC %s nicht verfügbar\n", g->name);
                down[i] = 1;
                continue;
            }
            char msg[96] = "";
            pthread_mutex_lock(&lock);
            // Never replace a newer encoder setting with an older reply.
            if (rev == g->revision && now_ms() >= g->quiet_until) {
                if (i == 2 && v == last_rf && g->value != UNKNOWN) {
                    // A repeated RA reply is not a new slider movement.
                    down[i] = 0;
                    pthread_mutex_unlock(&lock);
                    continue;
                }
                if (i == 2) last_rf = v;
                if (down[i] || g->value == UNKNOWN)
                    snprintf(msg, sizeof msg, "%s = %d", g->name, v);
                else if (v != g->value)
                    snprintf(msg, sizeof msg, "%s %d -> %d", g->name, g->value, v);
                g->value = v;
                down[i] = 0;
            }
            pthread_mutex_unlock(&lock);
            if (*msg) trace("SYNC", msg, -1);
        }
        if (down[0] && down[1] && down[2]) poll(NULL, 0, 2000);
    }
    return NULL;
}

static void adjust(Gain *g, int delta)
{
    pthread_mutex_lock(&lock);
    int v = g->value;
    int refresh = mode == ON_DEMAND && now_ms() >= g->quiet_until;
    g->revision++;
    g->quiet_until = LLONG_MAX;
    pthread_mutex_unlock(&lock);

    if (refresh) {
        int current;
        if (!read_gain(g, &current)) {
            v = UNKNOWN;
        } else {
            // Keep the encoder target when RA repeats the last radio value.
            if (g != &gains[2] || current != rf_readback || v == UNKNOWN)
                v = current;
            if (g == &gains[2]) rf_readback = current;
        }
    }
    if (v != UNKNOWN || (!refresh && read_gain(g, &v))) {
        v += delta;
        if (v < g->min) v = g->min;
        if (v > g->max) v = g->max;
        char cmd[40];
        snprintf(cmd, sizeof cmd, g->format, v);
        if (!cat_send(cmd)) v = UNKNOWN;
    } else v = UNKNOWN;

    pthread_mutex_lock(&lock);
    g->value = v;
    g->quiet_until = now_ms() + (mode == ON_DEMAND ? 500 : 120);
    pthread_mutex_unlock(&lock);
}

// Mute is a reversible change to the actual RX1 AF level. Read the radio
// on every press; never guess a level from the encoder cache.
static void toggle_af_mute(void)
{
    Gain *g = &gains[0];
    pthread_mutex_lock(&lock);
    g->revision++;
    g->quiet_until = LLONG_MAX;
    pthread_mutex_unlock(&lock);

    int current, result = UNKNOWN;
    if (read_gain(g, &current)) {
        result = current;
        if (current == g->min && (af_restore <= g->min || af_restore > g->max)) {
            // Already silent without a known restore level: do not jump to
            // an arbitrary (potentially loud) level.
            trace("AF", "Bereits stumm; kein gespeicherter Pegel", -1);
        } else {
            int target = current == g->min ? af_restore : g->min;
            char cmd[40];
            snprintf(cmd, sizeof cmd, g->format, target);
            if (cat_send(cmd)) {
                af_restore = current == g->min ? UNKNOWN : current;
                result = target;
                trace("AF", target == g->min ? "MUTE EIN" : "MUTE AUS", -1);
            } else result = UNKNOWN;
        }
    }

    pthread_mutex_lock(&lock);
    g->value = result;
    g->quiet_until = now_ms() + (mode == ON_DEMAND ? 500 : 120);
    pthread_mutex_unlock(&lock);
}

// piHPSDR ZZGT: OFF=0, LONG=1, SLOW=2, MEDIUM=3, FAST=4.
// KM18 cycles OFF -> LONG -> SLOW -> MEDIUM -> FAST -> OFF.
static void cycle_agc(void)
{
    static const char *names[] = {"OFF", "LONG", "SLOW", "MEDIUM", "FAST"};
    int current;
    if (!cat_get("ZZGT", &current) || current < 0 || current > 4) return;
    int target = (current + 1) % 5;
    char cmd[16];
    snprintf(cmd, sizeof cmd, "ZZGT%d;", target);
    if (cat_send(cmd)) trace("AGC", names[target], -1);
}

// SAUBerry9 rigctl.c (OE9SAU 14.12.2026) rounds RA in both directions.
// Match lround using integer arithmetic, independent of CPU architecture.
static int rf_db_to_read(int db)
{
    return ((db + 12) * 99 + 30) / 60;
}
static int rf_set_to_db(int code)
{
    int n = code * 60 - 12 * 99;
    return (n >= 0 ? n + 49 : n - 49) / 99;
}
static int rf_read_to_db(int code)
{
    return code >= 0 && code <= 99 ? rf_set_to_db(code) : UNKNOWN;
}
static int rf_db_to_set(int db)
{
    return db >= -12 && db <= 48 ? rf_db_to_read(db) : UNKNOWN;
}
static void toggle_rf_gain(void)
{
    Gain *g = &gains[2];
    pthread_mutex_lock(&lock);
    g->revision++;
    g->quiet_until = LLONG_MAX;
    pthread_mutex_unlock(&lock);

    int current, result = UNKNOWN;
    if (read_gain(g, &current)) {
        result = current;
        rf_readback = current;
        int db = rf_read_to_db(current);
        if (db == UNKNOWN) {
            // Unexpected readback: do not infer a gain or send a set.
            trace("RF", "Unbekannter RA-Wert; keine Änderung", -1);
        } else {
            int restoring = rf_restore_db != UNKNOWN && db == rf_reduced_db;
            int target_db = restoring ? rf_restore_db : db - RF_REDUCTION_DB;
            if (target_db < -12) target_db = -12;
            if (target_db == db) {
                rf_restore_db = rf_reduced_db = UNKNOWN;
                trace("RF", "Bereits minimal; kein Restore gespeichert", -1);
            } else {
                int code = rf_db_to_set(target_db);
                char cmd[32];
                if (code != UNKNOWN) {
                    snprintf(cmd, sizeof cmd, "RA%02d;", code);
                    if (cat_send(cmd)) {
                        rf_restore_db = restoring ? UNKNOWN : db;
                        rf_reduced_db = restoring ? UNKNOWN : target_db;
                        result = rf_db_to_read(target_db);
                        rf_readback = result;
                        char msg[64];
                        snprintf(msg, sizeof msg, "%s: %d -> %d dB",
                                 restoring ? "RESTORE" : "REDUCE", db, target_db);
                        trace("RF", msg, -1);
                    } else result = UNKNOWN;
                }
            }
        }
    }

    pthread_mutex_lock(&lock);
    g->value = result;
    g->quiet_until = now_ms() + (mode == ON_DEMAND ? 500 : 120);
    pthread_mutex_unlock(&lock);
}

static void dispatch(char *s)
{
    trace(*s == 'K' ? "KEY" : "ENC", s, -1);
    if (*s == 'K') {
        int key = atoi(s + 2);
        if (key == 17) toggle_af_mute();
        else if (key == 18) cycle_agc();
        else if (key == 19) toggle_rf_gain();
        else if (key == 20) cat_send("ZZRC;");
        else push_button_handler(key);
        return;
    }
    int d = s[2] == 'L' ? 1 : -1;
    switch (s[1]) {
    case 'A':
        // ANDROMEDA VFO events use the active receiver and Encoder Divisor.
        cat_send(d > 0 ? "ZZZD01;" : "ZZZU01;");
        break;
    case 'B':
        // Relative in the radio: no stale cached target after a mouse change.
        // Turning the knob takes over manual volume control, as before.
        // Do not subsequently restore a pre-mute level over the new setting.
        af_restore = UNKNOWN;
        if (legacy_af) adjust(&gains[0], d);
        else cat_send(d > 0 ? "ZZAXU;" : "ZZAXD;");
        break;
    case 'C': adjust(&gains[1], d); break;
    case 'D':
        // Manual turning cancels the saved RF-gain restore.
        rf_restore_db = rf_reduced_db = UNKNOWN;
        adjust(&gains[2], d);
        break;
    case 'E': cat_send(d > 0 ? "ZZRU;" : "ZZRD;"); break;
    }
}

int main(int argc, char **argv)
{
    int opt;
    while ((opt = getopt(argc, argv, "dnvsl")) != -1) {
        if (opt == 'd') debug = 1;
        else if (opt == 'n') mode = START_ONLY;
        else if (opt == 's') mode = PERIODIC;
        else if (opt == 'l') use_legacy_af();
        else if (opt == 'v') {
            puts("rbc_comm Version " VERSION " by " AUTHOR " (" RELEASE_DATE ")");
            return 0;
        } else return 2;
    }
    if (argc - optind > 1) {
        fprintf(stderr, "Aufruf: %s [-d] [-n|-s] [-l] [-v] [Gerät]\n", argv[0]);
        return 2;
    }
    serial = open(optind < argc ? argv[optind] : "/dev/ttyACM0", O_RDWR | O_NOCTTY);
    struct termios t;
    if (serial < 0 || tcgetattr(serial, &t)) {
        perror("Serielle Schnittstelle");
        return 1;
    }
    cfmakeraw(&t);
    t.c_cflag |= CLOCAL | CREAD;
    t.c_cflag &= ~(CRTSCTS | CSTOPB);
    t.c_cc[VMIN] = 1;
    t.c_cc[VTIME] = 0;
    if (cfsetspeed(&t, B115200) || tcsetattr(serial, TCSANOW, &t) || pipe(events)) {
        perror("Initialisierung");
        return 1;
    }
    pthread_t reader;
    int err = pthread_create(&reader, NULL, capture, NULL);
    if (err) {
        fprintf(stderr, "%s\n", strerror(err));
        return 1;
    }
    splash_screen();
    for (int i = 0; i < 3; i++) {
        Gain *g = &gains[i];
        int v;
        if (read_gain(g, &v)) {
            g->value = v;
            printf("%s: %d\n", g->name, v);
        } else printf("%s: nicht verfügbar\n", g->name);
    }
    fflush(stdout);
    rf_readback = gains[2].value;
    if (mode == PERIODIC) {
        pthread_t worker;
        err = pthread_create(&worker, NULL, monitor, NULL);
        if (err) fprintf(stderr, "SYNC: %s\n", strerror(err));
        else pthread_detach(worker);
    }
    char frame[5] = {0};
    size_t used = 0;
    for (;;) {
        ssize_t n = read(events[0], frame + used, 4 - used);
        if (n < 0 && errno == EINTR) continue;
        if (n <= 0) break;
        used += n;
        if (used == 4) {
            dispatch(frame);
            used = 0;
        }
    }
    fprintf(stderr, "Eingabe beendet. Controller prüfen.\n");
    close(events[0]);
    close(serial);
    if (sock >= 0) close(sock);
    return 1;
}
