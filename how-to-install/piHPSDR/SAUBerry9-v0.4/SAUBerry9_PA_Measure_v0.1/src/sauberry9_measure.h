/* SAUBerry9 OE9SAU - PA bridge test profile v0.1, GPL-3.0-or-later.
 * The existing Radioberry measurement daemon sends 12-bit ADC counts.
 * No I2C access in piHPSDR. Calibration is provisional. */
#ifndef SAUBERRY9_MEASURE_H
#define SAUBERRY9_MEASURE_H

#define SAUBERRY9_POWER_K 0.00002372
#define SAUBERRY9_FWD_ZERO 4.0
#define SAUBERRY9_TEMP_VREF 5.0

typedef struct {
  double fwd;
  double rev;
} SAUBERRY9_POWER;

static inline int sauberry9_measure_enabled(const char *mode, int supported_radio) {
  return supported_radio && mode && mode[0] == '1' && mode[1] == '\0';
}

static inline double sauberry9_detector_watts(unsigned int adc, double zero) {
  const double a = (double)adc - zero;
  return a > 0.0 ? SAUBERRY9_POWER_K * a * a : 0.0;
}

static inline SAUBERRY9_POWER sauberry9_bridge_power(unsigned int protocol_fwd,
                                                    unsigned int protocol_rev) {
  /* PA3GSB measure.c sends AIN0 as FWD, AIN3 as REV.
   * SAUBerry9 board physical connections are AIN0 REV and AIN3 FWD.
   * Do not use the HL2 "swap if rev > fwd" heuristic.
   * Reverse detector calibration is not measured yet: same coefficient,
   * no zero subtraction to avoid underestimating reflected power. */
  SAUBERRY9_POWER p = {
    sauberry9_detector_watts(protocol_rev, SAUBERRY9_FWD_ZERO),
    sauberry9_detector_watts(protocol_fwd, 0.0)
  };
  return p;
}

static inline double sauberry9_temperature_c(unsigned int adc) {
  /* MCP9700; effective ADC reference assumed 5.0 V, verify with DMM. */
  return (SAUBERRY9_TEMP_VREF * (double)adc / 4096.0 - 0.5) / 0.01;
}

#endif
