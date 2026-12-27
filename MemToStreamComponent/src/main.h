#ifndef MEM_TO_STREAM_COMPONENT_MAIN_H
#define MEM_TO_STREAM_COMPONENT_MAIN_H

#include <ap_int.h>
#include <hls_stream.h>

/* -------------------------------------------------------------------------
 * MemToStreamComponent -- streams a memory block into the 3 RangeFFT inputs.
 *
 * Port groups:
 *   1 x ap_uint<32> *mm                        AXI-MM base pointer
 *   3 x hls::stream<ap_uint<32>>  out_u32_00   32-bit AXIS output (UP chirp)
 *                                 out_u32_01   32-bit AXIS output (CW chirp)
 *                                 out_u32_02   32-bit AXIS output (DOWN chirp)
 *
 * Memory layout (32-bit words):
 *   For every RX channel, all 2048 range bins are stored one bin at a time,
 *   with the three chirp segments interleaved:
 *     mm[0] = UP   bin 0, RX 0
 *     mm[1] = CW   bin 0, RX 0
 *     mm[2] = DOWN bin 0, RX 0
 *     mm[3] = UP   bin 1, RX 0
 *     mm[4] = CW   bin 1, RX 0
 *     mm[5] = DOWN bin 1, RX 0
 *     ...
 *   After all 2048 bins for RX 0, the same pattern repeats for RX 1, ...
 *
 *   Word address = ((rx * 2048) + bin) * 3 + segment
 *   where segment 0 = UP, 1 = CW, 2 = DOWN.
 *
 * Each output stream receives 128 * 2048 = 262144 words (channel-major,
 * bin 0..2047 per RX channel), matching RangeFFTComponent's tx() input
 * order.
 * ---------------------------------------------------------------------- */

constexpr int kMemChannels   = 128;  // RX channels per frame
constexpr int kMemRangeBins  = 2048; // range samples (bins) per channel
constexpr int kMemSegments   = 3;    // UP / CW / DOWN
constexpr int kMemWordsPerRx = kMemRangeBins * kMemSegments; // 6144
constexpr int kMemTotalWords = kMemChannels * kMemWordsPerRx; // 786432

void mem_to_stream_kernel(ap_uint<32> *mm,
            hls::stream<ap_uint<32>> &out_u32_00,
            hls::stream<ap_uint<32>> &out_u32_01,
            hls::stream<ap_uint<32>> &out_u32_02);

#endif /* MEM_TO_STREAM_COMPONENT_MAIN_H */
