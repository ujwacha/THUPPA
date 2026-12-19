#include "main.h"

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
    ap_uint<32> hdr = request_in.read();
    if (hdr != ap_uint<32>(kFftCmdFrame)) {
      frame_cmd.write(ap_uint<1>(0));
      break;
    }
    frame_cmd.write(ap_uint<1>(1));

    for (int jj = 0; jj < kBeatsPerAngle; jj++) {
      ap_uint<32> unit0 = request_in.read();
      ap_uint<32> unit1 = request_in.read();
      ap_uint<32> unit2 = request_in.read();
      ap_uint<32> unit3 = request_in.read();

      // AIE 128-bit PLIO packs the first cint16 sample in the LOWEST bits:
      // lane0=[31:0], lane1=[63:32], lane2=[95:64], lane3=[127:96].
      // Each 32-bit lane is one cint16: real in [15:0], imag in [31:16].
      ap_uint<128> tosend = 0;
      tosend |= ap_uint<128>(unit0);
      tosend |= ap_uint<128>(unit1) << 32;
      tosend |= ap_uint<128>(unit2) << 64;
      tosend |= ap_uint<128>(unit3) << 96;

      out_fft_00.write(tosend);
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
// angle-FFT output back first (128 x 32-bit words), then compute a 180-bin
// histogram from 0 to 10*mean, threshold every sample individually (no
// 16-sample OR grouping), and emit the 128-bit keep mask as 4 x 32-bit words
// on the output stream.  Runs until frame_cmd says stop (0).
void fft_rx(hls::stream<ap_uint<32>> &out,
            hls::stream<ap_uint<128>> &in_fft_00,
            hls::stream<ap_uint<1>> &frame_cmd) {
  constexpr int kHistBins = 180;
  // 180 bins span [0, 10*mean], so bin = mag * 180 / (10*mean) = mag*18/mean.
  constexpr uint32_t kBinScale = 18u;
  // threshold = 6.9072 * (median_bin + 0.5) * (mean / 18)
  //           = (2*median_bin + 1) * mean * 6.9072 / 36
  // round(6.9072 / 36 * 4096) = 786.
  constexpr uint32_t kThrQ12 = 786u;
  constexpr int kMaskWords = kAngleFftLen / 32; // 4

  cint16 in_data[kAngleFftLen];
  int32_t in_data_mag[kAngleFftLen];
  uint32_t histogram[kHistBins];
  ap_uint<32> mask[kMaskWords];
#pragma HLS ARRAY_PARTITION variable = mask complete

  uint64_t a_mean;
#pragma HLS BIND_OP variable = a_mean op = mul impl = dsp latency = 4
  uint64_t thr_prod;
#pragma HLS BIND_OP variable = thr_prod op = mul impl = dsp latency = 4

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

    // Magnitudes squared and their mean (Q2.30 style average power as Doppler).
    int64_t mean_acc = 0;
    for (int i = 0; i < kAngleFftLen; i++) {
#pragma HLS PIPELINE II = 1
      int32_t re = (int32_t)in_data[i].real();
      int32_t im = (int32_t)in_data[i].imag();

      // widen BEFORE multiply to avoid (-32768)^2 + (-32768)^2 overflow
      int64_t power64 = (int64_t)re * re + (int64_t)im * im;
      int32_t power = (power64 > INT32_MAX) ? INT32_MAX : (int32_t)power64;

      in_data_mag[i] = power;
      mean_acc += power;
    }

    int32_t mean = (int32_t)(mean_acc >> 7); // /128
    uint32_t mean_u = (mean > 0) ? (uint32_t)mean : 1u;

    // scale_q24 = (18 << 24) / mean_u.  Short pipelined restoring division
    // (same structure as the Doppler stage; 18 << 24 has its bits at 28 and 25).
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

    // 180-bin histogram over [0, 10*mean], clamp higher powers to bin 179.
    for (int i = 0; i < kHistBins; i++) {
#pragma HLS PIPELINE II = 1
      histogram[i] = 0;
    }

    for (int i = 0; i < kAngleFftLen; i++) {
#pragma HLS PIPELINE II = 2
      uint64_t bin64 = ((uint64_t)(uint32_t)in_data_mag[i] * scale_q24) >> 24;
      uint32_t bin = (bin64 > (uint32_t)(kHistBins - 1))
                         ? (uint32_t)(kHistBins - 1)
                         : (uint32_t)bin64;
      histogram[bin] += 1;
    }

    // Median bin.
    int sum = 0;
    int median_bin = 0;
    for (int i = 0; i < kHistBins; i++) {
      sum += (int)histogram[i];
      if (sum > kAngleFftLen / 2) {
        median_bin = i;
        break;
      }
    }

    // Threshold (integer fixed point, same recipe as Doppler with 18 bins/mean).
    uint32_t a = (uint32_t)(median_bin * 2 + 1);
    a_mean = (uint64_t)a * mean_u;
    thr_prod = a_mean * kThrQ12;

    uint64_t thr64 = thr_prod >> 12;
    uint32_t threshold =
        (thr64 > 0xFFFFFFFFull) ? 0xFFFFFFFFu : (uint32_t)thr64;

    // Per-sample keep mask: bit i is 1 iff angle bin i exceeds the threshold.
    for (int w = 0; w < kMaskWords; w++) {
#pragma HLS PIPELINE II = 1
      mask[w] = 0;
    }
    for (int i = 0; i < kAngleFftLen; i++) {
#pragma HLS PIPELINE II = 1
      if ((uint32_t)in_data_mag[i] > threshold) {
        mask[i >> 5] |= ap_uint<32>(1) << (i & 31);
      }
    }

    for (int w = 0; w < kMaskWords; w++) {
#pragma HLS PIPELINE II = 1
      out.write(mask[w]);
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
