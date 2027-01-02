> LaTeX PDF: `docs/THUPPA_REPORT.pdf` (source: `docs/THUPPA_REPORT.tex`)

# THUPPA Pipeline and Test Summary

## 1. Pipeline Overview

THUPPA is a trapezoidal-FMCW LiDAR processing pipeline built around one
waveform cycle per frame: an **UP chirp**, a **CW plateau**, and a **DOWN
chirp**. Each receive frame contains 128 RX channel samples.

The pipeline avoids building a full range-Doppler cube:

1. UP, CW and DOWN 2048-point range FFTs are computed for every RX channel
   in the AI Engine (AIE) array.
2. Programmable logic accumulates channel power, applies histogram-based
   peak masks, and uses CW Doppler information to gate plausible UP/DOWN
   range pairs.
3. Candidate pairs are scored and stored back to DDR; selected range/angle
   queries are sent to the angle subsystem.
4. The AngleFFT component dispatches 128-sample range rows through eight AIE
   angle FFT lanes and builds per-range-bin angle masks.
5. The host app matches the stored pairs, reconstructs `(range, velocity,
   angle)` points using the angle buffers/masks, and writes the point-cloud
   CSV.

Shared waveform, detector, angle and cost parameters are centralized in
`thuppa_config.cfg` and mirrored in `common/thuppa_config.h`.

![THUPPA pipeline architecture](images/pipeline.png)

---

## 2. Kernels and Host Application

| Component | Main function | Inputs / outputs |
|---|---|---|
| **thuppa_source** | Replays raw UP/CW/DOWN ADC data from DDR to PL in lockstep. | AXI-MM DDR buffer → 3 × 32-bit AXIS raw-beat streams. |
| **RangeFFTComponent** | Applies Q15 Hamming window, packs four `cint16` samples into each 128-bit beat, sends streams to AIE range FFTs, unpacks results. | 3 raw streams → 3 AIE PLIO pairs → UP/CW/DOWN range-FFT word streams. CW has one result stream; UP/DOWN are duplicated for PairProcessor and AngleFFT collection. |
| **AIE graph** | Three 2048-point range FFTs and eight angle FFT lanes. | 128-bit PLIO streams; range FFTs use window API, angle FFTs use streaming API. |
| **PairProcessorComponent** | Accumulates linear power over RX channels, generates UP/CW/DOWN histogram masks, selects CW-gated UP/DOWN pairs, scores pairs with angle/correlation/amplitude cost processors, and stores accepted pairs. | Range-FFT streams, AngleFFT request/response stream → `pair_bo` in DDR + angle work units. |
| **AngleFFTComponent** | Collects UP/DOWN rows, schedules angle-FFT batches across lanes, applies Q15 Hamming-128 windowing, computes linear-power angle masks, serves mask/value queries, writes angle buffers and masks. | Range-FFT duplicates + PairProcessor work/requests ↔ 8 AIE angle FFT pairs → `angle_bo` in DDR (`buffer_up`, `buffer_down`, `mask_up`, `mask_down`). |
| **Host app (`app_component/app.cpp`)** | Sorts accepted pairs by cost, greedily matches unique UP/DOWN bins, computes range and velocity, matches UP/DOWN angle peaks, interpolates angle by parabolic fit, and writes CSV. | Hardware mode: `app <xclbin> <input.bin> [output.csv]`. No-HW mode: `app <pair_bo.bin> <angle_bo.bin> [output.csv]`. |

Key DDR layouts are defined in `common/thuppa_protocol.h`:

- `input.bin` / source buffer: 786,432 words (UP, CW, DOWN × 128 channels × 2048 samples).
- `pair_bo`: accepted-pair count followed by 2048 `pair_word, cost` entries.
- `angle_bo`: 540,672 words — two 262,144-word buffers and two 8,192-word mask arrays.

The host file always reconstructs from the hardware pair/angle images. The
no-hardware build (`-DTHUPPA_APP_NO_HW`) exercises the exact same
reconstruction path using component-test outputs.

---

## 3. Verification and Unit Test Plan

Run the complete verification flow with:

```bash
./unit_test.sh
```

![Test flow](images/test_flow.png)

| Step | Test / script | What is verified | Expected output |
|---|---|---|---|
| 1 | `RangeFFTComponent/tb/adc_synth.m` | Deterministic synthetic scene, ADC synthesis, quantized input, golden and true point clouds. | `input.bin`, `golden.bin`, `truth.bin`, `truth.mat`; frame 1 has 360 truth targets and ~358 golden points. |
| 2 | RangeFFT HLS csim | 2048-point Q15 Hamming, little-endian lane packing/unpacking, all three segments, multi-frame framing. | `OVERALL: PASS`; exports AIE inputs `temp_input0..2.txt`. |
| 3 | AIE x86simulator | Three 2048-point range FFTs on the exported frames. | `temp_output0..2.txt` refreshed; spectral verification plots generated. |
| 4 | `pair_golden.m` + `angle_golden.m` | Golden powers, masks, candidate pairs, costs, angle buffers/masks, requests and communicator responses. | Golden files under each component `tb/golden/`. |
| 5 | PairProcessor HLS csim | `accumulate_power`, `mask_generator`, `pair_picker`, `anglefft_chooser`, all cost processors, storeback, supplemental edge cases. | `OVERALL: PASS`; `tb/out/mm_f1.txt` and debug outputs written. |
| 6 | AngleFFT HLS csim | Collector, 8-lane dispatch, Hamming/FFT inputs, writeback buffers (±2 LSB tolerance), bit-exact detector masks on actual AIE outputs, communicator responses. | `OVERALL: PASS`; `tb/out/writeback_f1.bin` written. |
| 7 | `app_component/tb/run_tb.sh` | No-HW integration: pair/angle images → point cloud; independent reconstruction check; unit tests for signed bins, angle interpolation, malformed counts; golden point-cloud comparison within bin-scale tolerances. | `OVERALL: PASS`; `component_points_f1.csv`. |
| 8 | `app_component/tb/plot_golden_vs_app.m` | Three-panel truth / golden / app comparison with matched counts and nearest-neighbour errors. | `golden_vs_app_f1.png`. |

### Example verification outputs

The AIE range-FFT sanity check confirms the expected spectral peaks before
downstream processing:

![Range FFT verification](images/range_fft_verify.png)

The final point-cloud comparison shows range/angle clusters and velocity
colors aligned between truth, golden and app output. For the bundled
frame-1 scene, expect roughly **360 truth points, 358 golden points and
~354 app points**; small count differences are expected at threshold and
matching boundaries.

![Truth vs golden vs app output](images/golden_vs_app_report.png)

Consolidated results are written to `unit_test_out/` (`golden.bin`,
`golden_points.csv`, `app_points_f1.csv`, `golden_vs_app_f1.png`,
`truth.mat`).

---

## 4. Hardware Build and Run

### Build

```bash
./build.sh hw        # hardware AIE + HLS + link + package + host app
./build.sh hw_emu    # hardware-emulation link + host app
./build.sh           # x86sim default: HLS + AIE x86sim + host app, no link
```

The `hw` flow runs serially:

1. Builds all four PL HLS kernels into `.xo` files.
2. Builds the hardware AIE graph (`aie_component/build/hw/libadf.a`).
3. Links the four kernels and AIE archive into
   `thuppa_system_project/build/hw/binary_container_1.xsa`.
4. Packages `binary_container_1.xclbin` and `package/sd_card.img`, including
   the host app, `input.bin`, `golden.bin` and `xrt.ini`.
5. Cross-compiles the AArch64 host app to `app_component/build/app`.

A successful hardware link must meet timing; the current reference build
closes timing (`WNS ≈ +0.23 ns`, `WHS ≈ +0.004 ns`).

### Running on the VEK280

Boot the VEK280 from the generated SD-card image, then from the directory
containing the packaged files run:

```bash
./app binary_container_1.xclbin input.bin point_cloud_f1.csv
```

The host app:

1. Registers `binary_container_1.xclbin` and creates a hardware context.
2. Allocates `source_bo`, `angle_bo` and `pair_bo`; copies `input.bin` into
   `source_bo`.
3. Starts the AIE graph (`graph.run(128)`) before starting the PL kernels.
4. Starts consumers first (`angle_fft_kernel`, `pair_processor_kernel`,
   `range_fft_kernel`) and then `thuppa_source`.
5. Waits for kernel completion, resets the graph (`graph.reset()` avoids
   blocking on unused angle-FFT iterations), and syncs the DDR buffers.
6. Runs host reconstruction and writes the CSV.

Expected console output is of the form:

```text
running graph
running angle
running pair
running range
running source
point_cloud: 354 points
wrote point_cloud_f1.csv
```

Copy the hardware CSV back to the host and compare it with the golden/truth
point clouds:

```matlab
plot_golden_vs_app( ...
  'RangeFFTComponent/tb/golden.bin', ...
  'point_cloud_f1.csv', 1, ...
  'RangeFFTComponent/tb/truth.bin');
```

Hardware output should show the same target clusters as golden and truth,
with only a few boundary points differing due to fixed-point detector and
matching thresholds. Host-only changes require rebuilding the app and
replacing it on the SD card; kernel or AIE changes require a full `hw`
rebuild and relink.
