#include "sauberry9_measure.h"
#include <assert.h>
#include <math.h>
#include <stdio.h>
#include <stddef.h>

static int near(double actual, double expected, double tolerance) {
  return fabs(actual-expected) < tolerance;
}
int main(void) {
  assert(!sauberry9_measure_enabled(NULL,1));
  assert(!sauberry9_measure_enabled("",1));
  assert(!sauberry9_measure_enabled("0",1));
  assert(!sauberry9_measure_enabled("10",1));
  assert(!sauberry9_measure_enabled("1",0));
  assert(sauberry9_measure_enabled("1",1));
  puts("PASS explicit opt-in and device guard");
  SAUBERRY9_POWER p = sauberry9_bridge_power(16, 3);
  assert(p.fwd == 0.0 && near(p.rev,0.00607232,0.000001));
  p = sauberry9_bridge_power(22,420);
  assert(near(p.fwd,4.10488832,0.00001));
  p = sauberry9_bridge_power(27,570);
  assert(near(p.fwd,7.59884432,0.00001));
  assert(near(p.rev,0.017292,0.00001));
  /* A strong reflection must not be hidden by exchanging channels. */
  p = sauberry9_bridge_power(570,420);
  assert(p.rev > p.fwd);
  puts("PASS 0W, 420 ADC, 570 ADC, correct channel mapping even if REV > FWD");
  assert(near(sauberry9_temperature_c(588),21.7773,0.001));
  assert(near(sauberry9_temperature_c(589),21.8994,0.001));
  puts("PASS MCP9700 provisional 5V reference: ADC 588/589 => 21.8/21.9C");
  puts("ALL TESTS PASSED");
  return 0;
}
