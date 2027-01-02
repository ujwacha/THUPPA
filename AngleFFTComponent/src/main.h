#ifndef ANGLE_FFT_COMPONENT_MAIN_H
#define ANGLE_FFT_COMPONENT_MAIN_H

#include <ap_int.h>
#include <hls_stream.h>
#include <hls_x_complex.h>

#include "../../common/thuppa_protocol.h"
#include "../../common/thuppa_config.h"

// Complex 16-bit sample type used by the angle-FFT row buffers.
using cint16 = hls::x_complex<ap_int<16>>;

/* -------------------------------------------------------------------------
 * AngleFFTComponent -- top-level HLS kernel boilerplate.
 *
 * Port groups:
 *   2 x hls::stream<ap_uint<32>>   in_u32_00..01   32-bit input streams
 *   1 x ap_uint<32> *mm                           AXI-MM base pointer
 *   1 x hls::stream<ap_uint<16>>   valid_in        16-bit valid stream:
 *                                                  bit15: 1=DOWN, 0=UP
 *                                                  bits[10:0]: angle FFT index
 *   1 x hls::stream<ap_uint<32>>   request_in      packed request input stream
 *                                                  (layout in common/thuppa_protocol.h)
 *   1 x hls::stream<ap_uint<32>>   response_out    32-bit output stream
 *   8 x hls::stream<ap_uint<128>>  out_fft_00..07  128-bit beats to AIE
 *   8 x hls::stream<ap_uint<128>>  in_fft_00..07   128-bit beats from AIE
 *
 * All streams are AXIS.  The AXI-MM master port is bundled as ``gmem`` and
 * its base address is programmed through the default AXI-Lite ``control``
 * bundle, which also carries ap_start / ap_done / ap_idle.
 *
 * The 8-stage AIE angle FFT group is 128-point (128 channels), with one
 * 128-bit PLIO carrying four cint16 samples per beat:
 *   bits [31:0]   = sample 0 (real [15:0], imag [31:16])
 *   bits [63:32]  = sample 1
 *   bits [95:64]  = sample 2
 *   bits [127:96] = sample 3
 * ---------------------------------------------------------------------- */

constexpr int kAngleFftLen     = thuppa_cfg::kAngleFftLen;
constexpr int kRangeBins       = thuppa_cfg::kNfft; // range-bin index from valid_in
constexpr int kNumAngleFfts    = 8;
constexpr int kCint16PerBeat   = 4;
constexpr int kPlioBits        = 128;
constexpr int kBeatsPerAngle   = kAngleFftLen / kCint16PerBeat; // 8
constexpr int kAngleBufferLen  = kRangeBins * kAngleFftLen;     // 32 x 32 = 1024 cint16

// Request-stream control header written by fft_controller before every
// 128-sample frame, and once per lane to shut the persistent fft workers down.
constexpr unsigned kFftCmdStop  = 0u;
constexpr unsigned kFftCmdFrame = 1u;


// Request words on the 32-bit request_in AXIS port use the packing defined
// in common/thuppa_protocol.h:
//   bit 0: down, bit 1: end, bit 2: mask_or_values,
//   bits [18:3]: index, bits [25:19]: position.
// If mask_or_values is 1, send the whole 128-bit mask; otherwise send five
// complex values centred on position, zero-padded outside [0,127].

// collects the stream in from rangefft and then stores in buffer
// the buffer should have angle fft parts as continious units
// once all 128 are done, end the loop
void collector(hls::stream<ap_uint<32>> &in_u32_00,
	       hls::stream<ap_uint<32>> &in_u32_01,
	       cint16* buffer_up,
	       cint16* buffer_down);



// starts two fft controllers and 8 ffts as datapath
// also creates hls stream variables to connect them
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
		 hls::stream<ap_uint<128>> &in_fft_07
		);

// this is the load balancer for 4 fft accelerators.  It takes up to four
// valid_in work items at a time (last item may be a partial batch before the
// 0xFFFF end marker), streams the four rows concurrently to the four fft tx
// paths, then blocking-drains each lane's 128 angle-FFT outputs back into the
// buffer row and its 4 mask words into mask.
// Once valid_in gives end packet (0xFFFF), it finishes the current batch,
// sends a stop header down each lane, and ends the loop.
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
		    hls::stream<ap_uint<32>> &out3
		   );

// splits the 16-bit valid_in stream into UP/DOWN streams using bit15;
// 0xFFFF is the end signal forwarded to both streams before stopping
void valid_splitter(hls::stream<ap_uint<16>> &valid_in,
		    hls::stream<ap_uint<16>> &valid_up,
		    hls::stream<ap_uint<16>> &valid_down);



// just like range fft ones, same logic but
// fft rx should find the threshhold and then
// make a mask, and send the angle output first, then the mask as well
void fft(hls::stream<ap_uint<128>> &out_fft_00,
	 hls::stream<ap_uint<128>> &in_fft_00,
	 hls::stream<ap_uint<32>> &request_in,
	 hls::stream<ap_uint<32>> &out);

// Persistent frame workers: loop over frames (tx reads a command header,
// then 128 samples per frame) until kFftCmdStop.  frame_cmd carries one token
// per frame (1) and a stop token (0) from fft_tx to fft_rx.
void fft_tx(hls::stream<ap_uint<32>> &request_in,
	    hls::stream<ap_uint<128>> &out_fft_00,
	    hls::stream<ap_uint<1>> &frame_cmd);

void fft_rx(hls::stream<ap_uint<32>> &out,
	    hls::stream<ap_uint<128>> &in_fft_00,
	    hls::stream<ap_uint<1>> &frame_cmd);


// kernel should own the first 4 arguments, after all
// collector and fft controller are done working, the kernel
// goes into communication state, where it recieves requensts
// and sends out responses
void communicator(cint16* buffer_up,
		  cint16* buffer_down,
		  ap_uint<128>* mask_up,
		  ap_uint<128>* mask_down,
		  hls::stream<ap_uint<32>> &request_in,
		  hls::stream<ap_uint<32>> &response_out);

// After the communicator finishes, copy the angle buffers and masks out to
// the AXI-MM memory in order: buffer_up, buffer_down, mask_up, mask_down.
void writeback(ap_uint<32>* mm,
	       cint16* buffer_up,
	       cint16* buffer_down,
	       ap_uint<128>* mask_up,
	       ap_uint<128>* mask_down);


void angle_fft_kernel(hls::stream<ap_uint<32>> &in_u32_00,
                      hls::stream<ap_uint<32>> &in_u32_01,
                      ap_uint<32> *mm,
                      hls::stream<ap_uint<16>> &valid_in,
                      hls::stream<ap_uint<32>> &request_in,
                      hls::stream<ap_uint<32>> &response_out,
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
                      hls::stream<ap_uint<128>> &in_fft_07);

#endif /* ANGLE_FFT_COMPONENT_MAIN_H */
