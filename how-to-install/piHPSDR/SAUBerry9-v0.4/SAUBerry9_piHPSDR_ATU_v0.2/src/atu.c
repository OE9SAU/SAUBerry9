/* SAUBerry9 OE9SAU - piHPSDR ATU100 v0.3 test integration, GPL-2.0-or-later.
 * Only GTK main context controls radio or popup; I2C runs on one worker.
 * Explicit opt-in; no remote ATU start, no changes to manual TUNE.
 */
#include <gtk/gtk.h>
#include <errno.h>
#include <fcntl.h>
#include <string.h>
#include <unistd.h>
#include "radio.h"
#include "main.h"
#include "band.h"
#include "vfo.h"
#include "ext.h"
#include "atu.h"
#include "atu_i2c.h"
#include "atu_logic.h"
#include "atu_popup.h"

typedef struct {
    AtuFrame frame;
    gint64 stamp;           /* time BEFORE the snapshot, in monotonic ms */
    guint64 sequence;
    unsigned long ok, errors;
    gboolean valid;
} Publication;

static GMutex mutex;
static GThread *worker;
static guint timer;
static gint stopping, owns_tune; /* atomic across existing radio callers */
static Publication shared;
static AtuLogic logic;
static guint64 seen;
static bool automatic;
static long long tx_freq;
static int tx_mode;

static gint64 now_ms(void) { return g_get_monotonic_time()/1000; }

static gpointer poller(gpointer unused) {
    (void)unused;
    int fd = -1;
    uint8_t token = 0;
    while (!g_atomic_int_get(&stopping)) {
        Publication p = {0};
        char why[180];
        p.stamp = now_ms();
        if (fd < 0) fd = open("/dev/i2c-1", O_RDWR | O_CLOEXEC);
        if (fd < 0) {
            g_snprintf(why, sizeof(why), "open /dev/i2c-1: %s", g_strerror(errno));
        } else {
            token = atu_next_token(token);
            p.valid = atu_snapshot(fd, token, &p.frame, why, sizeof(why)) == 0;
            if (p.valid && now_ms()-p.stamp > ATU_FRESH_MS) {
                p.valid = FALSE;
                g_snprintf(why, sizeof(why), "Snapshot zu alt");
            }
        }
        g_mutex_lock(&mutex);
        p.sequence = shared.sequence+1;
        p.ok = shared.ok + !!p.valid;
        p.errors = shared.errors + !p.valid;
        shared = p;
        g_mutex_unlock(&mutex);
        if (!p.valid && (p.errors == 1 || p.errors % 25 == 0))
            g_message("SAUBerry9 ATU: I2C Fehler %lu: %s", p.errors, why);
        /* 150 ms between poll starts, with 10 ms stop checks. */
        while (!g_atomic_int_get(&stopping) && now_ms()-p.stamp < 150)
            g_usleep(10000);
    }
    if (fd >= 0) close(fd);
    return NULL;
}

void atu_note_tune_off(void) { g_atomic_int_set(&owns_tune, 0); }
int atu_has_owned_tune(void) { return g_atomic_int_get(&owns_tune); }

static void release_carrier(void) {
    /* External TUNE-off hook clears ownership; never stop a new manual tone. */
    if (g_atomic_int_compare_and_exchange(&owns_tune, 1, 0) && radio_get_tune()) {
        radio_set_tune(0);
        g_idle_add(ext_vfo_update, NULL);
        g_message("SAUBerry9 ATU: TUNE AUS");
    }
}
static bool legal_radio(void) {
    return can_transmit && transmitter && !tx_out_of_band_allowed && !TxInhibit &&
           !auto_tune_flag && !enable_auto_tune && TransmitAllowed();
}

static gboolean tick(gpointer unused) {
    (void)unused;
    Publication p;
    g_mutex_lock(&mutex);
    p = shared;
    g_mutex_unlock(&mutex);
    gint64 now = now_ms();
    bool fresh = p.sequence != seen && p.valid;
    seen = p.sequence;
    bool previous_active = logic.active;
    AtuResult previous_result = logic.result;
    gint64 previous_end = logic.ended_ms;
    bool owns = atu_has_owned_tune();
    bool available = automatic && legal_radio() && !radio_is_transmitting();
    bool ownership_ok = !automatic ||
        (owns && radio_get_tune() && !radio_get_mox() && !vox && legal_radio() &&
         vfo_get_tx_freq() == tx_freq && vfo_get_tx_mode() == tx_mode);
    AtuInput in = {
        .now_ms=now, .frame=fresh ? &p.frame : NULL, .frame_ms=p.stamp,
        .automatic=automatic, .radio_available=available,
        .ownership_ok=ownership_ok, .cancel=atu_popup_cancelled()
    };
    AtuAction action = atu_step(&logic, &in);
    if (action == AA_START) {
        /* Re-check immediately before TX; use original tune drive settings. */
        if (legal_radio() && !radio_is_transmitting()) {
            tx_freq = vfo_get_tx_freq();
            tx_mode = vfo_get_tx_mode();
            g_atomic_int_set(&owns_tune, 1);
            radio_set_tune(1);
            g_idle_add(ext_vfo_update, NULL);
            if (radio_get_tune() && atu_has_owned_tune()) {
                g_message("SAUBerry9 ATU: TUNE EIN, event=%u", logic.event);
            } else {
                release_carrier();
                logic.active = false;
                logic.result = AR_RADIO_CHANGED;
                logic.ended_ms = now;
            }
        } else {
            logic.active = false;
            logic.result = AR_RADIO_BUSY;
            logic.ended_ms = now;
        }
    } else if (action == AA_STOP) {
        release_carrier();
    }
    if (logic.result != AR_NONE &&
        (logic.result != previous_result || logic.active != previous_active ||
         logic.ended_ms != previous_end || (logic.active && fresh))) {
        atu_popup_update(GTK_WINDOW(top_window), &logic, !automatic, p.ok, p.errors);
        if (!logic.active)
            g_message("SAUBerry9 ATU: Ende, Ergebniscode=%d", logic.result);
    }
    if (!logic.active && logic.result != AR_NONE && now-logic.ended_ms >= ATU_SHOW_MS) {
        atu_popup_hide();
        logic.result = AR_NONE;
    }
    return G_SOURCE_CONTINUE;
}

void atu_start(void) {
    if (worker) return;
    const char *mode = g_getenv("SAUBERRY9_ATU");
    if (!mode || (strcmp(mode,"monitor") && strcmp(mode,"1"))) return;
    if (radio_is_remote) return;
    /* Radioberry local Protocol 1 only in this test build. */
    if (protocol != ORIGINAL_PROTOCOL || !can_transmit || !transmitter) {
        g_message("SAUBerry9 ATU: nur lokales Protocol 1 mit TX");
        return;
    }
    automatic = !strcmp(mode,"1");
    memset(&logic, 0, sizeof(logic));
    memset(&shared, 0, sizeof(shared));
    seen = 0;
    g_atomic_int_set(&stopping, 0);
    g_atomic_int_set(&owns_tune, 0);
    worker = g_thread_new("sauberry9-atu", poller, NULL);
    timer = g_timeout_add_full(G_PRIORITY_DEFAULT, 50, tick, NULL, NULL);
    g_message("SAUBerry9 ATU v0.2: %s, /dev/i2c-1 0x30",
              automatic ? "automatisches TUNE" : "Monitor (keine automatische HF)");
}

void atu_stop(void) {
    /* Stop carrier before waiting for a potentially blocked Linux I2C ioctl. */
    release_carrier();
    if (timer) { g_source_remove(timer); timer = 0; }
    g_atomic_int_set(&stopping, 1);
    if (worker) { g_thread_join(worker); worker = NULL; }
    atu_popup_destroy();
    memset(&logic, 0, sizeof(logic));
}
