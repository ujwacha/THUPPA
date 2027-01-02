# app_component no-hardware component-integration test

Verifies the host-side point-cloud reconstruction in `../app.cpp` without XRT
hardware, using the real outputs from the component testbenches:

- **PairProcessorComponent**: `PairProcessorComponent/tb/out/mm_f1.txt`
  - `storeback()` output: accepted-pair count, followed by
    `pair_word_hex cost_bits_hex` entries.
- **AngleFFTComponent**: `AngleFFTComponent/tb/out/writeback_f1.bin`
  - Exact `angle_bo` DDR image: `buffer_up`, `buffer_down`, `mask_up`,
    `mask_down` (`thuppa::kAngleWritebackWords` 32-bit words; 2,304 for the
    32/32 configuration).
- **RangeFFTComponent golden**: `RangeFFTComponent/tb/golden.bin`
  - End-to-end golden point cloud for frame 1 (`R`, `v`, `theta`).
- **RangeFFTComponent truth**: `RangeFFTComponent/tb/truth.bin`
  - True scene targets (`frame`, `R`, `v`, `theta`, `surf_id`);
    `plot_golden_vs_app.m` plots and compares truth, golden and app output.

## How it works

`app.cpp` has two build modes selected by `THUPPA_APP_NO_HW`:

- **Hardware (default):** `app <xclbin> <input.bin> [point_cloud.csv]`.
  Runs the four XRT kernels and reconstructs from the hardware `pair_bo` /
  `angle_bo` buffers.
- **No hardware (`-DTHUPPA_APP_NO_HW`):**
  `app <pair_bo.bin> <angle_bo.bin> [point_cloud.csv]`. It has no XRT
  dependency and calls the same `reconstruct_point_cloud()` used by the
  hardware path.

`test.cpp`:

1. Reads PairProcessor's `mm_f1.txt` and converts it into the exact
   `kPairsBufSize`-word `pair_bo` DDR image (`component_pair_bo_f1.bin` in
   `tb/out/`).
2. Reads AngleFFT's `writeback_f1.bin` directly as the `angle_bo` image.
3. Runs `app.cpp`'s `reconstruct_point_cloud()` and compares it with an
   independent reference computed from the two component outputs.
4. Verifies every output point references a real UP/DOWN angle mask bit and
   nonzero AngleFFT buffer peaks, plus exact range/velocity/angle/cost values.
5. Compares the reconstructed frame-1 point cloud against
   `RangeFFTComponent/tb/golden.bin` with one-to-one matching within
   bin-scale tolerances (`0.0605 m`, `0.25 m/s`, `1.5 deg`).
6. Runs the standalone no-hardware CLI binary on the same `pair_bo` and
   `angle_bo` images and checks its CSV output.

## Run

Generate/refresh the component outputs first if needed:

```text
PairProcessorComponent/tb/test.cpp    -> tb/out/mm_f1.txt
AngleFFTComponent/tb/test.cpp         -> tb/out/writeback_f1.bin
```

Then run:

```bash
app_component/tb/run_tb.sh
```

Override component output paths if needed:

```bash
PAIR_MM=/path/to/mm_f1.txt \
ANGLE_WB=/path/to/writeback_f1.bin \
GOLDEN_BIN=/path/to/golden.bin \
app_component/tb/run_tb.sh
```

Generated binaries/images/CSV are written to `app_component/tb/out/`.
The normal hardware build remains:

```bash
app_component/compile.sh
```
