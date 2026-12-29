#ifndef THUPPA_CONFIG_H
#define THUPPA_CONFIG_H

/* C++ mirror of the root-level thuppa_config.cfg.
 *
 * Keep these constants synchronized with thuppa_config.cfg.  RangeFFT/
 * PairProcessor/AngleFFT HLS sources and the host app include this header so
 * waveform, detector, angle-FFT, and cost/storeback parameters have a single
 * place to document changes. */
namespace thuppa_cfg {

constexpr double kSpeedOfLight = 300000000.0;
constexpr double kLambda       = 1.55e-6;
constexpr double kFsAdcUp      = 1000000000.0;
constexpr double kFsAdcCw      = 500000000.0;
constexpr double kFsAdcDn      = 1000000000.0;
constexpr int    kNfft         = 2048;
constexpr int    kM            = 128;
constexpr double kBandwidth    = 2477050781.25;
constexpr double kTup          = 3.382e-6;
constexpr double kTdown        = 3.382e-6;
constexpr double kTcw          = 5.428e-6;

constexpr int kPowerShift        = 8;
constexpr int kRangeHistBins     = 100;
constexpr int kRangeHistSpan     = 4;
constexpr bool kRangeMaskHalfWidth = false; // bool: enable +/-1 local-max check
constexpr unsigned kRangeNoiseFactor = 10;

constexpr int kAngleFftLen       = 128;
constexpr int kAngleHistBins     = 100;
constexpr int kAngleHistSpan     = 4;
constexpr bool kAngleMaskHalfWidth = true; // bool: enable +/-1 local-max check
constexpr unsigned kAngleNoiseFactor = 25;

constexpr float kCostWAngle     = 1.0f;
constexpr float kCostWCorr      = 0.0f;
constexpr float kCostWAmp       = 0.0f;
constexpr float kCostThreshold  = 0.01f;
constexpr int kMaxStoredPairs   = 2048;

} // namespace thuppa_cfg

#endif /* THUPPA_CONFIG_H */
