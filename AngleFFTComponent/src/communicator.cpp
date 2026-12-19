#include "main.h"

/* -------------------------------------------------------------------------
 * communicator: serve host requests from the buffered angle-FFT data/masks.
 *
 * RequestIn fields:
 *   down           0 = UP chirp, 1 = DOWN chirp
 *   end            1 = stop serving requests
 *   mask_or_values 1 = whole 128-bit mask, 0 = 5 values
 *   index          range-bin row in the angle buffer (0..2047)
 *   position       centre angle sample (0..127)
 *
 * Responses on response_out:
 *   mask_or_values == 1:
 *     4 x 32-bit words of mask[index], low word first:
 *       [31:0], [63:32], [95:64], [127:96]
 *   mask_or_values == 0:
 *     5 x 32-bit cint16 words centred on position:
 *       position-2, position-1, position, position+1, position+2
 *     Each word packs real in [15:0], imag in [31:16].  Any sample
 *     outside [0,127] (or an out-of-range index) is returned as 0.
 *
 * An end request stops the loop and does not produce a response.
 * ---------------------------------------------------------------------- */

static inline ap_uint<32> comm_cint16_to_bits(cint16 c) {
  ap_uint<16> re = (ap_uint<16>)(ap_int<16>)c.real();
  ap_uint<16> im = (ap_uint<16>)(ap_int<16>)c.imag();
  return (ap_uint<32>(im) << 16) | ap_uint<32>(re);
}

void communicator(cint16* buffer_up,
                  cint16* buffer_down,
                  ap_uint<128>* mask_up,
                  ap_uint<128>* mask_down,
                  hls::stream<RequestIn> &request_in,
                  hls::stream<ap_uint<32>> &response_out) {
  for (;;) {
    RequestIn req = request_in.read();
    if (req.end != 0)
      break;

    const bool is_down = (req.down != 0);
    cint16* buffer = is_down ? buffer_down : buffer_up;
    ap_uint<128>* mask = is_down ? mask_down : mask_up;
    const unsigned int index = (unsigned int)req.index;

    if (req.mask_or_values != 0) {
      ap_uint<128> m = 0;
      if (index < (unsigned int)kRangeBins)
        m = mask[index];
      response_out.write(ap_uint<32>(m.range(31, 0)));
      response_out.write(ap_uint<32>(m.range(63, 32)));
      response_out.write(ap_uint<32>(m.range(95, 64)));
      response_out.write(ap_uint<32>(m.range(127, 96)));
    } else {
      const int centre = (int)req.position;
      for (int k = -2; k <= 2; k++) {
#pragma HLS PIPELINE        
        const int pos = centre + k;
        ap_uint<32> value = 0;
        if (index < (unsigned int)kRangeBins && pos >= 0 &&
            pos < kAngleFftLen) {
          value = comm_cint16_to_bits(buffer[index * kAngleFftLen + pos]);
        }
        response_out.write(value);
      }
    }
  }
}
