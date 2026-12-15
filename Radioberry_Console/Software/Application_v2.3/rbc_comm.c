// Änderungsindex | 14.12.2026 | OE9SAU
// - CAT-Empfang puffern, AGC und RX-Gain über die passenden Befehle abfragen.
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

#define VERSION      "2.3"
#define RELEASE_DATE "14.12.2026"
#define AUTHOR       "OE9SAU"

#define TIMEOUT_MS 100
static int serial, events[2], sock = -1;
static char cat_input[256];
static size_t cat_offset, cat_length;
static long long now_ms(void)
{
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return ts.tv_sec * 1000LL + ts.tv_nsec / 1000000;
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
static int failed(const char *cmd)
{
    fprintf(stderr, "CAT %s: Zeitlimit, Verbindungsfehler oder ungültige Antwort\n", cmd);
    if (sock >= 0) close(sock);
    sock = -1;
    cat_offset = cat_length = 0;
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
            return failed(cmd);
        if (connect(sock, (struct sockaddr *)&addr, sizeof addr) < 0 &&
            (errno != EINPROGRESS || !ready(POLLOUT, until) ||
             getsockopt(sock, SOL_SOCKET, SO_ERROR, &err, &len) || err))
            return failed(cmd);
    }
    size_t left = strlen(cmd);
    const char *p = cmd;
    while (left) {
        if (!ready(POLLOUT, until)) return failed(cmd);
        ssize_t n = send(sock, p, left, MSG_NOSIGNAL);
        if (n < 0 && (errno == EINTR || errno == EAGAIN)) continue;
        if (n <= 0) return failed(cmd);
        left -= n;
        p += n;
    }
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
    size_t used = 0, len = strlen(prefix);
    int is_rf_gain = !strcmp(prefix, "RA");
    while (now_ms() < until) {
        if (cat_offset == cat_length) {
            if (!ready(POLLIN, until)) break;
            ssize_t n = recv(sock, cat_input, sizeof cat_input, 0);
            if (n < 0 && (errno == EINTR || errno == EAGAIN)) continue;
            if (n <= 0) break;
            cat_offset = 0;
            cat_length = (size_t)n;
        }
        char c = cat_input[cat_offset++];
        if (c == '\r' || c == '\n') continue;
        if (c != ';') {
            if (!c || used >= sizeof reply - 1) break;
            reply[used++] = c;
            continue;
        }
        reply[used] = 0;
        size_t reply_length = used;
        used = 0;
        if (!strcmp(reply, "?")) break;
        if (strncmp(reply, prefix, len)) continue;
        if (is_rf_gain) {
            // Rel-2.3 replies RAxxyy, where yy is reserved and always 00.
            if (reply_length != len + 4 ||
                reply[len] < '0' || reply[len] > '9' ||
                reply[len + 1] < '0' || reply[len + 1] > '9' ||
                strcmp(reply + len + 2, "00")) break;
            reply[len + 2] = 0;
        }
        char *end;
        errno = 0;
        long v = strtol(reply + len, &end, 10);
        if (errno || end == reply + len || *end || v < INT_MIN || v > INT_MAX) break;
        *value = (int)v;
        return 1;
    }
    return failed(cmd);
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
    if (s[0] == 'K' && s[1] == 'M' && s[2] >= '0' && s[2] <= '1'
        && s[3] >= '0' && s[3] <= '9')
        return atoi(s + 2) >= 1 && atoi(s + 2) <= 16;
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

static int audio = -1, agc = -1, rx = -1;
static int gain_init(int *gain, const char *query, int offset, int max)
{
    int v;
    if (*gain >= 0) return 1;
    if (!cat_get(query, &v) || v < -offset || v > max - offset) return 0;
    *gain = v + offset;
    return 1;
}

static void adjust(int *gain, int delta, int max, const char *query,
                   int offset, const char *format)
{
    if (!gain_init(gain, query, offset, max)) return;
    int v = *gain + delta;
    if (v < 0) v = 0;
    if (v > max) v = max;
    char cmd[40];
    snprintf(cmd, sizeof cmd, format, v - offset);
    *gain = cat_send(cmd) ? v : -1;
}

static void dispatch(char *s)
{
    if (*s == 'K') {
        push_button_handler(atoi(s + 2));
        return;
    }
    int d = s[2] == 'L' ? 1 : -1;
    switch (s[1]) {
    case 'A': cat_send(d > 0 ? "ZZAE01;" : "ZZAF01;"); break;
    case 'B': adjust(&audio, d, 100, "ZZAG", 0, "ZZAG%03d;"); break;
    case 'C': adjust(&agc, d, 140, "ZZAR", 20, "ZZAR%+04d;"); break;
    case 'D': adjust(&rx, d, 99, "RA", 0, "RA%02d;"); break;
    case 'E': cat_send(d > 0 ? "ZZRU;" : "ZZRD;"); break;
    }
}

int main(int argc, char **argv)
{
    serial = open(argc > 1 ? argv[1] : "/dev/ttyACM0", O_RDWR | O_NOCTTY);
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
    gain_init(&audio, "ZZAG", 0, 100);
    gain_init(&agc, "ZZAR", 20, 140);
    gain_init(&rx, "RA", 0, 99);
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
