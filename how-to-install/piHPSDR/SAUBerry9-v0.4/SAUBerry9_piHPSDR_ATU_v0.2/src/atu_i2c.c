/* SAUBerry9 OE9SAU - Linux I2C transport, GPL-2.0-or-later.
 * Based on the tested stand-alone atu_test.c; no PTT or relay commands. */
#include "atu_i2c.h"
#include <errno.h>
#include <linux/i2c.h>
#include <linux/i2c-dev.h>
#include <stdio.h>
#include <string.h>
#include <sys/ioctl.h>
#define FRAME_SIZE ATU_FRAME_SIZE
#define REG_SNAPSHOT 0x11
static uint8_t checksum(const uint8_t *r)
{
    uint8_t sum = 0;
    for (size_t i = 0; i < FRAME_SIZE - 1; ++i)
        sum = (uint8_t)(sum + r[i]);
    return sum;
}

const char *atu_validate(const AtuFrame *frame, uint8_t token)
{
    const uint8_t *r = frame->bytes;
    if (r[0] != 3) return "unerwartete Firmware-Version";
    if (!token || r[0x1e] != token) return "Snapshot-Token falsch";
    if (checksum(r) != r[0x1f]) return "Snapshot-Pruefsumme falsch";
    if (r[1] > 1 || r[2] > 7 || r[5] > 127 ||
        r[6] > 127 || r[7] > 1 || (r[0x0d] & 0xf0))
        return "ungueltige Status-/Messdaten";
    if (r[0x0d] & 2) {
        if ((r[0x18] != 3 && r[0x18] != 6) ||
            r[0x15] > 127 || r[0x16] > 127 || r[0x17] > 1)
            return "ungueltige letzte Matchdaten";
    }
    return NULL;
}

static int xfer(int fd, struct i2c_msg *msgs, unsigned int count)
{
    struct i2c_rdwr_ioctl_data x = { .msgs = msgs, .nmsgs = count };
    int n = ioctl(fd, I2C_RDWR, &x);
    if (n == (int)count) return 0;
    if (n >= 0) errno = EIO;
    return -1;
}

static int write_reg(int fd, uint8_t reg, uint8_t val)
{
    uint8_t data[] = {reg, val};
    struct i2c_msg m = {
        .addr = ATU_ADDR, .flags = 0, .len = sizeof(data), .buf = data
    };
    return xfer(fd, &m, 1);
}

static int read_reg(int fd, uint8_t reg, uint8_t *val)
{
    /* Registeradresse + Repeated START + 1 Byte + NACK/STOP,
       identisch zum erfolgreichen i2ctransfer-Test. */
    struct i2c_msg msgs[2] = {
        { .addr = ATU_ADDR, .flags = 0, .len = 1, .buf = &reg },
        { .addr = ATU_ADDR, .flags = I2C_M_RD, .len = 1, .buf = val }
    };
    return xfer(fd, msgs, 2);
}

/* Never publish a partial frame. Always attempt release, even after errors. */
int atu_snapshot(int fd, uint8_t token, AtuFrame *frame, char *why, size_t cap)
{
    uint8_t *r = frame->bytes;
    int saved = 0;
    int bad_reg = -1;
    const char *stage = "Snapshot einfrieren";
    if (write_reg(fd, REG_SNAPSHOT, token) < 0) {
        saved = errno;
    } else {
        for (size_t i = 0; i < FRAME_SIZE; ++i) {
            if (read_reg(fd, (uint8_t)i, r + i) < 0) {
                saved = errno;
                bad_reg = (int)i;
                stage = "Register lesen";
                break;
            }
        }
    }

    if (write_reg(fd, REG_SNAPSHOT, 0) < 0) {
        int release_error = errno;
        if (saved)
            snprintf(why, cap, "%s (0x%02X): %s; Freigabe: %s",
                     stage, bad_reg < 0 ? REG_SNAPSHOT : bad_reg,
                     strerror(saved), strerror(release_error));
        else
            snprintf(why, cap, "Snapshot freigeben: %s", strerror(release_error));
        return -1;
    }
    if (saved) {
        snprintf(why, cap, "%s (0x%02X): %s",
                 stage, bad_reg < 0 ? REG_SNAPSHOT : bad_reg, strerror(saved));
        return -1;
    }

    const char *invalid = atu_validate(frame, token);
    if (invalid) {
        snprintf(why, cap, "%s", invalid);
        return -1;
    }
    return 0;
}
