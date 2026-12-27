# PairProcessorComponent csim end-to-end test

Functional, csim-only flow for `PairProcessorComponent`. It exercises the real
`PairProcessorComponent::pair_processor_kernel` together with `AngleFFTComponent` and the
actual AIE 128-point angle FFT graph (via `x86simulator`). It is an
infrastructure/flow test, not an accuracy check; RTL/co-sim is not used.

## Pipeline

1. **`export_input.m`** (MATLAB)
   - Loads `waveform_study/scratch/simulation_data.mat` (the input used by
     `scratch/processing.m`).
   - Computes the per-RX Hamming-windowed, raw unshifted range FFTs for
     UP/CW/DOWN.
   - Quantizes them to packed `cint16` (`real[15:0]`, `imag[31:16]`) and
     writes channel-major `data/range_input.csv` (128 channels x 2048 bins)
     plus waveform/FFT scalars in `data/sim_params.csv`.

2. **`tb_e2e.cpp`** (Vitis HLS csim, via `hls_config.cfg`)
   - Loads `data/range_input.csv` and `data/sim_params.csv`.
   - Runs `AngleFFTComponent`'s actual `collector`, `fft()`, `fft_rx` mask
     logic, and `writeback()` under a private namespace.
   - Obtains the angle-FFT work list using PairProcessor's actual
     `accumulate_power`, `mask_generator`, and `anglefft_chooser`.
   - Writes the selected 128-channel rows to `out/angle_work.txt` and invokes
     `run_aie_angle_fft.py` to run them through the real AIE angle FFTs.
   - Loads the AIE result beats from `out/angle_fft_results.txt` and feeds
     them into `AngleFFTComponent::fft()` / `writeback()`.
   - Runs `PairProcessorComponent::pair_processor_kernel` end to end. A synchronous stream
     delegate on `request_out` serves mask/value requests from the AngleFFT
     writeback image (the AngleFFT communicator model).
   - Reads accepted pairs and float costs from `mm`, sorts by combined cost,
     performs greedy bipartite UP/DOWN matching, reconstructs range/velocity,
     and recovers angles from the AngleFFT writeback buffers/masks with
     parabolic interpolation.
   - Writes `out/e2e_candidates.csv` and `out/e2e_output.csv`.

3. **`run_aie_angle_fft.py`**
   - Batches up to 8 work rows across the 8 angle FFT lanes (PLIO 3..10) of
     `aie_component` per `x86simulator` invocation.
   - Saves and restores the tracked `aie_component/data/temp_input*.txt`
     files around the simulation.
   - Reads `aie_component/build/x86sim/x86simulator_output/data/temp_output*.txt`
     and writes `out/angle_fft_results.txt` (PLIO text, 32 lines/frame).

4. **`plot_output.m`** (MATLAB desktop)
   - Reads `out/e2e_output.csv` and `out/e2e_candidates.csv`, loads scene
     truth from `simulation_data.mat`, displays the figure in MATLAB, and
     writes `out/e2e_plot.png` (processed/truth range-angle and
     range-velocity views, cost-colored).

## Run

From the project root (`/home/light/MajorProject/TrapezoidAlgorithm`):

```bash
./run_e2e.sh                # reuse existing data/ inputs
./run_e2e.sh --regenerate   # re-export data/ from MATLAB first
```

The script optionally runs MATLAB export and then `make -C <project root> e2e`,
which incrementally rebuilds the AIE x86sim graph, RangeFFTComponent csim,
PairProcessorComponent e2e csim (including AngleFFTComponent sources), and
runs the E2E csim without recompiling unchanged sources. After it finishes,
run `plot_output.m` from desktop MATLAB:

```matlab
run('/home/light/MajorProject/TrapezoidAlgorithm/PairProcessorComponent/sim/plot_output.m')
```

Root build targets:

```bash
cd /home/light/MajorProject/TrapezoidAlgorithm
make                # incremental build: aie + range + pair/angle
make e2e            # incremental build, then run PairProcessor csim E2E
make range-test     # incremental build, then run RangeFFT csim test
```

Individual steps:

```bash
matlab -batch "run('/home/light/MajorProject/TrapezoidAlgorithm/PairProcessorComponent/sim/export_input.m')"   # only when inputs change
make -C /home/light/MajorProject/TrapezoidAlgorithm e2e
```

Then in desktop MATLAB:

```matlab
run('/home/light/MajorProject/TrapezoidAlgorithm/PairProcessorComponent/sim/plot_output.m')
```

The root `make` builds the AIE x86sim graph if its sources changed and relies
on the generated Vitis csim build trees for RangeFFTComponent and
PairProcessorComponent. If a `csim.mk` build tree is missing, the first build
bootstraps it via `vitis-run --mode hls --csim` (which also runs that
testbench once). The AIE helper restores the tracked PLIO input files even if
the simulator fails.

## Files

| File | Purpose |
|---|---|
| `export_input.m` | MATLAB input export / quantization |
| `tb_e2e.cpp` | csim end-to-end testbench |
| `run_aie_angle_fft.py` | AIE x86sim angle-FFT batch runner |
| `hls_config.cfg` | Vitis HLS csim configuration (`syn.top=pair_processor_kernel`) |
| `plot_output.m` | MATLAB CSV plotting |
| `run_e2e.sh` (project root) | Full pipeline wrapper |
| `data/` | Generated input CSV/params |
| `out/` | Generated work/results CSVs and plot |
