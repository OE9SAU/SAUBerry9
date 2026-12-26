#include <assert.h>
#include <stdio.h>
#include "sauberry_data_rx_math.h"

static int eq(double a,double b) { return fabs(a-b) < 1e-6; }

int main(void)
{
    const double input = 0.8;
    const double data_gain = pow(10., -6. / 20.);
    float d = sb9_data_sample(input, data_gain, 0);
    for (int af = -40; af <= 0; ++af) {
        const double speaker = input * sb9_af_amplitude(af);
        assert(eq(sb9_data_sample(input, data_gain, 0), d));
        if (af == -40) assert(speaker == 0);
        if (af == 0) assert(eq(speaker, input));
    }
    assert(eq(sb9_af_amplitude(-20), .1));
    assert(eq(d, input * data_gain));
    assert(sb9_data_sample(input, data_gain, 1) == 0);
    assert(sb9_data_sample(3.0, 1.0, 0) == 1.0f);
    assert(sb9_data_sample(-3.0, 1.0, 0) == -1.0f);
    assert(sb9_data_sample(NAN, 1.0, 0) == 0);
    assert(sb9_audio_short(2.0) == 32767);
    assert(sb9_audio_short(-2.0) == -32767);
    sb9_queue q = {0};
    for (size_t i = 0; i < SB9_QUEUE_CAP + 20u; i++)
        sb9_queue_put(&q, (float)i);
    assert(q.count == SB9_QUEUE_CAP);
    for (size_t i = 20u; i < SB9_QUEUE_CAP + 20u; i++)
        assert(eq(sb9_queue_get(&q), (float)i));
    assert(q.count == 0);
    assert(sb9_queue_get(&q) == 0);
    puts("PASS: AF -40..0, MUTE-independent DATA, TX silence, clipping, bounded FIFO");
    return 0;
}
