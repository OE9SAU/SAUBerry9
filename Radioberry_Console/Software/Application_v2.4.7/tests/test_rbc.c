#define main rbc_application_main
#include "../rbc_comm.c"
#undef main
#include <assert.h>

static void expect(int fd, const char *want)
{
    char got[64];
    size_t n = 0, len = strlen(want);
    while(n < len) {
        struct pollfd p = {fd, POLLIN, 0};
        assert(poll(&p, 1, 1000) == 1);
        ssize_t count = read(fd, got + n, len - n);
        assert(count > 0);
        n += (size_t)count;
    }
    got[n] = '\0';
    if (strcmp(got, want)) fprintf(stderr, "SOLL: %s | IST: %s\n", want, got);
    assert(!strcmp(got, want));
}
static void no_more(int fd)
{
    struct pollfd p = {fd, POLLIN, 0};
    assert(poll(&p, 1, 5) == 0);
}
static void press(int fd, const char *reply, const char *expected)
{
    assert(write(fd, reply, strlen(reply)) == (ssize_t)strlen(reply));
    char key[] = "KM17";
    dispatch(key);
    expect(fd, expected);
    no_more(fd);
}

static void key_reply(int fd, const char *key, const char *reply, const char *want)
{
    char input[5];
    snprintf(input, sizeof input, "%s", key);
    assert(write(fd, reply, strlen(reply)) == (ssize_t)strlen(reply));
    dispatch(input);
    expect(fd, want);
    no_more(fd);
}

static void test_new_pushes(int fd)
{
    // Full 61-level round trip, including negative values and zero.
    for (int db = -12; db <= 48; ++db) {
        assert(rf_read_to_db(rf_db_to_read(db)) == db);
        assert(rf_set_to_db(rf_db_to_set(db)) == db);
    }
    // Every AGC transition, including FAST -> OFF and OFF -> LONG.
    for (int n = 0; n < 2; ++n) {
        const char *agc_input[] = {"ZZGT0;", "ZZGT1;", "ZZGT2;", "ZZGT3;", "ZZGT4;", "ZZGT9;", "ZZGT-1;"};
        const char *agc_output[] = {"ZZGT;ZZGT1;", "ZZGT;ZZGT2;", "ZZGT;ZZGT3;", "ZZGT;ZZGT4;", "ZZGT;ZZGT0;", "ZZGT;", "ZZGT;"};
        for (size_t i = 0; i < sizeof agc_input / sizeof agc_input[0]; ++i)
            key_reply(fd, "KM18", agc_input[i], agc_output[i]);
    }
    puts("PASS: KM18 all five AGC modes, wrap FAST -> OFF, invalid values, repeat");
    char rit[] = "KM20";
    dispatch(rit);
    expect(fd, "ZZRC;");
    no_more(fd);

    // From +20 dB, reduce to +8 dB, restore exactly +20 dB.
    key_reply(fd, "KM19", "RA5300;", "RA;RA33;");
    assert(rf_restore_db == 20 && rf_reduced_db == 8);
    key_reply(fd, "KM19", "RA3300;", "RA;RA53;");
    assert(rf_restore_db == UNKNOWN && rf_reduced_db == UNKNOWN);

    // At -12 dB, do not increase gain or invent a restore value.
    key_reply(fd, "KM19", "RA0000;", "RA;");
    assert(rf_restore_db == UNKNOWN);
    // At -5 dB, clamp to -12, then restore exactly -5 dB.
    char cmd[64], reply[16];
    snprintf(reply, sizeof reply, "RA%02d00;", rf_db_to_read(-5));
    key_reply(fd, "KM19", reply, "RA;RA00;");
    assert(rf_restore_db == -5);
    snprintf(cmd, sizeof cmd, "RA;RA%02d;", rf_db_to_set(-5));
    key_reply(fd, "KM19", "RA0000;", cmd);
    assert(rf_restore_db == UNKNOWN);

    // If GUI changes gain while reduced, store the new actual setting.
    key_reply(fd, "KM19", "RA5300;", "RA;RA33;");
    snprintf(reply, sizeof reply, "RA%02d00;", rf_db_to_read(18));
    snprintf(cmd, sizeof cmd, "RA;RA%02d;", rf_db_to_set(6));
    key_reply(fd, "KM19", reply, cmd);
    assert(rf_restore_db == 18 && rf_reduced_db == 6);

    // Turning the encoder takes over instead of retaining a stale restore.
    mode = START_ONLY;
    int expected = gains[2].value - 1;
    char rf[] = "EDRI";
    dispatch(rf);
    snprintf(cmd, sizeof cmd, "RA%02d;", expected);
    expect(fd, cmd);
    assert(rf_restore_db == UNKNOWN && rf_reduced_db == UNKNOWN);

    // Every two-digit RA value is valid in SAUBerry9.
    for (int code = 0; code <= 99; ++code)
        assert(rf_read_to_db(code) >= -12 && rf_read_to_db(code) <= 48);
    assert(rf_read_to_db(-1) == UNKNOWN && rf_read_to_db(100) == UNKNOWN);
    // Exact reproduction of the hardware-reported RA25 case.
    key_reply(fd, "KM19", "RA2500;", "RA;RA05;");
    assert(rf_restore_db == 3 && rf_reduced_db == -9);
    key_reply(fd, "KM19", "RA0500;", "RA;RA25;");
    assert(rf_restore_db == UNKNOWN && rf_reduced_db == UNKNOWN);
    key_reply(fd, "KM19", "RA0200;", "RA;RA00;");
    key_reply(fd, "KM19", "RA0000;", "RA;RA02;");
    puts("PASS: AGC cycle/readback, RIT clear, RF gain reduce/restore, clamp, GUI change, manual override, RA quantization");
}

int main(void)
{
    assert(valid("KM01") && valid("KM10") && valid("KM16") && valid("KM17"));
    assert(valid("KM18") && valid("KM19") && valid("KM20"));
    assert(!valid("KM00") && !valid("KM21") && !valid("KM99"));
    int f[2];
    assert(socketpair(AF_UNIX, SOCK_STREAM, 0, f) == 0);
    sock = f[0];
    assert(gains[0].min == -40 && gains[0].max == 0);
    // Exactly one relative CAT encoder event per Pico event, same direction.
    char vfo_down[] = "EALE", vfo_up[] = "EARI";
    for (int i = 0; i < 4; ++i) {
        dispatch(vfo_down);
        expect(f[1], "ZZZD01;");
        no_more(f[1]);
    }
    for (int i = 0; i < 4; ++i) {
        dispatch(vfo_up);
        expect(f[1], "ZZZU01;");
        no_more(f[1]);
    }
    char rit_up[] = "EELE", rit_down[] = "EERI";
    dispatch(rit_up); expect(f[1], "ZZRU;");
    dispatch(rit_down); expect(f[1], "ZZRD;");
    no_more(f[1]);
    puts("PASS: VFO directions, one relative event per impulse, RIT unchanged");
    char left[] = "EBLE", right[] = "EBRI";
    dispatch(left); expect(f[1], "ZZAXU;");
    dispatch(right); expect(f[1], "ZZAXD;");
    // No unknown level is restored after manually reaching the minimum.
    press(f[1], "ZZAX-40;", "ZZAX;");
    // Read the actual radio setting, not a stale encoder value.
    gains[0].value = -12;
    press(f[1], "ZZAX-24;", "ZZAX;ZZAX-40;");
    assert(af_restore == -24);
    press(f[1], "ZZAX-40;", "ZZAX;ZZAX-24;");
    assert(af_restore == UNKNOWN);
    // Changed via GUI while muted: save the newly reported value.
    press(f[1], "ZZAX-18;", "ZZAX;ZZAX-40;");
    press(f[1], "ZZAX-30;", "ZZAX;ZZAX-40;");
    press(f[1], "ZZAX-40;", "ZZAX;ZZAX-30;");
    // Turn the knob to take over volume manually; no stale restore.
    press(f[1], "ZZAX-20;", "ZZAX;ZZAX-40;");
    dispatch(left); expect(f[1], "ZZAXU;");
    assert(af_restore == UNKNOWN);
    press(f[1], "ZZAX-39;", "ZZAX;ZZAX-40;");
    press(f[1], "ZZAX-40;", "ZZAX;ZZAX-39;");
    // Existing A>B key and other encoder paths are unchanged.
    char ab[] = "KM10", agc[] = "ECLE", rf[] = "EDRI";
    dispatch(ab); expect(f[1], "ZZVS0;");
    mode = START_ONLY;
    gains[1].value = 60; gains[2].value = 15;
    dispatch(agc); expect(f[1], "ZZAR+061;");
    dispatch(rf); expect(f[1], "RA14;");
    test_new_pushes(f[1]);
    // Legacy compatibility, including effect on cached volume.
    use_legacy_af();
    gains[0].value = 50;
    dispatch(left); expect(f[1], "ZZAG051;");
    dispatch(right); expect(f[1], "ZZAG050;");
    press(f[1], "ZZAG060;", "ZZAG;ZZAG000;");
    press(f[1], "ZZAG000;", "ZZAG;ZZAG060;");
    dispatch(left); expect(f[1], "ZZAG061;");
    close(f[0]); close(f[1]);
    // Invalid CAT reply must never cause an unsolicited set command.
    assert(socketpair(AF_UNIX, SOCK_STREAM, 0, f) == 0);
    sock = f[0];
    char key[] = "KM17";
    assert(write(f[1], "?;", 2) == 2);
    dispatch(key);
    expect(f[1], "ZZAG;");
    char c;
    assert(read(f[1], &c, 1) == 0);
    close(f[1]);
    assert(sock == -1);
    puts("PASS: KM17 MUTE/restore, external AF, manual knob, legacy, CAT failure, unchanged KM10/RF/AGC");
    return 0;
}
