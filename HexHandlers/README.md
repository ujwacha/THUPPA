# HexHandlers

Standalone C++17 tools that connect the functional-simulation text flow
(`PairProcessorComponent/sim`, `run_e2e.sh`) with the THUPPA VSS
co-simulation flow (`integration_project/cosim`).

No Vitis/HLS headers are required; only a host C++17 compiler.

| Binary | Source | Purpose |
|---|---|---|
| `bin/text_to_hex` | `text_to_hex.cpp` | `range_input.csv` -> co-sim `mem_input.hex` |
| `bin/hex_to_points` | `hex_to_points.cpp` | `pair_out.hex` + `angle_out.hex` + `sim_params.csv` -> `e2e_candidates.csv`, `e2e_output.csv` |

## Build

```bash
make -C HexHandlers          # from the project root
# or
cd HexHandlers && make
```

Produces `HexHandlers/bin/text_to_hex` and `HexHandlers/bin/hex_to_points`
with `g++ -O2 -std=c++17 -Wall -Wextra -Wpedantic`.

## End-to-end workflow

Run from the project root. The tools do not run any simulation; you still
launch the co-simulation yourself.

```bash
# 1. Convert the functional-sim range-FFT CSV into the co-sim memory image.
make -C HexHandlers mem-hex
#    PairProcessorComponent/sim/data/range_input.csv
#    -> integration_project/cosim/data/mem_input.hex

# 2. Run the full-frame VSS co-simulation (see integration_project/cosim/README.md).
make -C integration_project/cosim full
#    -> integration_project/cosim/out/{pair_out.hex,angle_out.hex,timings.txt}

# 3. Sort / greedy-match / reconstruct points and angles.
make -C HexHandlers points
#    -> HexHandlers/out/{e2e_candidates.csv,e2e_output.csv}
```

To display the co-sim results with the existing MATLAB `plot_output.m`
(which reads `PairProcessorComponent/sim/out/e2e_*.csv`):

```bash
make -C HexHandlers points-sim
```

**Warning:** `points-sim` overwrites the functional-simulation CSVs in
`PairProcessorComponent/sim/out/`. `make points` (the default) writes to
`HexHandlers/out/` and leaves the reference outputs untouched.

Override paths as needed, for example:

```bash
make -C HexHandlers points \
  COSIM_OUT_DIR=/path/to/cosim/out OUT_DIR=/tmp/points
```

## Direct binary usage

Defaults are relative to the project root. Both tools accept `-h/--help`.

```bash
# Convert range_input.csv -> mem_input.hex
HexHandlers/bin/text_to_hex \
  --input PairProcessorComponent/sim/data/range_input.csv \
  --output integration_project/cosim/data/mem_input.hex

# Post-process co-sim outputs
HexHandlers/bin/hex_to_points \
  --pair integration_project/cosim/out/pair_out.hex \
  --angle integration_project/cosim/out/angle_out.hex \
  --params PairProcessorComponent/sim/data/sim_params.csv \
  --out-dir HexHandlers/out
```

Positional paths are also accepted:

```bash
HexHandlers/bin/text_to_hex range_input.csv mem_input.hex
HexHandlers/bin/hex_to_points pair_out.hex angle_out.hex sim_params.csv
```

## Formats

### `text_to_hex` input: `range_input.csv`

Header plus 128 x 2048 = 262144 data rows:

```
ch,bin,up_word,cw_word,down_word
0,0,00dafd8a,7fff8000,01ddff46
...
```

- `ch`: RX channel, 0..127; `bin`: range bin, 0..2047
- packed `cint16` words: real in `[15:0]`, imag in `[31:16]`, hex
- rows are expected to cover every `(ch, bin)` exactly once (normally in
  channel-major order); missing, duplicate, or out-of-range rows are rejected

### `text_to_hex` output: `mem_input.hex`

786432 words, one lowercase `%08x` word per line:

```
word_index = ((ch * 2048) + bin) * 3 + segment
segment    = 0 (UP), 1 (CW), 2 (DOWN)
```

Channel-major order: channel 0 bins 0..2047 as UP, CW, DOWN triples, then
channel 1, and so on.

### `hex_to_points` inputs

- **`pair_out.hex`**: line 1 is the accepted-pair count `n` (32-bit hex).
  Then `2n` words: pair word (`UP bin` in `[15:0]`, `DOWN bin` in `[31:16]`)
  followed by the IEEE-754 float cost bits.
- **`angle_out.hex`**: 540672 words, the AngleFFT writeback image:
  - `buffer_up`: `[0, 262144)` - 2048 rows x 128 angle bins, packed `cint16`
    (real low16, imag high16), index `row * 128 + angle_bin`
  - `buffer_down`: `[262144, 524288)` - same layout
  - `mask_up`: `[524288, 532480)` - 4 little-endian 32-bit words per range
    row, bit `a` is angle bin `a`
  - `mask_down`: `[532480, 540672)` - same layout
- **`sim_params.csv`**: `key,value` header plus `c`, `lambda`, `fs_adc_up`,
  `fs_adc_cw`, `fs_tx`, `N_fft`, `M`, `B`, `T_up`, `T_dn`, `T_cw`,
  `range_fft_scale`. Required keys: `c`, `lambda`, `fs_adc_up`, `N_fft`,
  `M`, `B`, `T_up`; `N_fft` must be 2048 and `M` must be 128.

### `hex_to_points` processing and outputs

Replicates the post-processing in `PairProcessorComponent/sim/tb_e2e.cpp`:

1. Sort accepted pairs by cost ascending, tie-break by UP bin then DOWN bin.
2. Greedy bipartite matching: accept a pair only if neither its UP nor its
   DOWN range bin has already been used.
3. Reconstruct range/velocity from signed range bins:
   - `signed_bin(raw, N) = raw if raw < N/2 else raw - N`
   - `df_up = fs_adc_up / N_fft`
   - `range_scale = c * T_up / (2 * B)`
   - `range_m = range_scale * 0.5 * (f_up - f_down)`
   - `velocity_mps = lambda / 4 * (f_up + f_down)`
4. Recover angle peaks from the AngleFFT writeback:
   - collect mask bits for the pair's UP/DOWN range rows
   - consider mask-peak pairs with `|au - ad| <= 1`; choose the pair with the
     best 5-bin power cosine correlation (tie-break: larger power sum)
   - if no mask peak pair exists, fall back to the strongest power bin in
     each row (`angle_fallback = 1`, `angle_corr = 0`)
   - apply parabolic interpolation on the power row and
     `angle = -asin(2 * k_center / M) * 180 / pi`

Outputs (fixed 6 decimal places, same headers/columns as `tb_e2e.cpp`):

- `e2e_candidates.csv` (all accepted pairs in sorted order):
  `rank,up_raw_bin,down_raw_bin,cost,range_m,velocity_mps,matched`
- `e2e_output.csv` (matched detections in matched/sorted order):
  `point_index,up_raw_bin,down_raw_bin,up_signed_bin,down_signed_bin,cost,range_m,velocity_mps,angle_bin_up,angle_bin_dn,angle_up_deg,angle_dn_deg,angle_deg,angle_corr,angle_fallback`

## Validation

Both tools fail with a non-zero exit status and a message naming the file
(and line where applicable) on malformed input: missing/duplicate/out-of-range
CSV rows, wrong hex word counts, pair counts above 2048, out-of-range bins,
non-finite costs, missing parameters, or wrong `N_fft`/`M`.
