#include "main.h"

// hamming.h defines a POD struct cint16; keep it in its own namespace so it
// does not collide with the hls::x_complex cint16 alias above.
namespace angle_hamming {
#include "../../common/hamming.h"
}

static inline ap_uint<32> hamming_word(ap_uint<32> word, int16_t coef) {
  // Keep both multiply operands narrow (16x16 signed) so HLS maps each
  // window product to a single DSP slice instead of a 32x32 multiplier.
  ap_int<16> re = (ap_int<16>)word.range(15, 0);
  ap_int<16> im = (ap_int<16>)word.range(31, 16);
  ap_int<16> c = (ap_int<16>)coef;
  int32_t re_prod = (int32_t)(re * c);
  int32_t im_prod = (int32_t)(im * c);
  int16_t re_w = (int16_t)(re_prod >> 15);
  int16_t im_w = (int16_t)(im_prod >> 15);
  return (ap_uint<32>((uint16_t)im_w) << 16) | ap_uint<32>((uint16_t)re_w);
}

// One 128-point angle FFT lane: fft_tx and fft_rx run concurrently in
// DATAFLOW.  Both are persistent loops over frames; frame_cmd carries one
// token per frame from tx to rx plus a final stop token.
void fft(hls::stream<ap_uint<128>> &out_fft_00,
         hls::stream<ap_uint<128>> &in_fft_00,
         hls::stream<ap_uint<32>> &request_in,
         hls::stream<ap_uint<32>> &out) {
#pragma HLS DATAFLOW
  hls::stream<ap_uint<1>> frame_cmd;
#pragma HLS STREAM variable = frame_cmd depth = 8

  fft_tx(request_in, out_fft_00, frame_cmd);
  fft_rx(out, in_fft_00, frame_cmd);
}

// Pack four 32-bit angle samples into one 128-bit beat for the AIE FFT.
// One 128-point angle FFT frame is kBeatsPerAngle (32) beats.  The request
// stream is framed as [command header, 128 sample words] repeated; header
// kFftCmdStop ends the persistent worker.
void fft_tx(hls::stream<ap_uint<32>> &request_in,
            hls::stream<ap_uint<128>> &out_fft_00,
            hls::stream<ap_uint<1>> &frame_cmd) {
  for (;;) {
#pragma HLS PIPELINE off
    ap_uint<32> hdr = request_in.read();
    if (hdr != ap_uint<32>(kFftCmdFrame)) {
      frame_cmd.write(ap_uint<1>(0));
      break;
    }
    frame_cmd.write(ap_uint<1>(1));

    // Stream one cint16 word per cycle.  The beat register shifts in four
    // windowed samples and emits one 128-bit PLIO beat every four words.
    // Keeping this loop rolled (and the outer loop unpipelined) avoids HLS
    // completely unrolling 32 beats and replicating the Hamming multipliers
    // 32x; a single complex multiplier pair is reused for all 128 samples.
    ap_uint<128> beat = 0;
    for (int i = 0; i < kAngleFftLen; i++) {
#pragma HLS PIPELINE II = 1
      ap_uint<32> unit = request_in.read();
      const int16_t coef = angle_hamming::hamming_window_32[i].real;
      const ap_uint<32> win = hamming_word(unit, coef);

      // AIE PLIO packs lane0 in the lowest bits and lane3 in the highest.
      beat = (beat >> 32) | (ap_uint<128>(win) << 96);
      if ((i & (kCint16PerBeat - 1)) == (kCint16PerBeat - 1))
        out_fft_00.write(beat);
    }
  }
}

// Complex 16-bit sample <-> packed 32-bit PLIO word (real low 16, imag high 16).
static inline cint16 bits_to_cint16(ap_uint<32> bits) {
  cint16 c;
  c.real((ap_int<16>)(short)bits.range(15, 0));
  c.imag((ap_int<16>)(short)bits.range(31, 16));
  return c;
}

// Pack one complex sample into the same 32-bit PLIO layout fft_tx expects:
// real in [15:0], imag in [31:16].  Reverse of bits_to_cint16().
static inline ap_uint<32> cint16_to_bits(cint16 c) {
  ap_uint<16> re = (ap_uint<16>)(ap_int<16>)c.real();
  ap_uint<16> im = (ap_uint<16>)(ap_int<16>)c.imag();
  return (ap_uint<32>(im) << 16) | ap_uint<32>(re);
}

// Unpack each 128-bit beat from the AIE FFT, buffer the 128 samples, send the
// angle-FFT output back first (128 x 32-bit words), then threshold every
// sample individually using a linear-power histogram (100 bins over
// 0..4*mean, mode-bin centre noise floor, threshold = 3*floor) and emit the
// 128-bit keep mask as 4 x 32-bit words on the output stream.  Runs until
// frame_cmd says stop (0).
void fft_rx(hls::stream<ap_uint<32>> &out,
            hls::stream<ap_uint<128>> &in_fft_00,
            hls::stream<ap_uint<1>> &frame_cmd) {
  constexpr int kHistBins = thuppa_cfg::kAngleHistBins;
  constexpr int kHistSpan = thuppa_cfg::kAngleHistSpan;
  // kHistSpan*kHistBins/kHistSpan scaling keeps the same bin width when the
  // shared angle histogram parameters change.
  constexpr uint32_t kBinScale = (uint32_t)((thuppa_cfg::kAngleHistBins + thuppa_cfg::kAngleHistSpan - 1) / thuppa_cfg::kAngleHistSpan);
  constexpr uint32_t kNoiseFactor = thuppa_cfg::kAngleNoiseFactor;
  constexpr bool kMaskHalfWidth = thuppa_cfg::kAngleMaskHalfWidth;

  cint16 in_data[kAngleFftLen];
  int32_t in_data_mag[kAngleFftLen];
  // Each sample maps to 0..99, or 127 when it is outside [0, hi] and must
  // not contribute to any histogram bin.  7 bits also makes the histogram
  // counting pass small and completely avoids read-modify-write RAM timing.
  ap_uint<7> bin_of[kAngleFftLen];

  for (;;) {
    ap_uint<1> cmd = frame_cmd.read();
    if (cmd == 0)
      break;

    // Read the 32 beats and keep the 128 input samples buffered.
    for (int jj = 0; jj < kBeatsPerAngle; jj++) {
#pragma HLS PIPELINE II = 1
      ap_uint<128> beat = in_fft_00.read();

      // Unpack in the same lane order used by fft_tx().
      ap_uint<32> unit0 = beat.range(31, 0);
      ap_uint<32> unit1 = beat.range(63, 32);
      ap_uint<32> unit2 = beat.range(95, 64);
      ap_uint<32> unit3 = beat.range(127, 96);

      in_data[jj * 4 + 0] = bits_to_cint16(unit0);
      in_data[jj * 4 + 1] = bits_to_cint16(unit1);
      in_data[jj * 4 + 2] = bits_to_cint16(unit2);
      in_data[jj * 4 + 3] = bits_to_cint16(unit3);
    }

    // Send the 128 angle-FFT output samples back first; the 4 mask words
    // follow after thresholding.
    for (int i = 0; i < kAngleFftLen; i++) {
#pragma HLS PIPELINE II = 1
      out.write(cint16_to_bits(in_data[i]));
    }

    // Squared magnitude (linear power), mean, and 100-bin histogram over
    // [0, 4*mean] (same histogram detector as the range masks).
    uint64_t mean_acc = 0;
    for (int i = 0; i < kAngleFftLen; i++) {
#pragma HLS PIPELINE II = 1
      int32_t re = (int32_t)in_data[i].real();
      int32_t im = (int32_t)in_data[i].imag();

      // widen BEFORE multiply to avoid (-32768)^2 + (-32768)^2 overflow
      int64_t power64 = (int64_t)re * re + (int64_t)im * im;
      int32_t power = (power64 > INT32_MAX) ? INT32_MAX : (int32_t)power64;
      in_data_mag[i] = power;
      mean_acc += (uint64_t)(uint32_t)power;
    }

    const uint64_t mean = mean_acc >> 7; // /128
    const uint64_t hi = mean * (uint64_t)kHistSpan;
    const bool zero_spectrum = (hi == 0);

    uint32_t best_count = 0;
    int best_bin = 0;

    if (!zero_spectrum) {
      const uint32_t mean_u = (uint32_t)mean;

      // scale_q24 = (25 << 24) / mean_u (restoring division, 29 bits).
      uint32_t scale_q24 = 0;
      uint32_t div_rem = 0;
      for (int i = 0; i < 29; i++) {
#pragma HLS PIPELINE II = 2
        uint32_t dividend_bit =
            (i < 5) ? ((kBinScale >> (4 - i)) & 1u) : 0u;
        div_rem = (div_rem << 1) | dividend_bit;
        scale_q24 <<= 1;
        if (div_rem >= mean_u) {
          div_rem -= mean_u;
          scale_q24 |= 1u;
        }
      }

      // Map every sample to its histogram bin once (no scatter/update).
      for (int i = 0; i < kAngleFftLen; i++) {
#pragma HLS PIPELINE II = 2
        const uint64_t p = (uint64_t)(uint32_t)in_data_mag[i];
        uint32_t bin = 127u;
        if (p <= hi) {
          // For p <= hi = kHistSpan * mean,
          // p * floor((kBinScale << 24) / mean) <= kHistSpan * kBinScale
          // << 24 = 100 << 24 < 2^31, so the 32-bit product is exact.
          const uint32_t prod = (uint32_t)p * scale_q24;
          bin = prod >> 24;
          if (bin >= (uint32_t)kHistBins)
            bin = (uint32_t)(kHistBins - 1);
        }
        bin_of[i] = (ap_uint<7>)bin;
      }

      // Gather counts by comparing against each bin.  This replaces the
      // RAM read-modify-write loop (histogram[bin] += 1) whose load -> add
      // -> store path was the critical timing path of fft_rx.
      for (int k = 0; k < kHistBins; k++) {
#pragma HLS PIPELINE off
        uint32_t cnt = 0;
        for (int i = 0; i < kAngleFftLen; i++) {
#pragma HLS PIPELINE II = 1
          if ((int)bin_of[i] == k)
            cnt++;
        }
        if (cnt > best_count) {
          best_count = cnt;
          best_bin = k;
        }
      }
    }

    // Centre of the mode bin: floor(((2*best_bin+1) * hi) / (2*kHistBins)).
    // hi < 2^33 and (2*best_bin+1) < 2^8, so the product fits in 41 bits.
    // Divide by the constant 200 with a narrow restoring divider whose
    // remainder is 9 bits instead of synthesizing a 64x66-bit multiply and
    // wide divider on this path.
    const ap_uint<33> hi33 = (ap_uint<33>)hi;
    const ap_uint<8> factor = (ap_uint<8>)(2 * best_bin + 1);
    ap_uint<41> dividend = factor * hi33;
    ap_uint<9> div_rem9 = 0;
    ap_uint<41> quotient = 0;
    for (int i = 0; i < 41; i++) {
#pragma HLS PIPELINE II = 1
      div_rem9 = (ap_uint<9>)((div_rem9 << 1) | ap_uint<9>(dividend[40]));
      dividend = (ap_uint<41>)(dividend << 1);
      quotient = (ap_uint<41>)(quotient << 1);
      if (div_rem9 >= (ap_uint<9>)(2 * kHistBins)) {
        div_rem9 = (ap_uint<9>)(div_rem9 - (ap_uint<9>)(2 * kHistBins));
        quotient[0] = 1;
      }
    }
    uint64_t floor_p = (uint64_t)quotient;
    if (best_count == 0)
      floor_p = hi;
    // A non-empty mode bin at bin 0 can have a centre below 1 LSB after the
    // integer division.  Clamping to 1 keeps threshold >= noise_factor and
    // prevents fixed-point FFT noise (+/-1..2 LSB) from becoming peaks when
    // floor_p would otherwise truncate to zero.
    if (floor_p == 0)
      floor_p = 1;

    // threshold = noise_factor * floor; keep peaks strictly above it.
    // When kMaskHalfWidth is true, a peak must also be >= its immediate
    // neighbours (edges skipped).  Build the mask in 32-bit words with a
    // right-shifting register and emit each word as it completes (the 128
    // angle samples were already sent above).  This mirrors PairProcessor's
    // mask_generator and avoids a runtime-indexed wide mask array update.
    const uint64_t threshold = (uint64_t)kNoiseFactor * floor_p;
    ap_uint<32> cur_word = 0;
    for (int i = 0; i < kAngleFftLen; i++) {
#pragma HLS PIPELINE II = 1
      const uint64_t p = (uint64_t)(uint32_t)in_data_mag[i];

      bool keep = false;
      if (!zero_spectrum && p > threshold) {
        bool is_peak = true;
        if (kMaskHalfWidth) {
          if (i > 0 &&
              p < (uint64_t)(uint32_t)in_data_mag[i - 1])
            is_peak = false;
          if (i + 1 < kAngleFftLen &&
              p < (uint64_t)(uint32_t)in_data_mag[i + 1])
            is_peak = false;
        }
        keep = is_peak;
      }

      cur_word >>= 1;
      cur_word[31] = keep;
      if ((i & 31) == 31)
        out.write(cur_word);
    }
  }
}

// Drain one completed frame from a lane: the 128 angle-FFT output words go
// into buffer[idx*128 .. idx*128+127], then the 4 mask words into mask[idx].
static inline void controller_store_frame(hls::stream<ap_uint<32>> &out,
                                          cint16* buffer,
                                          ap_uint<128>* mask,
                                          int idx) {
  for (int w = 0; w < kAngleFftLen; w++) {
#pragma HLS PIPELINE II = 1
    ap_uint<32> word = out.read();
    buffer[idx * kAngleFftLen + w] = bits_to_cint16(word);
  }
  ap_uint<32> w0 = out.read();
  ap_uint<32> w1 = out.read();
  ap_uint<32> w2 = out.read();
  ap_uint<32> w3 = out.read();
  ap_uint<128> m = 0;
  m.range(31, 0) = w0;
  m.range(63, 32) = w1;
  m.range(95, 64) = w2;
  m.range(127, 96) = w3;
  mask[idx] = m;
}

/* -------------------------------------------------------------------------
 * fft_controller: load balancer for four angle FFT accelerators.
 *
 * Work items arrive on valid_in as 16-bit words (bit15 direction, already
 * split per controller; bits [10:0] = range-bin / angle-FFT index) and end
 * with 0xFFFF.
 *
 * Batch loop:
 *   1. Read up to four valid items (a partial batch only happens when the
 *      0xFFFF end marker is reached).
 *   2. Write a frame header to every active lane, then stream all 128
 *      complex samples of each row in lockstep (blocking writes).
 *   3. Blocking-drain lane 0, then lane 1..3: each lane returns 128 angle-FFT
 *      output words (stored back into the buffer row) followed by 4 mask
 *      words (stored into mask[idx]).  All lanes were fed together, so the
 *      other lanes have completed while we wait on the first one.
 *   4. On end marker, send a stop header to all four lanes and return.
 * ---------------------------------------------------------------------- */
void fft_controller(cint16* buffer,
                    ap_uint<128>* mask,
                    hls::stream<ap_uint<16>> &valid_in,
                    hls::stream<ap_uint<32>> &request_in0,
                    hls::stream<ap_uint<32>> &out0,
                    hls::stream<ap_uint<32>> &request_in1,
                    hls::stream<ap_uint<32>> &out1,
                    hls::stream<ap_uint<32>> &request_in2,
                    hls::stream<ap_uint<32>> &out2,
                    hls::stream<ap_uint<32>> &request_in3,
                    hls::stream<ap_uint<32>> &out3) {
  for (;;) {
    int idx[4] = {0, 0, 0, 0};
#pragma HLS ARRAY_PARTITION variable = idx complete
    int n = 0;
    bool end = false;

    // Gather a batch of up to four work items, stopping on 0xFFFF.
    for (int k = 0; k < 4; k++) {
      ap_uint<16> v = valid_in.read();
      if (v == 0xFFFFu) {
        end = true;
        break;
      }
      idx[k] = (int)v.range(10, 0);
      n++;
    }

    if (n > 0) {
      // Tell every active lane that one 128-sample frame follows.
      if (n > 0)
        request_in0.write(ap_uint<32>(kFftCmdFrame));
      if (n > 1)
        request_in1.write(ap_uint<32>(kFftCmdFrame));
      if (n > 2)
        request_in2.write(ap_uint<32>(kFftCmdFrame));
      if (n > 3)
        request_in3.write(ap_uint<32>(kFftCmdFrame));

      // Feed all active lanes in lockstep, one sample per lane per step.
      for (int w = 0; w < kAngleFftLen; w++) {
#pragma HLS PIPELINE II = 1
        if (n > 0)
          request_in0.write(
              cint16_to_bits(buffer[idx[0] * kAngleFftLen + w]));
        if (n > 1)
          request_in1.write(
              cint16_to_bits(buffer[idx[1] * kAngleFftLen + w]));
        if (n > 2)
          request_in2.write(
              cint16_to_bits(buffer[idx[2] * kAngleFftLen + w]));
        if (n > 3)
          request_in3.write(
              cint16_to_bits(buffer[idx[3] * kAngleFftLen + w]));
      }

      // All lanes ran in parallel; blocking drains in lane order: 128 angle
      // output samples back into the buffer row, then the 4 mask words.
      if (n > 0)
        controller_store_frame(out0, buffer, mask, idx[0]);
      if (n > 1)
        controller_store_frame(out1, buffer, mask, idx[1]);
      if (n > 2)
        controller_store_frame(out2, buffer, mask, idx[2]);
      if (n > 3)
        controller_store_frame(out3, buffer, mask, idx[3]);
    }

    if (end) {
      // Retire every persistent fft_tx/fft_rx pair, active or idle.
      request_in0.write(ap_uint<32>(kFftCmdStop));
      request_in1.write(ap_uint<32>(kFftCmdStop));
      request_in2.write(ap_uint<32>(kFftCmdStop));
      request_in3.write(ap_uint<32>(kFftCmdStop));
      break;
    }
  }
}

/* -------------------------------------------------------------------------
 * valid_splitter: route external valid work items to the direction
 * controllers.
 *
 *   bit 15      : 1 = DOWN controller, 0 = UP controller
 *   bits [10:0] : angle FFT index
 *
 * An all-ones word (0xFFFF) is the end signal.  It is forwarded to both
 * controllers so they can retire, then the splitter stops.
 * ---------------------------------------------------------------------- */
void valid_splitter(hls::stream<ap_uint<16>> &valid_in,
                    hls::stream<ap_uint<16>> &valid_up,
                    hls::stream<ap_uint<16>> &valid_down) {
  for (;;) {
#pragma HLS PIPELINE II = 1
    ap_uint<16> v = valid_in.read();
    if (v == 0xFFFFu) {
      valid_up.write(v);
      valid_down.write(v);
      break;
    }
    if (v[15])
      valid_down.write(v);
    else
      valid_up.write(v);
  }
}

/* -------------------------------------------------------------------------
 * fft_manager: angle-FFT datapath.
 *
 * Starts two fft_controllers (one per chirp direction) and eight fft
 * instances (four per controller).  The controller <-> fft handshakes use
 * local 32-bit streams; the eight fft instances connect to the top-level
 * 128-bit AIE PLIO streams out_fft_00..07 / in_fft_00..07.
 * ---------------------------------------------------------------------- */
void fft_manager(cint16* buffer_up,
                 cint16* buffer_down,
                 ap_uint<128>* mask_up,
                 ap_uint<128>* mask_down,
                 hls::stream<ap_uint<16>> &valid_in,
                 hls::stream<ap_uint<128>> &out_fft_00,
                 hls::stream<ap_uint<128>> &out_fft_01,
                 hls::stream<ap_uint<128>> &out_fft_02,
                 hls::stream<ap_uint<128>> &out_fft_03,
                 hls::stream<ap_uint<128>> &out_fft_04,
                 hls::stream<ap_uint<128>> &out_fft_05,
                 hls::stream<ap_uint<128>> &out_fft_06,
                 hls::stream<ap_uint<128>> &out_fft_07,
                 hls::stream<ap_uint<128>> &in_fft_00,
                 hls::stream<ap_uint<128>> &in_fft_01,
                 hls::stream<ap_uint<128>> &in_fft_02,
                 hls::stream<ap_uint<128>> &in_fft_03,
                 hls::stream<ap_uint<128>> &in_fft_04,
                 hls::stream<ap_uint<128>> &in_fft_05,
                 hls::stream<ap_uint<128>> &in_fft_06,
                 hls::stream<ap_uint<128>> &in_fft_07) {
  // Split the external 16-bit valid stream into UP and DOWN work streams.
  hls::stream<ap_uint<16>> valid_up, valid_down;

  // UP controller <-> 4 FFT instances (32-bit request/out handshakes).
  hls::stream<ap_uint<32>> req_up0, out_up0;
  hls::stream<ap_uint<32>> req_up1, out_up1;
  hls::stream<ap_uint<32>> req_up2, out_up2;
  hls::stream<ap_uint<32>> req_up3, out_up3;

  // DOWN controller <-> 4 FFT instances (32-bit request/out handshakes).
  hls::stream<ap_uint<32>> req_dn0, out_dn0;
  hls::stream<ap_uint<32>> req_dn1, out_dn1;
  hls::stream<ap_uint<32>> req_dn2, out_dn2;
  hls::stream<ap_uint<32>> req_dn3, out_dn3;

  // Each worker returns a full 4-word mask at once while the controller is
  // still feeding the other lanes.  The out FIFOs must be able to hold the
  // whole 4-word mask so no fft_rx stalls the feed phase (avoids deadlock
  // with the controller's blocking request writes).  Depth 8 leaves margin.
#pragma HLS STREAM variable = out_up0 depth = 8
#pragma HLS STREAM variable = out_up1 depth = 8
#pragma HLS STREAM variable = out_up2 depth = 8
#pragma HLS STREAM variable = out_up3 depth = 8
#pragma HLS STREAM variable = out_dn0 depth = 8
#pragma HLS STREAM variable = out_dn1 depth = 8
#pragma HLS STREAM variable = out_dn2 depth = 8
#pragma HLS STREAM variable = out_dn3 depth = 8

#pragma HLS DATAFLOW

  valid_splitter(valid_in, valid_up, valid_down);

  fft_controller(buffer_up, mask_up, valid_up,
                 req_up0, out_up0, req_up1, out_up1,
                 req_up2, out_up2, req_up3, out_up3);
  fft_controller(buffer_down, mask_down, valid_down,
                 req_dn0, out_dn0, req_dn1, out_dn1,
                 req_dn2, out_dn2, req_dn3, out_dn3);

  fft(out_fft_00, in_fft_00, req_up0, out_up0);
  fft(out_fft_01, in_fft_01, req_up1, out_up1);
  fft(out_fft_02, in_fft_02, req_up2, out_up2);
  fft(out_fft_03, in_fft_03, req_up3, out_up3);

  fft(out_fft_04, in_fft_04, req_dn0, out_dn0);
  fft(out_fft_05, in_fft_05, req_dn1, out_dn1);
  fft(out_fft_06, in_fft_06, req_dn2, out_dn2);
  fft(out_fft_07, in_fft_07, req_dn3, out_dn3);
}
