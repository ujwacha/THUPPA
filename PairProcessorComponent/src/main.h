#ifndef PAIR_PROCESSOR_COMPONENT_MAIN_H
#define PAIR_PROCESSOR_COMPONENT_MAIN_H

#include <ap_int.h>
#include <hls_stream.h>
#include <hls_math.h>

#include "doppler_diagonals.h"
#include "../../common/thuppa_config.h"

/* -------------------------------------------------------------------------
 * PairProcessorComponent -- top-level HLS kernel.
 *
 * Port groups:
 *   3 x hls::stream<ap_uint<32>>   in_u32_00..02   32-bit input streams
 *   1 x hls::stream<ap_uint<16>>   out_u16         16-bit output stream
 *   1 x hls::stream<RequestIn>     request_out     angle-FFT request stream
 *   1 x hls::stream<ap_uint<32>>   response_in     angle-FFT response stream
 *   1 x ap_uint<32> *mm                            AXI-MM base pointer
 *
 * The three 32-bit inputs are the RangeFFT outputs for UP / CW / DOWN.  Each
 * word is one packed cint16 range sample (real [15:0], imag [31:16]) in
 * channel-major order: 128 RX channels x 2048 range bins.  The kernel sums
 * |sample|^2 across the 128 channels to form one linear-power spectrum per
 * segment.
 *
 * All streams are AXIS.  The AXI-MM master port is bundled as ``gmem`` and
 * its base address is programmed through the default AXI-Lite ``control``
 * bundle, which also carries ap_start / ap_done / ap_idle.
 * ---------------------------------------------------------------------- */

// ---------------------------------------------------------------------------
// Shared constants.
// ---------------------------------------------------------------------------
constexpr int kRangeBins  = 2048; // range bins per spectrum / mask bits
constexpr int kChannels   = 128;  // RX channels per spectrum
constexpr int kAngleFftLen = 128; // angle-FFT bins per range bin

// Channel sums of |cint16|^2 need 38 bits (128 * 2^31).  Shift right by 8 so
// the 32-bit powers saturate below 2^30 instead of overflowing.
constexpr int kPowerShift = thuppa_cfg::kPowerShift;

// mask_generator parameters (linear-power branch of processing.m).
constexpr int kHistBins     = thuppa_cfg::kRangeHistBins; // histogram bins
constexpr int kHistSpan     = thuppa_cfg::kRangeHistSpan; // histogram spans 0 .. span*mean
constexpr int kMaskHalfWidth = thuppa_cfg::kRangeMaskHalfWidth; // local-max half width
constexpr unsigned kNoiseFactor = thuppa_cfg::kRangeNoiseFactor; // peak > factor*floor

// Cost combination is done in float using the shared coefficients from
// thuppa_config.cfg / common/thuppa_config.h.  The current configuration keeps
// only the angle cost (1.0 * angle), matching storeback().
constexpr float kCostWAngle    = thuppa_cfg::kCostWAngle;
constexpr float kCostWCorr     = thuppa_cfg::kCostWCorr;
constexpr float kCostWAmp      = thuppa_cfg::kCostWAmp;
constexpr float kCostThreshold = thuppa_cfg::kCostThreshold;

// End-of-stream marker.  Valid range bins are 0..2047, so 0xFFFF is free.
constexpr unsigned kPairEnd = 0xFFFF;

// Maximum number of accepted pairs written to memory by storeback().
constexpr int kMaxStoredPairs = thuppa_cfg::kMaxStoredPairs;

// Request message shared with AngleFFTComponent.  The pair processor sends
// these to request either a whole angle mask or a five-value angle window.
typedef struct {
  ap_uint<1> down; // represents if it wants up chirp or down chirp
  ap_uint<1> end; // if this comes high, stop
  ap_uint<1> mask_or_values; // represents if it wants mask or values
  ap_uint<16> index; // represents which index value, if mask is 1, send the whole mask
  // if the mask is not 1, send 5 values, the centre being the index value
  // if the window exceeds the buffer, 0 pad the output
  ap_uint<7> position; // from 0 to 127
} RequestIn;

// Candidate UP/DOWN range-bin pair.  Range bins are 11 bits, so up == 0xFFFF
// marks the end of a Pair stream.
typedef struct {
  ap_uint<16> up;
  ap_uint<16> down;
} Pair;

// A scored pair.  cost is in [0, 1].
typedef struct {
  Pair p;
  float cost;
} PairCost;

// this has to communicate with AngleFFTComponent to get what it wants
void angle_cost_processor(hls::stream<RequestIn> &request_out,
			  hls::stream<ap_uint<32>> &response_in,
			  hls::stream<Pair> &pair,
			  hls::stream<PairCost> &cost_angle);

void correlation_cost_processor(ap_uint<32>* up_powers,
				ap_uint<32>* down_powers,
				hls::stream<Pair> &pair,
				hls::stream<PairCost> &cost_corr);


void amplitude_cost_processor(ap_uint<32>* up_powers,
			      ap_uint<32>* down_powers,
			      hls::stream<Pair> &pair,
			      hls::stream<PairCost> &cost_amp);

// writes the PairCost back to memory of they are
// above threshhold
// combines the costs first
//
// Memory layout (32-bit words):
//   mm[0]             = number of accepted pairs
//   mm[1 + 2*i]       = pair word, up in [15:0], down in [31:16]
//   mm[2 + 2*i]       = combined cost as IEEE-754 float bits
void storeback(hls::stream<PairCost> &cost_angle,
	       hls::stream<PairCost> &cost_corr,
	       hls::stream<PairCost> &cost_amp,
	       ap_uint<32> *mm);

// takes maksks and gives angle ffts to do
// it walks the bins in ascending order and at each bin emits up then down
//
// Each work item is 0x8000 | index for DOWN and index for UP, with index in
// bits [10:0].  0xFFFF terminates the stream.
void anglefft_chooser(ap_uint<2048> up_mask,
		      ap_uint<2048> down_mask,
		      hls::stream<ap_uint<16>> &out_u16);


// this generates mask, this is probably the hardest function to
// write so we'll do it at the end
void pair_picker(ap_uint<2048> up_mask,
		 ap_uint<2048> down_mask,
		 ap_uint<2048> cw_mask,
		 hls::stream<Pair> &pair_out0,
		 hls::stream<Pair> &pair_out1,
		 hls::stream<Pair> &pair_out2);

// sums |cint16|^2 over the 128 RX channels into per-bin 64-bit totals
void accumulate_power(hls::stream<ap_uint<32>> &in,
                      ap_uint<64> *acc);

// threshhold mask as descrived in matlab
//
// Linear-power histogram noise floor + local-maximum peak detector:
//   1. mean = sum(powers) / 2048
//   2. histogram 200 bins over [0, 100*mean]; floor = centre of the mode bin
//   3. threshold = noise_factor * floor
//   4. keep k when powers[k] > threshold and powers[k] >= every power within
//      +/- half_width bins (window truncated at the array edges).
ap_uint<2048> mask_generator(ap_uint<32>* powers,
			     ap_uint<8> half_width,
			     ap_uint<32> noise_factor);


// Zero-lag cosine similarity of two 5-bin linear-power windows.
//
// The caller passes pointers already offset to the start of each window, so
// powers0[0..4] and powers1[0..4] are compared.  Returns the cosine
// similarity in [0, 1]; a cost processor forms the correlation cost as
// 1.0f - correlation_zero(...).
inline float correlation_zero(ap_uint<32>* powers0,
			      ap_uint<32>* powers1) {
#pragma HLS INLINE
  constexpr int kWindow = 5;
  float dot = 0.0f;
  float n0 = 0.0f;
  float n1 = 0.0f;

  for (int i = 0; i < kWindow; ++i) {
#pragma HLS UNROLL
    float a = (float)powers0[i];
    float b = (float)powers1[i];
    dot += a * b;
    n0 += a * a;
    n1 += b * b;
  }

  float den = hls::sqrt(n0 * n1);
  if (den <= 0.0f)
    return 0.0f;

  float cor = dot / den;
  if (cor < 0.0f)
    cor = 0.0f;
  if (cor > 1.0f)
    cor = 1.0f;
  return cor;
}

// the kernel will handle summing things up and then
// use the mask generator to generate the mask
// and then makes a copy of masks and summed up and down
// and runs pair_picker, anglefft_chooser, storeback
// and all three cost processors in parallell
void pair_processor_kernel(hls::stream<ap_uint<32>> &in_u32_00,
            hls::stream<ap_uint<32>> &in_u32_01,
            hls::stream<ap_uint<32>> &in_u32_02,
            hls::stream<ap_uint<16>> &out_u16,
            hls::stream<RequestIn> &request_out,
            hls::stream<ap_uint<32>> &response_in,
            ap_uint<32> *mm);

#endif /* PAIR_PROCESSOR_COMPONENT_MAIN_H */
