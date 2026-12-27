#include "main.h"

/* -------------------------------------------------------------------------
 * Top-level kernel: PairProcessorComponent.
 *
 * Interface summary:
 *   3 x 32-bit AXIS inputs          in_u32_00 .. in_u32_02  (UP / CW / DOWN)
 *   1 x 16-bit AXIS output          out_u16                 (angle-FFT work)
 *   1 x RequestIn AXIS output       request_out             (angle-FFT query)
 *   1 x 32-bit AXIS input           response_in             (angle-FFT reply)
 *   1 x AXI-MM master (32-bit)      mm
 *   1 x AXI-Lite control interface  control bundle
 *
 * Stage order:
 *   1. accumulate |cint16|^2 over the 128 RX channels (linear power)
 *   2. mask_generator for UP / CW / DOWN
 *   3. pair pipeline: pair_picker -> cost processors -> storeback, with
 *      anglefft_chooser feeding the AngleFFTComponent work stream.
 * ---------------------------------------------------------------------- */

static void
pair_pipeline(ap_uint<2048> up_mask_pair, ap_uint<2048> down_mask_pair,
              ap_uint<2048> cw_mask_pair, ap_uint<2048> up_mask_angle,
              ap_uint<2048> down_mask_angle, ap_uint<32> *up_powers_corr,
              ap_uint<32> *down_powers_corr, ap_uint<32> *up_powers_amp,
              ap_uint<32> *down_powers_amp, hls::stream<ap_uint<16>> &out_u16,
              hls::stream<RequestIn> &request_out,
              hls::stream<ap_uint<32>> &response_in, ap_uint<32> *mm) {
#pragma HLS DATAFLOW

  hls::stream<Pair> pair_angle;
  hls::stream<Pair> pair_corr;
  hls::stream<Pair> pair_amp;
  hls::stream<PairCost> cost_angle;
  hls::stream<PairCost> cost_corr;
  hls::stream<PairCost> cost_amp;

#pragma HLS STREAM variable = pair_angle depth = 16
#pragma HLS STREAM variable = pair_corr depth = 16
#pragma HLS STREAM variable = pair_amp depth = 16
#pragma HLS STREAM variable = cost_angle depth = 16
#pragma HLS STREAM variable = cost_corr depth = 16
#pragma HLS STREAM variable = cost_amp depth = 16

  pair_picker(up_mask_pair, down_mask_pair, cw_mask_pair, pair_angle, pair_corr,
              pair_amp);

  anglefft_chooser(up_mask_angle, down_mask_angle, out_u16);

  angle_cost_processor(request_out, response_in, pair_angle, cost_angle);

  correlation_cost_processor(up_powers_corr, down_powers_corr, pair_corr,
                             cost_corr);

  amplitude_cost_processor(up_powers_amp, down_powers_amp, pair_amp, cost_amp);

  storeback(cost_angle, cost_corr, cost_amp, mm);
}

void pair_processor_kernel(hls::stream<ap_uint<32>> &in_u32_00,
            hls::stream<ap_uint<32>> &in_u32_01,
            hls::stream<ap_uint<32>> &in_u32_02,
            hls::stream<ap_uint<16>> &out_u16,
            hls::stream<RequestIn> &request_out,
            hls::stream<ap_uint<32>> &response_in, ap_uint<32> *mm) {

  /* --- AXI-MM master for the 32-bit memory-mapped buffer ------------- */
#pragma HLS INTERFACE m_axi port = mm offset = slave bundle = gmem depth = 32
#pragma HLS INTERFACE s_axilite port = mm bundle = control

  /* --- 32-bit AXIS input streams -------------------------------------- */
#pragma HLS INTERFACE axis port = in_u32_00
#pragma HLS INTERFACE axis port = in_u32_01
#pragma HLS INTERFACE axis port = in_u32_02

  /* --- 16-bit AXIS output stream -------------------------------------- */
#pragma HLS INTERFACE axis port = out_u16

  /* --- Angle-FFT request / response streams --------------------------- */
#pragma HLS INTERFACE axis port = request_out
#pragma HLS INTERFACE axis port = response_in

  /* --- AXI-Lite control (ap_start / ap_done / ap_idle) ---------------- */
#pragma HLS INTERFACE s_axilite port = return bundle = control

#pragma HLS DATAFLOW
  ap_uint<64> up_acc[kRangeBins];
  ap_uint<64> cw_acc[kRangeBins];
  ap_uint<64> down_acc[kRangeBins];
  ap_uint<32> up_powers[kRangeBins];
  ap_uint<32> cw_powers[kRangeBins];
  ap_uint<32> down_powers[kRangeBins];
  // Private copies for the two cost processors so all three stages inside
  // the DATAFLOW region read independent memories and can run in parallel.
  ap_uint<32> up_powers_corr[kRangeBins];
  ap_uint<32> down_powers_corr[kRangeBins];
  ap_uint<32> up_powers_amp[kRangeBins];
  ap_uint<32> down_powers_amp[kRangeBins];

  // ---- 1. Linear-power spectra ----------------------------------------
  accumulate_power(in_u32_00, up_acc);
  accumulate_power(in_u32_01, cw_acc);
  accumulate_power(in_u32_02, down_acc);

  for (int b = 0; b < kRangeBins; ++b) {
#pragma HLS PIPELINE II = 1
    ap_uint<32> up = (ap_uint<32>)(up_acc[b] >> kPowerShift);
    ap_uint<32> down = (ap_uint<32>)(down_acc[b] >> kPowerShift);
    up_powers[b] = up;
    cw_powers[b] = (ap_uint<32>)(cw_acc[b] >> kPowerShift);
    down_powers[b] = down;
    up_powers_corr[b] = up;
    down_powers_corr[b] = down;
    up_powers_amp[b] = up;
    down_powers_amp[b] = down;
  }

  // ---- 2. Peak masks ---------------------------------------------------
  ap_uint<2048> up_mask =
      mask_generator(up_powers, kMaskHalfWidth, kNoiseFactor);
  ap_uint<2048> cw_mask =
      mask_generator(cw_powers, kMaskHalfWidth, kNoiseFactor);
  ap_uint<2048> down_mask =
      mask_generator(down_powers, kMaskHalfWidth, kNoiseFactor);

  // Private mask copies for the two DATAFLOW processes so pair_picker and
  // anglefft_chooser read independent values and can run in parallel.
  ap_uint<2048> up_mask_pair = up_mask;
  ap_uint<2048> down_mask_pair = down_mask;
  ap_uint<2048> cw_mask_pair = cw_mask;
  ap_uint<2048> up_mask_angle = up_mask;
  ap_uint<2048> down_mask_angle = down_mask;

  // ---- 3. Pair pipeline ------------------------------------------------
  pair_pipeline(up_mask_pair, down_mask_pair, cw_mask_pair, up_mask_angle,
                down_mask_angle, up_powers_corr, down_powers_corr,
                up_powers_amp, down_powers_amp, out_u16, request_out,
                response_in, mm);
}
