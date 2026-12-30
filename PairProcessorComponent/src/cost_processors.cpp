#include "ap_fixed.h"
#include "hls_math.h"
#include "main.h"

/* -------------------------------------------------------------------------
 * Cost processors and memory writeback.
 * ---------------------------------------------------------------------- */

/* Combine the three float costs and write accepted pairs to memory.
 *
 * All three streams carry the same pairs in the same order, followed by the
 * kPairEnd sentinel.  The streams are read in lockstep.
 *
 * total = kCostWAngle*angle + kCostWCorr*corr + kCostWAmp*amp, and a pair
 * is kept when total <= kCostThreshold.  The coefficients and threshold are
 * shared with the golden model via thuppa_config.cfg.
 *
 * Memory layout (32-bit words):
 *   mm[0]         = number of accepted pairs
 *   mm[1 + 2*i]   = pair word, up in [15:0], down in [31:16]
 *   mm[2 + 2*i]   = combined cost as IEEE-754 float bits
 */
static inline ap_uint<32> float_to_bits(float x) {
  union {
    float f;
    unsigned int u;
  } v;
  v.f = x;
  return (ap_uint<32>)v.u;
}

void storeback(hls::stream<PairCost> &cost_angle,
               hls::stream<PairCost> &cost_corr,
               hls::stream<PairCost> &cost_amp, ap_uint<32> *mm) {
  int n = 0;

  while (true) {
    PairCost a = cost_angle.read();
    PairCost c = cost_corr.read();
    PairCost m = cost_amp.read();

    if (a.p.up == kPairEnd)
      break;

    float total =
        kCostWAngle * a.cost + kCostWCorr * c.cost + kCostWAmp * m.cost;

    if (total <= kCostThreshold && n < kMaxStoredPairs) {
      mm[1 + 2 * n] = ((ap_uint<32>)a.p.down << 16) | (ap_uint<32>)a.p.up;
      mm[2 + 2 * n] = float_to_bits(total);
      n++;
    }
  }

  mm[0] = (ap_uint<32>)n;
}

/* -------------------------------------------------------------------------
 * Angle-cost processor.
 *
 * Queries AngleFFTComponent through request_out / response_in:
 *   1. request the 128-bit angle keep mask for the UP row (p.up) and the
 *      DOWN row (p.down); each mask arrives as 4 x 32-bit words, low first.
 *   2. find matching angle bins: an UP mask bit u and a DOWN mask bit d with
 *      d in {u - 1, u, u + 1} (ang_correlation_five in processing.m).
 *   3. for every matching (u, d) pair, request the 5 angle samples centred
 *      on u (UP row) and on d (DOWN row), square each cint16 sample to
 *      linear power, and compute the 5-bin cosine similarity.
 *   4. angle cost = 1 - max similarity over all matching bin pairs.  If no
 *      angle bins match, the similarity is 0, so the cost is 1.
 *
 * The sentinel pair is forwarded with cost 0, and an end request finishes
 * the AngleFFT communicator.
 * ---------------------------------------------------------------------- */

static inline ap_uint<32> angle_mask_request(bool down, int index) {
  return ap_uint<32>(
      thuppa::pack_request(down, false, true, (uint32_t)index, 0u));
}

static inline ap_uint<32> angle_values_request(bool down, int index,
                                               int position) {
  return ap_uint<32>(thuppa::pack_request(down, false, false, (uint32_t)index,
                                          (uint32_t)position));
}

static inline ap_uint<128>
read_angle_mask_response(hls::stream<ap_uint<32>> &response_in) {
  ap_uint<32> w0 = response_in.read();
  ap_uint<32> w1 = response_in.read();
  ap_uint<32> w2 = response_in.read();
  ap_uint<32> w3 = response_in.read();

  ap_uint<128> mask = 0;
  mask.range(31, 0) = w0;
  mask.range(63, 32) = w1;
  mask.range(95, 64) = w2;
  mask.range(127, 96) = w3;
  return mask;
}

// Unpack a packed cint16 word (real [15:0], imag [31:16]) into linear power.
static inline ap_uint<32> angle_sample_power(ap_uint<32> word) {
  ap_int<16> re16 = (ap_int<16>)word.range(15, 0);
  ap_int<16> im16 = (ap_int<16>)word.range(31, 16);
  ap_int<32> re = (ap_int<32>)re16;
  ap_int<32> im = (ap_int<32>)im16;
  ap_uint<32> re2 = (ap_uint<32>)(re * re);
  ap_uint<32> im2 = (ap_uint<32>)(im * im);
  return re2 + im2;
}

void angle_cost_processor(hls::stream<ap_uint<32>> &request_out,
                          hls::stream<ap_uint<32>> &response_in,
                          hls::stream<Pair> &pair,
                          hls::stream<PairCost> &cost_angle) {
  while (true) {
    Pair p = pair.read();
    PairCost pc;
    pc.p = p;

    if (p.up == kPairEnd) {
      pc.cost = 0.0f;
      cost_angle.write(pc);
      break;
    }

    const int up_index = (int)p.up;
    const int down_index = (int)p.down;

    // 1. Request the angle masks for both range rows.
    request_out.write(angle_mask_request(false, up_index));
    ap_uint<128> up_mask = read_angle_mask_response(response_in);
    request_out.write(angle_mask_request(true, down_index));
    ap_uint<128> down_mask = read_angle_mask_response(response_in);

    // 2-4. Correlate every matched angle-bin pair and keep the maximum.
    float max_cor = 0.0f;

    for (int up_pos = 0; up_pos < kAngleFftLen; ++up_pos) {
      if (!up_mask[up_pos])
        continue;

      int down_lo = (up_pos > 0) ? up_pos - 1 : 0;
      int down_hi = (up_pos + 1 < kAngleFftLen) ? up_pos + 1 : kAngleFftLen - 1;

      bool to_corr = false;
      for (int down_pos = down_lo; down_pos <= down_hi; ++down_pos) {
#pragma HLS UNROLL
        if (down_mask[down_pos])
          to_corr = true;
      }
      if (!to_corr)
        continue;

      // Request the 5 angle samples centred on the UP peak once.
      request_out.write(angle_values_request(false, up_index, up_pos));
      ap_uint<32> up_window[5];
      for (int k = 0; k < 5; ++k) {
#pragma HLS PIPELINE II = 1
        up_window[k] = angle_sample_power(response_in.read());
      }

      // Correlate against every matching DOWN neighbour in {up-1, up, up+1}.
      for (int down_pos = down_lo; down_pos <= down_hi; ++down_pos) {
#pragma HLS UNROLL
        if (!down_mask[down_pos])
          continue;

        request_out.write(angle_values_request(true, down_index, down_pos));
        ap_uint<32> down_window[5];
        for (int k = 0; k < 5; ++k) {
#pragma HLS PIPELINE II = 1
          down_window[k] = angle_sample_power(response_in.read());
        }

        float cor = correlation_zero(up_window, down_window);
        if (cor > max_cor)
          max_cor = cor;
      }
    }

    pc.cost = 1.0f - max_cor;
    cost_angle.write(pc);
  }

  // Stop the AngleFFT communicator (it sends no reply for an end request).
  request_out.write(
      ap_uint<32>(thuppa::pack_request(false, true, false, 0u, 0u)));
}

inline bool ind_legal(int val) { return (val >= 0) && (val < kRangeBins); };

void correlation_cost_processor(ap_uint<32> *up_powers,
                                ap_uint<32> *down_powers,
                                hls::stream<Pair> &pair,
                                hls::stream<PairCost> &cost_corr) {
  while (true) {
#pragma HLS PIPELINE II = 1
    ap_uint<32> up_corr[5];
    ap_uint<32> down_corr[5];

    Pair p = pair.read();

    PairCost pc;
    pc.p = p;

    if (p.up == kPairEnd) {
      pc.cost = 0.0f;
      cost_corr.write(pc);
      break;
    }

    for (int i = -2; i <= 2; i++) {
#pragma HLS UNROLL
      int ind_up = (int)p.up + i;
      int ind_down = (int)p.down + i;

      up_corr[i + 2] = ind_legal(ind_up) ? up_powers[ind_up] : (ap_uint<32>)0;
      down_corr[i + 2] =
          ind_legal(ind_down) ? down_powers[ind_down] : (ap_uint<32>)0;
    }

    pc.cost = 1.0f - correlation_zero(up_corr, down_corr);
    cost_corr.write(pc);
  }
}

void amplitude_cost_processor(ap_uint<32> *up_powers, ap_uint<32> *down_powers,
                              hls::stream<Pair> &pair,
                              hls::stream<PairCost> &cost_amp) {

  while (true) {
#pragma HLS PIPELINE II = 1
    Pair p = pair.read();

    PairCost pc;
    pc.p = p;

    if (p.up == kPairEnd) {
      pc.cost = 0.0f;
      cost_amp.write(pc);
      break;
    }
    int ind_up = (int)p.up;
    int ind_down = (int)p.down;

    ap_uint<32> up = ind_legal(ind_up) ? up_powers[ind_up] : (ap_uint<32>)0;
    ap_uint<32> down =
        ind_legal(ind_down) ? down_powers[ind_down] : (ap_uint<32>)0;

    // amp_cost = min(1, |pu - pd| / (scale*(pu + pd) + eps)), scale = 1.0.
    float pu = (float)up;
    float pd = (float)down;
    float diff = (pu >= pd) ? (pu - pd) : (pd - pu);
    float denom = pu + pd;
    float a = (denom > 0.0f) ? (diff / denom) : 0.0f;
    if (a > 1.0f)
      a = 1.0f;
    pc.cost = a;
    cost_amp.write(pc);
  }
}
