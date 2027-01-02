#include "adf/new_frontend/adf.h"
#include "adf/new_frontend/adf_api_impl.h"
#include "adf/new_frontend/types.h"
#include "adf/window/complexint.h"
#include "fft_ifft_dit_1ch_graph.hpp"
#include "../../common/thuppa_config.h"
#include <adf.h>

using namespace adf;
namespace dsp = xf::dsp::aie::fft::dit_1ch;

// Temporary switch for the angle FFTs.  All angle FFT code stays below, but
// it is excluded from the active graph while the range FFT path is being
// verified (the angle input PLIOs only carry one frame, which deadlocks when
// graph.cpp calls run(2)).  Set to 1 (or pass -DTHUPPA_ENABLE_ANGLE_FFT=1)
// to include the angle FFTs again.
#ifndef THUPPA_ENABLE_ANGLE_FFT
#define THUPPA_ENABLE_ANGLE_FFT 1
#endif

constexpr int kRangeFftLen = thuppa_cfg::kNfft;
constexpr int kAngleFftLen = thuppa_cfg::kAngleFftLen;

class my_graph : public graph {
public:
  // -----------------------------------------------------------------------
  // 3 x 2048-point range FFTs (UP / CW / DOWN), one 128-bit PLIO per FFT.
  // Window API (TP_API=0) uses ping-pong sample buffers in AIE memory.
  // -----------------------------------------------------------------------
  output_plio tempout0;
  input_plio tempin0;

  output_plio tempout1;
  input_plio tempin1;

  output_plio tempout2;
  input_plio tempin2;

  // -----------------------------------------------------------------------
  // 8 x 128-point angle FFTs, each with its own 128-bit input and output.
  // Streaming API (TP_API=1) is used for the sparse angle-FFT traffic.
  // -----------------------------------------------------------------------
#if THUPPA_ENABLE_ANGLE_FFT
  output_plio tempout3;
  input_plio tempin3;

  output_plio tempout4;
  input_plio tempin4;

  output_plio tempout5;
  input_plio tempin5;

  output_plio tempout6;
  input_plio tempin6;

  output_plio tempout7;
  input_plio tempin7;

  output_plio tempout8;
  input_plio tempin8;

  output_plio tempout9;
  input_plio tempin9;

  output_plio tempout10;
  input_plio tempin10;
#endif

  my_graph() {
    // 1. Create PLIOs
    tempout0 = output_plio::create(plio_128_bits, "data/temp_output0.txt");
    tempin0 = input_plio::create(plio_128_bits, "data/temp_input0.txt");

    tempout1 = output_plio::create(plio_128_bits, "data/temp_output1.txt");
    tempin1 = input_plio::create(plio_128_bits, "data/temp_input1.txt");

    tempout2 = output_plio::create(plio_128_bits, "data/temp_output2.txt");
    tempin2 = input_plio::create(plio_128_bits, "data/temp_input2.txt");

#if THUPPA_ENABLE_ANGLE_FFT
    tempout3 = output_plio::create(plio_128_bits, "data/temp_output3.txt");
    tempin3 = input_plio::create(plio_128_bits, "data/temp_input3.txt");

    tempout4 = output_plio::create(plio_128_bits, "data/temp_output4.txt");
    tempin4 = input_plio::create(plio_128_bits, "data/temp_input4.txt");

    tempout5 = output_plio::create(plio_128_bits, "data/temp_output5.txt");
    tempin5 = input_plio::create(plio_128_bits, "data/temp_input5.txt");

    tempout6 = output_plio::create(plio_128_bits, "data/temp_output6.txt");
    tempin6 = input_plio::create(plio_128_bits, "data/temp_input6.txt");

    tempout7 = output_plio::create(plio_128_bits, "data/temp_output7.txt");
    tempin7 = input_plio::create(plio_128_bits, "data/temp_input7.txt");

    tempout8 = output_plio::create(plio_128_bits, "data/temp_output8.txt");
    tempin8 = input_plio::create(plio_128_bits, "data/temp_input8.txt");

    tempout9 = output_plio::create(plio_128_bits, "data/temp_output9.txt");
    tempin9 = input_plio::create(plio_128_bits, "data/temp_input9.txt");

    tempout10 = output_plio::create(plio_128_bits, "data/temp_output10.txt");
    tempin10 = input_plio::create(plio_128_bits, "data/temp_input10.txt");
#endif

    // 2. 2048-point range FFT graphs, configured for window API (TP_API=0)
    //    so the FFT graph uses ping-pong buffers.  On AIE-ML / VEK280 each
    //    FFT still exposes a single in[0] / out[0] port per direction.
    dsp::fft_ifft_dit_1ch_graph<cint16, // TT_DATA
                                cint16, // TT_TWIDDLE
                                kRangeFftLen,   // TP_POINT_SIZE
                                1,      // TP_FFT_NIFFT
                                11,     // TP_SHIFT
                                1,      // TP_CASC_LEN
                                0,      // TP_DYN_PT_SIZE
                                kRangeFftLen,   // TP_WINDOW_VSIZE
                                0,      // TP_API: 0 = window (ping-pong buffer)
                                0       // TP_PARALLEL_POWER: 0 = single FFT
                                >
        fft_inst_range0;

    dsp::fft_ifft_dit_1ch_graph<cint16, // TT_DATA
                                cint16, // TT_TWIDDLE
                                kRangeFftLen,   // TP_POINT_SIZE
                                1,      // TP_FFT_NIFFT
                                11,     // TP_SHIFT
                                1,      // TP_CASC_LEN
                                0,      // TP_DYN_PT_SIZE
                                kRangeFftLen,   // TP_WINDOW_VSIZE
                                0,      // TP_API: 0 = window (ping-pong buffer)
                                0       // TP_PARALLEL_POWER: 0 = single FFT
                                >
        fft_inst_range1;

    dsp::fft_ifft_dit_1ch_graph<cint16, // TT_DATA
                                cint16, // TT_TWIDDLE
                                kRangeFftLen,   // TP_POINT_SIZE
                                1,      // TP_FFT_NIFFT
                                11,     // TP_SHIFT
                                1,      // TP_CASC_LEN
                                0,      // TP_DYN_PT_SIZE
                                kRangeFftLen,   // TP_WINDOW_VSIZE
                                0,      // TP_API: 0 = window (ping-pong buffer)
                                0       // TP_PARALLEL_POWER: 0 = single FFT
                                >
        fft_inst_range2;

    // 3. Eight 128-point angle FFTs (one AIE tile each, TP_SHIFT = 7),
    //    using the streaming API (TP_API=1): angle traffic is sparse/bursty.
#if THUPPA_ENABLE_ANGLE_FFT
    dsp::fft_ifft_dit_1ch_graph<cint16,
                                cint16,
                                kAngleFftLen,    // TP_POINT_SIZE
                                1,      // TP_FFT_NIFFT
                                7,      // TP_SHIFT
                                1,      // TP_CASC_LEN
                                0,      // TP_DYN_PT_SIZE
                                kAngleFftLen,    // TP_WINDOW_VSIZE
                                1,      // TP_API: 1 = streaming (single-buffered)
                                0       // TP_PARALLEL_POWER: 0 = single FFT
                                >
        fft_inst_angle0;

    dsp::fft_ifft_dit_1ch_graph<cint16,
                                cint16,
                                kAngleFftLen,    // TP_POINT_SIZE
                                1,      // TP_FFT_NIFFT
                                7,      // TP_SHIFT
                                1,      // TP_CASC_LEN
                                0,      // TP_DYN_PT_SIZE
                                kAngleFftLen,    // TP_WINDOW_VSIZE
                                1,      // TP_API: 1 = streaming (single-buffered)
                                0       // TP_PARALLEL_POWER: 0 = single FFT
                                >
        fft_inst_angle1;

    dsp::fft_ifft_dit_1ch_graph<cint16,
                                cint16,
                                kAngleFftLen,    // TP_POINT_SIZE
                                1,      // TP_FFT_NIFFT
                                7,      // TP_SHIFT
                                1,      // TP_CASC_LEN
                                0,      // TP_DYN_PT_SIZE
                                kAngleFftLen,    // TP_WINDOW_VSIZE
                                1,      // TP_API: 1 = streaming (single-buffered)
                                0       // TP_PARALLEL_POWER: 0 = single FFT
                                >
        fft_inst_angle2;

    dsp::fft_ifft_dit_1ch_graph<cint16,
                                cint16,
                                kAngleFftLen,    // TP_POINT_SIZE
                                1,      // TP_FFT_NIFFT
                                7,      // TP_SHIFT
                                1,      // TP_CASC_LEN
                                0,      // TP_DYN_PT_SIZE
                                kAngleFftLen,    // TP_WINDOW_VSIZE
                                1,      // TP_API: 1 = streaming (single-buffered)
                                0       // TP_PARALLEL_POWER: 0 = single FFT
                                >
        fft_inst_angle3;

    dsp::fft_ifft_dit_1ch_graph<cint16,
                                cint16,
                                kAngleFftLen,    // TP_POINT_SIZE
                                1,      // TP_FFT_NIFFT
                                7,      // TP_SHIFT
                                1,      // TP_CASC_LEN
                                0,      // TP_DYN_PT_SIZE
                                kAngleFftLen,    // TP_WINDOW_VSIZE
                                1,      // TP_API: 1 = streaming (single-buffered)
                                0       // TP_PARALLEL_POWER: 0 = single FFT
                                >
        fft_inst_angle4;

    dsp::fft_ifft_dit_1ch_graph<cint16,
                                cint16,
                                kAngleFftLen,    // TP_POINT_SIZE
                                1,      // TP_FFT_NIFFT
                                7,      // TP_SHIFT
                                1,      // TP_CASC_LEN
                                0,      // TP_DYN_PT_SIZE
                                kAngleFftLen,    // TP_WINDOW_VSIZE
                                1,      // TP_API: 1 = streaming (single-buffered)
                                0       // TP_PARALLEL_POWER: 0 = single FFT
                                >
        fft_inst_angle5;

    dsp::fft_ifft_dit_1ch_graph<cint16,
                                cint16,
                                kAngleFftLen,    // TP_POINT_SIZE
                                1,      // TP_FFT_NIFFT
                                7,      // TP_SHIFT
                                1,      // TP_CASC_LEN
                                0,      // TP_DYN_PT_SIZE
                                kAngleFftLen,    // TP_WINDOW_VSIZE
                                1,      // TP_API: 1 = streaming (single-buffered)
                                0       // TP_PARALLEL_POWER: 0 = single FFT
                                >
        fft_inst_angle6;

    dsp::fft_ifft_dit_1ch_graph<cint16,
                                cint16,
                                kAngleFftLen,    // TP_POINT_SIZE
                                1,      // TP_FFT_NIFFT
                                7,      // TP_SHIFT
                                1,      // TP_CASC_LEN
                                0,      // TP_DYN_PT_SIZE
                                kAngleFftLen,    // TP_WINDOW_VSIZE
                                1,      // TP_API: 1 = streaming (single-buffered)
                                0       // TP_PARALLEL_POWER: 0 = single FFT
                                >
        fft_inst_angle7;
#endif

    // 4. Connections
    connect<>(tempin0.out[0], fft_inst_range0.in[0]);
    connect<>(fft_inst_range0.out[0], tempout0.in[0]);

    connect<>(tempin1.out[0], fft_inst_range1.in[0]);
    connect<>(fft_inst_range1.out[0], tempout1.in[0]);

    connect<>(tempin2.out[0], fft_inst_range2.in[0]);
    connect<>(fft_inst_range2.out[0], tempout2.in[0]);

#if THUPPA_ENABLE_ANGLE_FFT
    connect<>(tempin3.out[0], fft_inst_angle0.in[0]);
    connect<>(fft_inst_angle0.out[0], tempout3.in[0]);

    connect<>(tempin4.out[0], fft_inst_angle1.in[0]);
    connect<>(fft_inst_angle1.out[0], tempout4.in[0]);

    connect<>(tempin5.out[0], fft_inst_angle2.in[0]);
    connect<>(fft_inst_angle2.out[0], tempout5.in[0]);

    connect<>(tempin6.out[0], fft_inst_angle3.in[0]);
    connect<>(fft_inst_angle3.out[0], tempout6.in[0]);

    connect<>(tempin7.out[0], fft_inst_angle4.in[0]);
    connect<>(fft_inst_angle4.out[0], tempout7.in[0]);

    connect<>(tempin8.out[0], fft_inst_angle5.in[0]);
    connect<>(fft_inst_angle5.out[0], tempout8.in[0]);

    connect<>(tempin9.out[0], fft_inst_angle6.in[0]);
    connect<>(fft_inst_angle6.out[0], tempout9.in[0]);

    connect<>(tempin10.out[0], fft_inst_angle7.in[0]);
    connect<>(fft_inst_angle7.out[0], tempout10.in[0]);
#endif
  }
};
