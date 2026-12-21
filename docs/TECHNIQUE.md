# Trapezoidal FMCW LiDAR Pairing Technique

> **Audience:** humans (engineers, reviewers, new contributors).
> **Companion for AI agents:** [`AGENTS.md`](AGENTS.md) — dense, implementation-oriented reference.
> **Status:** algorithm analysis and MATLAB simulation only. No hardware kernel is implemented yet.
> **Source snapshot:** `/home/light/MajorProject/waveform_study`, 2026-12-21. The reference scripts remain magnitude/dB and are the source of truth for the canonical pipeline; the experimental `scratch/processing.m` branch was migrated to linear power on 2026-12-21 (see §3.2.1 and §4.3). Re-read them before relying on exact scratch parameters.

---

## 1. What the technique is

This project is a **dense-target FMCW LiDAR processing technique** built around a single trapezoidal waveform cycle:

```text
frequency
  ^
  |            __________  CW plateau at B
  |           /          \
  |  UP chirp/            \ DOWN chirp
  |_________/              \________
  +---------+--------------+--------> time
       UP         CW          DOWN
```

The three segments are processed together as one cycle:

1. **UP chirp** produces a beat frequency `f_up = f_r + f_d`.
2. **DOWN chirp** produces `f_dn = f_r − f_d`.
3. **CW plateau** produces the signed Doppler frequency `f_cw = f_d`.

The range beat `f_r` and Doppler beat `f_d` are recovered by pairing an UP range peak with a DOWN range peak. The CW segment supplies the Doppler key used to gate which UP/DOWN pairs are physically plausible. The array angle response supplies a bearing, so the output of a frame is a set of lidar points `(range, velocity, angle)` — not a full range–Doppler cube.

The main design choices are:

- **One trapezoidal cycle per frame.** There is no chirp-to-chirp slow-time FFT, no `N_cyc` loop, and no range–Doppler cube.
- **CW Doppler key.** The CW segment gives a direct velocity reference so that UP/DOWN pairs can be gated before expensive feature matching.
- **Histogram global threshold instead of CFAR.** In the canonical reference scripts, peak detection estimates the noise floor from a dB histogram of the in-band spectrum and adds a fixed dB margin. There are no training cells or guard cells.
- **Linear-power detector in the experimental branch (2026-12-21).** `scratch/processing.m` squares FFT magnitudes, removes dB from the processing path, builds 200-bin linear-power histograms over `0..100*mean(P)`, takes the most-populated bin centre as noise floor, and thresholds at `60 × floor` for the UP/DOWN/CW range spectra. Peak detection on the 128-bin angle profiles uses 1-D linear-power cell-averaging CFAR (`guard=2`, `train=8`, `alpha=8.6388`) in MATLAB only; the C++ `AngleFFTComponent` is unchanged. dB is retained only in plots. The canonical 100 m / small-scene references above still use magnitude spectra and the dB detector.
- **Feature-based bipartite matching.** Surviving UP/DOWN peak pairs are scored using local spectral shape, angle response, intensity, and peak width, then matched greedily in ascending cost order.
- **Bearing-component pairing (dense-scene extension).** A single range peak can contain several angle maxima — for example, an extended surface spanning multiple array beamwidths, or two targets sharing a range cell. Each UP/DOWN peak is decomposed into bearing components, and components are paired when their bearings agree. One UP/DOWN range pair can therefore produce several lidar points.
- **Verification-only truth arithmetic.** Range, velocity, and angle formulas are evaluated to score matches against the simulated scene; they are not fed back into the detector.

---

## 2. Waveform, scene, and signal model

### 2.1 Beat-frequency relations

For a target at range `R` with radial velocity `v_r` (positive receding), wavelength `lambda`, sweep bandwidth `B`, UP-chirp duration `T_up`, and speed of light `c`:

```text
f_r        = 2 B R / (c T_up)
f_d        = 2 v_r / lambda
f_up       = f_r + f_d
f_dn       = f_r − f_d
f_cw       = f_d                      (signed; shifted to [−fs/2, fs/2))
```

Recovery for the primary 100 m reference implementation:

```text
R = (f_up + f_dn) c T_up / (4 B)
v = lambda (f_up − f_dn) / 4
```

Basic waveform quantities:

```text
range resolution  ΔR   = c / (2 B)
Nyquist range     R_nyq = c fs T_up / (2 B)
CW velocity bin         = (lambda / 2) * (fs_cw / N_cw)
UP/DOWN velocity bin    = lambda / 4 * (fs / N_up)
```

For the small-scene / reference analytic model, the one-cycle velocity envelope is often written as:

```text
v_max(R) = (lambda fs / 2) * min(R / R_nyq, 1 − R / R_nyq)
```

This is checked against the simulated target velocities to make sure the scene does not wrap. Different scripts use slightly different signed-axis conventions; the formulas above match `trapezoid_pairing_100m.m` and `trapezoid_pairing_sim.m`.

### 2.2 Waveform parameter sets

There are three waveform contexts in the simulation repository:

| Property | 100 m automotive reference | Small-scene validation | Exact optimized toolbox chain |
|---|---:|---:|---:|
| Primary script | `trapezoid_pairing_100m.m` | `trapezoid_pairing_sim.m` | `scratch/trapezoid_fmcw_waveform.m` + optimizer |
| Wavelength | 1550 nm | 1550 nm | 1550 nm |
| Sweep bandwidth `B` | 2.907 GHz | 6.0 GHz | 2.47705078125 GHz |
| ADC sample rate | 0.98 GS/s | 1.0 GS/s | 1.0 GS/s UP/DOWN, 0.5 GS/s CW |
| `T_up`, `T_down` | 2.09 µs each | 0.8 µs each | 3.382 µs each including guards |
| `T_cw` | 10.0 µs | 4.0 µs | 5.428 µs including guards |
| Samples | 2048 UP/DOWN; 9800 CW | 800 UP/DOWN; 4000 CW | 3382 total UP (2048 gated); 2714 total CW (2048 gated) |
| Nominal range resolution | 5.16 cm | 2.5 cm | 6.05 cm full sweep; 10 cm gated effective |
| Nyquist range | 105.6 m | 20.0 m | ~204.8 m |
| Array | 128-element ULA, `d = lambda/2` | same | same |
| Operating point | wall 100 m, car 20 m default (`TRAP_CAR` override) | compact road/car/wall 2–10 m | 100 m / ±30 m/s design point |

The **exact optimized chain** was produced by `optimize_upchirp` with `res_req = 0.1 m`, `R_req = 100 m`, `v_max = 30 m/s`, `fs_lim = [100 MHz, 1 GHz]`, `N_fft = 2048`, complex I/Q, gated FFT, full 2048-point gated FFT, and CW resolution factor 2. It simulates at `fs_tx = 5 GHz` and decimates after mixing:

```text
UP/DOWN: decimate by 5  -> 1.000 GS/s
CW     : decimate by 10 -> 0.500 GS/s
guard  : round(2 R_req / c * fs_adc) samples at each edge
```

### 2.3 Scenes

**Primary 100 m scene (`trapezoid_pairing_100m.m`)**

- Sensor height `h = 1.5 m`, looking along `+X`.
- Road plane `y = 0`, vertical wall at `D = 100 m`, height `Hw = 6.0 m`.
- Car is a sedan silhouette in the vertical scan plane, default rear face at `Dc = 20 m` (`TRAP_CAR=70` moves it), height `Hc = 1.45 m`.
- 100 rays from `−12°` up to the wall top; each ray hits the nearest surface (true occlusion).
- Surface IDs: `1 = road`, `2 = wall`, `3 = car`.
- Velocities along `+X`: road 0, wall 0, car +30 m/s.
- Current run split: road / wall / car = 59 / 19 / 22 rays.

**Small-scene validation (`trapezoid_pairing_sim.m`)**

- Same road/wall/car construction at compact scale: wall `D = 10 m`, height `Hw = 3.5 m`, car `Dc = 5 m`, height `Hc = 1.4 m`.
- 100 rays from `−50°` to wall top.
- Velocities: road 0, car +150 m/s, wall −120 m/s (a stress test of the velocity logic).
- `TRAP_SCENE=sparse` selects 12 roughly evenly spaced rays for a clean, fully resolved check.

**Toolbox dense same-range scene (`scratch/gen_targets.py` → `targets_scene.m`, current 2026-12-20)**

- Sensor at the origin, sensor-relative coordinates (`x` forward, `y` lateral, `z` up); all 41 point targets at the same range `R = 30 m`.
- Angles: `-40° : 2° : +40°` (41 distinct azimuths).
- Radial velocity grid: `-40 : 2 : +40 m/s`, permuted across angles by the fixed 1-based index map `mod((0:40)*7, 41) + 1`, so the angle/velocity pairing is dense and non-monotonic.
- Each velocity vector is `v_rad · unit_LOS`, so the true radial velocity `v · u_LOS` equals the listed value exactly.
- Generated as `3 × 41` `target_pos`, `target_vel`, `surface_id` in `scratch/targets_scene.m`; loaded by `scratch/simulation.m` (`rng(0)`) and saved to `scratch/simulation_data.mat`.
- This replaces the earlier 500-target road/wall/four-car scratch scene described in the 2026-12-18 snapshot. Earlier dB/magnitude validation harnesses are retained under `same_range_result/` (6 targets at 30 m) and `dense_same_range_result/` (41 targets at 30 m).

### 2.4 Signal synthesis

For target `i`, range `r_i`, reflectivity `rho_i`, amplitude `A_i = rho_i (R_ref / r_i)^2`, random phase `phi_i`, and ULA steering vector with spacing `d = lambda/2`:

```text
x_m[n] = sum_i A_i exp(j(2π f_i n/fs + phi_i)) exp(j π m sin θ_i) + w_m[n]
```

`w_m[n]` is complex AWGN. Each segment uses its own beat frequency:

```text
UP   : f_i = f_up,i
DOWN : f_i = f_dn,i
CW   : f_i = f_cw,i
```

The simulation generates all 128 RX channels, adds noise, then processes each segment separately.

The primary reference uses ideal point emitters with `SNR_dB = 30` at `R_ref = 10 m`, log-normal reflectivity spread `4 dB`, and complex Gaussian noise. The small-scene script uses `SNR_dB = 20` at `R_ref = 10 m`.

The toolbox chain (`scratch/simulation.m`) uses Phased Array System Toolbox big-six objects (`phased.Transmitter`, `Radiator`, `FreeSpace`, `RadarTarget`, `Collector`, `ReceiverPreamp`) to generate `beat_up`, `beat_cw`, `beat_down`, then saves `scratch/simulation_data.mat` for `scratch/processing.m`. This is the only branch that requires a toolbox; the reference scripts are base MATLAB.

---

## 3. Processing pipeline

```text
3 range segments (UP / DOWN / CW)
        │
        ▼
per-RX range FFT + channel-summed magnitude |FFT| (canonical)
or linear power |FFT|^2 (experimental scratch branch)
        │
        ▼
histogram global threshold + local-max peak picking
(reference: dB histogram; scratch range spectra: 200-bin power histogram, 60× mode floor;
 scratch angle profiles: MATLAB-only linear CA-CFAR)
        │
        ├── UP peaks: shape windows, angle profiles, bearing components
        ├── DOWN peaks: shape windows, angle profiles, bearing components
        └── CW peaks: signed Doppler frequency keys
        │
        ▼
CW Doppler gate on UP/DOWN pairs
        │
        ▼
per-peak features + cost matrix
        │
        ▼
greedy bipartite matching (peak-level or bearing-component-level)
        │
        ▼
reconstruct point (R, v, theta) for each accepted match
        │
        ▼
verification against simulation truth (scoring only)
```

### 3.1 Range spectra

For each RX channel, apply a Hamming window and FFT along fast time, then sum the magnitudes across channels:

```text
P[k] = sum_m |FFT_N( x_m[n] * hamming(N) )[k]|
```

Taking magnitudes after the FFT preserves range/Doppler phase information; taking `abs(beat)` before the FFT would only give an envelope spectrum. The complex per-channel FFT rows are retained separately for angle processing.

The 100 m reference keeps UP and DOWN spectra on positive frequency axes `0 .. fs`, and shifts the CW spectrum so signed Doppler lies in `[−fs/2, fs/2)`. The experimental `processing.m` branch uses `fftshift` axes for all spectra and, since 2026-12-21, accumulates **linear power** instead of magnitude:

```text
P_pow[k] = sum_m |FFT_N( x_m[n] * hamming(N) )[k]|^2
up_env[n] = sum_m |beat_up[n,m]|^2          # same for down/cw envelopes
range_angle_up = fftshift(fft2(beat_up .* hamming(N)), 1)   # profiles/maps use abs(...).^2
```

No dB or log is computed in the processing path; only plot sections convert power to log/dB.

### 3.2 Histogram global threshold

This replaces CFAR. Only the usable in-band bins are used for the estimate in the reference scripts.

1. Convert the in-band spectrum to dB relative to its strongest bin:

   ```text
   Y[k] = 20 log10(P[k] / max(P) + eps)
   ```

2. Clip `Y` to a fixed span `[hist_lo_dB, hist_hi_dB]` and build a histogram with `hist_bins = 180` bins.
3. Estimate the **median** from the cumulative histogram, interpolating linearly inside the median bin.
4. Restrict attention to bins below the median and take the **mode** of that lower half as the noise floor. In the 100 m reference the mode is refined by a three-point parabolic fit inside its bin.
5. Form the threshold:

   ```text
   threshold_dB = noise_floor_dB + noise_dB
   threshold_amp = P_max * 10^(threshold_dB / 20)
   ```

Typical parameters:

| Parameter | UP | DOWN | CW |
|---|---:|---:|---:|
| Histogram bins | 180 | 180 | 180 |
| Histogram span | −100 to +5 dB | −100 to +5 dB | −100 to +5 dB |
| Margin `noise_dB` (100 m ref) | 20 dB | 20 dB | 15 dB |
| Margin `noise_dB` (small scene) | 16 dB | 16 dB | 15 dB |
| `min_sep` | 3 bins | 3 bins | 2 bins |
| `lmax_half` | 2 bins | 2 bins | 2 bins |
| Usable band | 20 MHz .. 0.96 fs (100 m) | same | ±0.25 fs |
| Usable band (small scene) | 5 MHz .. 0.70 fs | same | ±0.25 fs |

The 100 m margins are deliberately higher than the small-scene values: with 40 dB target dynamic range and strong close-car returns, Hamming window skirts can otherwise create sidelobe maxima. The exact margin is a tuning compromise, not a hard physical constant.

#### 3.2.1 Experimental linear-power detector (`scratch/processing.m`, current)

The experimental branch replaces the dB histogram and margin with a linear-power histogram:

```text
edges      = linspace(0, 100*mean(P_pow), 201)      # 200 bins over full shifted spectrum
cnt        = histcounts(P_pow, edges)
floor_p    = bin_centres(argmax(cnt))               # most-populated (mode) bin centre
threshold  = noise_factor * floor_p                 # current noise_factor = 60
candidate  = P_pow[k] > threshold and P_pow[k] >= max(P_pow[window ±lmax_half])
```

- No median or lower-half split is computed in this branch.
- The 200-bin / `0..100*mean` / `noise_factor * floor` rule applies to the UP/DOWN/CW range spectra. Peak detection on the 128-bin linear-power angle profiles uses MATLAB-only 1-D CA-CFAR instead: `cfar_peaks(P_ang, half_width, guard=2, train=8, alpha=8.6388)`, where local noise is the mean of up to 8 training cells on each side excluding 2 guard cells (truncated at profile edges), and a peak requires `P_ang[k] > alpha * noise` and local max over `±half_width` (`half_width=1` inside `ang_correlation_five`, `half_width=3` in the per-pair detection pass). The C++ `AngleFFTComponent` still uses its own histogram detector and was not modified.
- `noise_factor` was initially 30; the user switched it to 60 after inspecting the histogram. For the current 41-target dense same-range snapshot (`floor ≈ 2.509e13`), the range threshold is `≈ 1.505e15`.
- No dB appears in processing variables or functions; dB is only computed inside plot sections (histogram figure, range-angle map, and angle-profile plots).
- Current `lmax_half = 0` for UP/DOWN/CW is an intentional branch choice; `lmax_half = 2` is used for tuned dense-scene validation.

Typical parameters for the current experimental branch:

| Parameter | Value |
|---|---:|
| Range histogram bins | 200 |
| Range histogram span | `0 .. 100*mean(P_pow)` (linear power) |
| Range noise floor | centre of most-populated bin |
| `noise_factor` | 60 (`30` before user tuning) |
| Angle CFAR guard / training | 2 / 8 cells per side |
| Angle CFAR `alpha` | 8.6388 (`Pfa=1e-3` for 16 training cells) |
| Angle CFAR local max | ±1 bin (`ang_correlation_five`), ±3 bins (detection pass) |
| `lmax_half` | 0 current (`2` tuned validation) |
| `min_sep` | 3 dead |
| Usable band | full fftshifted axis (no band mask) |

### 3.3 Peak picking

For each segment:

1. Mark bin `k` as a candidate if `P[k] > threshold` and `P[k]` is a local maximum over `±lmax_half` bins (inclusive plateau behavior).
2. Sort candidates by amplitude descending.
3. Keep a candidate only if it is at least `min_sep` bins away from every already-kept stronger candidate.
4. Drop kept peaks outside the usable band.
5. For the 100 m reference, record each peak's **−6 dB width**: number of contiguous bins above half the peak amplitude, capped at 10 bins per side.

The local-maximum test and separation filter are separate from the threshold comparison. This lets the script keep a peak's full spectral shape intact for later cost calculation.

### 3.4 CW Doppler gate

Let UP peak frequencies be `f_up,i`, DOWN peak frequencies be `f_dn,j`, and CW key frequencies be `f_cw,q`. The implied Doppler of pair `(i,j)` is:

```text
f_hat_d(i,j) = (f_up,i − f_dn,j) / 2
```

The pair is retained only if:

```text
min_q |f_hat_d(i,j) − f_cw,q| < eps_d
```

with `eps_d = 3.0 MHz`. This is a hard range-sum/velocity gate. In the 100 m reference it reduces `49 × 47 = 2303` candidate pairs to `270` (11.72%) before any shape or angle feature is computed.

### 3.5 Per-peak features

**Local shape window.** Extract a length-`W = 5` window of the channel-summed spectrum centered on the peak bin, zero-padded at the edges. In the primary reference this is a raw amplitude window; cosine similarity is scale-invariant.

**Angle spectrum.** For each range peak, take the complex range-FFT row across the `M = 128` channels at that bin. Window across the array with a Hann window, FFT over the 128 channels, `fftshift`, and take magnitude:

```text
a_i = |fftshift( FFT_M( x_range_bin_i .* w_ang ) )|
```

For `d = lambda/2`, the angle axis is:

```text
sin(theta) = 2 q / M       for q = −M/2 .. M/2−1
theta(q)    = asin(2 q / M)
```

Implementation note: `trapezoid_pairing_100m.m` builds `angle_axis = asind(2*q/M)` whereas `scratch/processing.m` uses `-asind(2*k/M)` for its shifted-bin helper. Each matches its own FFT/steering convention; do not mix the two sign conventions.

**Bearing components.** In the component-pairing branch, each angle profile is reduced to at most `ang_max_pts = 4` components:

- Convert the angle magnitude profile to dB relative to its maximum.
- Sort angle bins by level descending.
- Keep bins within `ang_rel_dB = 12 dB` of the maximum, separated by `ang_min_sep` and capped at `ang_max_pts`.
- Each component stores its angle-FFT bin index and dB level.

A compact target gives one component. An extended surface spanning multiple beamwidths, or two targets sharing one range cell, gives several components.

**Intensity and width.** Store peak amplitude `A_i = P[k_i]` and width `w_i` (number of bins within −6 dB of the peak).

### 3.6 Cost model

For every Doppler-gated UP/DOWN peak pair `(i,j)`, the primary reference constructs four normalized costs:

```text
C_shape(i,j) = 1 − <s_i, s_j> / (||s_i|| ||s_j||)       (cosine distance of 5-bin windows)
C_angle(i,j) = 1 − <a_i, a_j> / (||a_i|| ||a_j||)       (cosine distance of angle profiles)
C_int(i,j)   = |A_i − A_j| / max(A_i, A_j)
C_width(i,j) = |w_i − w_j| / max(w_i, w_j)
```

Total peak cost:

```text
C(i,j) = 0.35 C_shape + 0.40 C_angle + 0.15 C_int + 0.10 C_width
```

Weights sum to 1.0. Pairs that fail the CW Doppler gate are assigned `+Inf` (hard gate). The primary reference accepts candidates with `C < 0.60`.

**Bearing-component candidate cost.** In `trapezoid_pairing_100m.m`, the actual matching candidates are component pairs `(i,a)` and `(j,b)` with bearing difference `dθ` in degrees. A component pair is admitted only if `dθ <= ang_match_deg = 2.0°`, and its cost is:

```text
C_comp = 0.35 C_shape(i,j)
       + 0.15 C_int(i,j)
       + 0.10 C_width(i,j)
       + 0.40 * ( 0.5 C_angle(i,j) + 0.5 min(1, dθ / ang_match_deg) )
```

So the angle term blends full-profile shape correlation with a bearing disagreement penalty. In the current run this produces 1569 component candidates from the 270 gated peak pairs.

**Experimental `scratch/processing.m` variant (current 2026-12-21).** This script is a separate, still-evolving peak-level branch. It now uses linear power throughout processing:

```text
C_corr  = 1 − cosine(P_pow_up[peak±2], P_pow_down[peak±2])          # half_width=2
C_amp   = min(1, |pu − pd| / (scale*(pu + pd) + eps))               # scale=1.0
C_angle = 1 − max cosine(power angle profiles of matched angle peaks) # 128-bin CA-CFAR angle peaks
C       = 0.55*C_angle + 0.40*C_corr + 0.05*C_amp                   # accept if C <= 0.4
```

No dB is used in `correlation_five`, `amp_cost`, `ang_correlation_five`, or the per-pair angle detection pass; parabolic interpolation is performed on linear-power angle profiles. Peak detection on the 128-bin angle profiles uses MATLAB-only 1-D CA-CFAR (`guard=2`, `train=8`, `alpha=8.6388`) in both `ang_correlation_five` and the per-pair detection pass; range UP/DOWN/CW spectra still use `power_histogram`. It has not yet ported the component-level matching or verification labels. Treat it as experimental; do not mix its parameters with the reference scripts.

### 3.7 Greedy bipartite matching

All candidate pairs below the cost threshold are sorted by ascending cost. Walking the sorted list:

- accept `(i,j)` if UP resource `i` and DOWN resource `j` are both unused;
- mark both used and continue;
- otherwise skip the candidate.

Peak-level matching uses `N_U` and `N_D` resources. Component-level matching expands each peak into up to `ang_max_pts` component slots:

```text
slot_up = (peak_i − 1) * ang_max_pts + component_a
slot_dn = (peak_j − 1) * ang_max_pts + component_b
```

Each component slot is usable at most once. Everything is `O(K log K)` in the number of candidate pairs `K`, with no Hungarian solver.

### 3.8 Point reconstruction and output

Each accepted match becomes one lidar point:

```text
R_hat     = (f_up + f_dn) c T_up / (4 B)
v_hat     = lambda (f_up − f_dn) / 4
θ_hat     = average of the matched UP/DOWN component bearings
level_hat = average of the matched UP/DOWN component dB levels
```

In `scratch/processing.m` the signed-axis convention maps to equivalent formulas using shifted bins and `v = lambda/4 * (f_up + f_dn)` because the DOWN beat appears at negative frequency on the two-sided axis. Its truth radial velocity is computed as `v_true = sum(target_vel .* unit_LOS, 1)` where `unit_LOS = target_pos ./ ||target_pos||` (fixed 2026-12-21; previously used the x-component `target_vel(1,:)`).

A single accepted UP/DOWN range pair can therefore emit multiple points at different bearings. This is intentional in the component branch: it lets one extended surface contribute several points and prevents a static range cell from collapsing onto one argmax.

### 3.9 Doppler diagonal lookup utility (`find_doppler_diagonals.py`, added 2026-12-21)

For waveform study and the pair-difference table, `find_doppler_diagonals.py <peak_index>` maps a **1-based peak index in the fftshifted CW Doppler FFT** (same convention as MATLAB `pk_cw`, with DC at bin `1025`) to its diagonal:

```text
k   = peak_index − 1 − N_fft/2 = peak_index − 1025       # signed CW FFT bin
d   = i − j = k                                           # pair-difference diagonal
f_d = k * (fs_cw / N_fft) = k * 244140.625 Hz
v_r = lambda * f_d / 2
cells: all (i,j) with i−j = d and 0 <= i,j <= 10         # default local table
       or 0 <= i,j <= 1023 with --full (positive beat-bin grid)
```

Examples: `1027 -> d=+2` (9 cells), `1022 -> d=-3`, `1025 -> d=0`, `814 -> d=-211` (no cells in `0..10`; 813 in full grid). Along a diagonal `(i,j) -> (i+1,j+1)`, so only the first cell is needed; `--cpp` (or no peak index) exports C++ arrays `kDopplerDiagonal[2048]` and `kDopplerDiagonalFirstCell[2048][2]` for all 2048 CW velocity bins indexed in the **raw unshifted FFT bin order** used by C++ (no fftshift): index `0` is DC, `1..1023` are positive Doppler, `1024` is Nyquist treated as signed `-1024`, and `1025..2047` are negative Doppler, with `d = bin < 1024 ? bin : bin - 2048` (and `kCwDcBin = 0`). First-cell coordinates remain positive beat-bin indices `(i,j)` in `0..1023`; if C++ UP/DOWN masks are also raw unshifted, UP raw bin = `i` and DOWN raw bin = `(j == 0 ? 0 : 2048 - j)`. Empty `d=-1024` is `{-1,-1}`. Adding `--header` wraps the declarations in `#ifndef PAIR_PROCESSOR_COMPONENT_DOPPLER_DIAGONALS_H`; the generated header is checked into `PairProcessorComponent/src/doppler_diagonals.h` and included from `PairProcessorComponent/src/main.h`. Verified against `simulation_data.mat` detections: all 62 CW peaks map to the correct signed raw bin/first cell; all 56/41 matched pairs and all 198/93 gated candidates (`lmax_half=0/2`) are in the positive beat grid on a table diagonal, reachable from its first cell by `(i+t,j+t)`, with raw C++ mask conversion `(raw_up, raw_down) = (i, j==0 ? 0 : 2048-j)`; max `|d−d_cw|` is 5 bins for gated candidates and 1 bin for matched pairs. The helper is analysis-only and does not modify `processing.m`.

---

## 4. Scoring and verification

These checks are **verification only**; they are not part of the online processing chain.

For each output point and nearest true target:

```text
|R_hat − R_true| < tol_R = 0.15 m
|v_hat − v_true| < tol_v = 5.0 m/s
|θ_hat − θ_true| < tol_theta = 3.0°
```

Definitions:

- **Ghost:** an output point with no true target inside all three tolerances.
- **Coverage:** fraction of true targets with at least one output point inside the tolerances.
- **Peak-pair label:** each detected UP or DOWN peak is labeled by the nearest true beat frequency within `peak_label_bins = 3` bins. A match is `correct` if both parent peaks carry the same label, `mispaired` if both are labeled differently, and `unlabelled` if either parent peak has no label.
- **Range-cell multiplicity:** one UP/DOWN pair may cover multiple output points; `npair` reports pairs with more than one bearing point.

### 4.1 Reference run — 100 m component pipeline

Run with default rng seed 7, default `TRAP_CAR = 20 m`, 100 rays, headless:

| Metric | Result |
|---|---:|
| Scene split road / wall / car | 59 / 19 / 22 |
| UP / DOWN / CW peaks | 49 / 47 / 4 |
| Doppler-gated peak pairs | 270 / 2303 (11.72%) |
| UP / DOWN bearing components | 139 / 138 |
| Bearing-consistent component candidates | 1569 |
| Output points | 135 |
| Ghosts | 0 |
| Points by surface (road / wall / car) | 121 / 3 / 11 |
| Peak-pair labels | 127 correct / 8 mispaired / 0 unlabelled |
| True targets covered | 93 / 100 (93.0%) |
| Mean / max `|ΔR|` | 0.012 / 0.028 m |
| Mean / max `|Δv|` | 0.016 / 0.326 m/s |
| Mean / max `|Δθ|` | 0.615° / 1.266° |

The 135 output points exceed the 100 true targets because the component branch emits multiple bearing points for extended surfaces. None is a ghost; the eight “mispaired” labels are inside merged clusters.

### 4.2 Small-scene validation — peak-level pipeline

| Metric | Dense (100 rays) | Sparse (12 rays) |
|---|---:|---:|
| UP / DOWN / CW peaks | 30 / 32 / 11 | 15 / 18 / 7 |
| Gated peak pairs | 61 / 960 (6.35%) | 26 / 270 (9.63%) |
| Matches | 30 | 14 |
| Ghosts | 0 | 0 |
| Peak-pair labels | 26 correct / 3 mispaired / 1 unlabelled | 9 correct / 0 mispaired / 5 unlabelled |
| True targets covered | 77 / 100 (77%) | 9 / 12 (75%) |
| Mean / max `|ΔR|` | 0.011 / 0.120 m | 0.044 / 0.116 m |
| Mean / max `|Δv|` | 0.024 / 0.366 m/s | 0.030 / 0.242 m/s |
| Mean / max `|Δθ|` | 0.300° / 1.951° | 0.160° / 0.410° |

The dense small scene is geometrically under-resolved: 100 rays span only about `2.3°` near the wall, while the array beamwidth is roughly `1°`. The car and wall collapse into a few range bins, so 77% coverage is close to the geometric limit rather than a matching failure.

### 4.3 Experimental toolbox branch snapshot (2026-12-21)

The `scratch/simulation.m` + `scratch/processing.m` branch now uses the **41-target dense same-range scene** at `R = 30 m` (angles `-40:2:40°`, permuted velocities `-40:2:40 m/s`, `v = v_rad · unit_LOS`). Processing is linear power with the 200-bin power histogram (`0..100*mean(P)`), mode-bin noise floor, threshold `noise_factor × floor` for the range spectra, and MATLAB-only 1-D linear CA-CFAR (`guard=2`, `train=8`, `alpha=8.6388`) for peaks on the 128-bin angle profiles. Other parameters: `vel_tol_res = 5`, `cost_threshold = 0.4`, `noise_factor = 60`, `lmax_half = 0`.

Dense-scene validation uses the half-grid tolerance box `|Δθ| <= 1.0°`, `|ΔR| <= 0.15 m`, `|Δv| <= 1.0 m/s` (the angle and velocity grids are 2° and 2 m/s):

| Variant | Peaks U/D/CW | Thresholds (power) | Matched pairs / points | In-box | Ghosts | Truth covered | Duplicate in-box | Mean / max `\|Δθ\|` | Mean / max `\|Δv\|` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Old dB/magnitude tuned (`noise_dB=[40,40,45]`, `lmax_half=2`) | 41 / 41 / 141 | old dB thresholds | 41 / 41 | 41 | 0 | 41 / 41 | 0 | 0.092° / 0.172° | 0.095 / 0.166 m/s |
| Linear power 30× floor (`lmax_half=0`, pre-CFAR histogram angle detector) | 77 / 77 / 77 | `7.527e14` | 77 / 77 | 77 | 0 | 41 / 41 | 36 | 0.1386° / 0.3142° | 0.1770 / 0.3281 m/s |
| Linear power 60× floor (`lmax_half=0`, pre-CFAR histogram angle detector) | 56 / 56 / 62 | `1.505e15` | 56 / 56 | 56 | 0 | 41 / 41 | 15 | 0.1337° / 0.3142° | 0.1307 / 0.2734 m/s |
| Linear power 60× floor (`lmax_half=2`, pre-CFAR histogram angle detector) | 41 / 41 / 62 | `1.505e15` | 41 / 41 | 41 | 0 | 41 / 41 | 0 | 0.1435° / 0.3142° | 0.0952 / 0.1655 m/s |
| Linear power 60× floor + angle CA-CFAR (`lmax_half=0`, current) | 56 / 56 / 62 | `1.505e15` | 56 / 83 | 56 | 27 | 41 / 41 | 15 | 0.1488° / 0.5986° | 1.8241 / 10.1123 m/s |
| Linear power 60× floor + angle CA-CFAR (`lmax_half=2`, tuned) | 41 / 41 / 62 | `1.505e15` | 41 / 62 | 41 | 21 | 41 / 41 | 0 | 0.1552° / 0.5292° | 1.7731 / 10.1123 m/s |

Notes:

- Noise floor from the 200-bin linear-power histogram is `2.509e13` for all three spectra (UP `2.50916e13`, DOWN `2.50916e13`, CW `2.50915e13`).
- Range error is exact (`|ΔR| = 0`) for all detections because every target shares `R = 30 m`; ghosts in the earlier default runs were angle/velocity aliases at the same range.
- At `lmax_half = 0` every threshold-crossing local max becomes a peak, so multiple peaks per main lobe produce duplicate in-box points until `lmax_half = 2` collapses them; at `lmax_half = 2` the UP/DOWN peak sets become 41/41 and all duplicates disappear while CW deliberately stays at `lmax_half = 0`.
- `scratch/processing.m` now uses MATLAB-only 1-D linear CA-CFAR (`guard=2`, `train=8`, `alpha=8.6388`, local max ±1 in `ang_correlation_five` and ±3 in the detection pass) on 128-bin angle profiles. All 41/41 truths remain covered, but standard CFAR also detects isolated range-leakage/sidelobe peaks at other angles; at `lmax_half=2` this raises points from 41 to 62 and ghosts from 0 to 21. The C++ `AngleFFTComponent` histogram detector is intentionally unchanged.
- `scratch/process_debug.m` is a stale pre-power copy (magnitude spectra, dB histograms, `[35,35,40]`, `target_vel(1,:)` truth); do not use it as current diagnostics without regenerating from `processing.m`.
- Intentional branch choices: CW `lmax_half = 0`; `min_sep` and peak sorting are unused in `processing.m`. Do not treat those as bugs in the canonical reference scripts.

### 4.4 Algorithm change log (2026-12-18 → 2026-12-21)

| Date | Change | Files | Evidence |
|---|---|---|---|
| 2026-12-20 | Replaced the 500-target road/wall/cars scratch scene with 41 targets at `R=30 m`, angles `-40:2:40°`, permuted velocities `-40:2:40 m/s`, `v=v_rad·u_LOS` | `scratch/gen_targets.py`, `scratch/targets_scene.m`, `scratch/simulation.m`, `scratch/simulation_data.mat` | `dense_same_range_result/README.md`; regenerated environment data |
| 2026-12-20 | Added same-range validation harnesses: 6-target (`same_range_result/`) and 41-target dense (`dense_same_range_result/`) with tuned/default/no-Hamming variants | `same_range_result/`, `dense_same_range_result/` | CSVs, summary logs, SVGs/PNGs and READMEs |
| 2026-12-21 | Switched experimental spectra/envelopes/angle profiles from magnitude `abs(...)` to power `abs(...).^2`; dB removed from processing logic and kept only in plots | `scratch/processing.m`; backup `scratch/abs_backup/processing_before_power.m` | MATLAB numeric prefix checks; §4.3 |
| 2026-12-21 | Replaced dB histogram thresholding with `power_histogram`: 200 bins over `0..100*mean(P)`, floor = mode-bin centre, threshold = `noise_factor × floor`; applied to UP/DOWN/CW and angle profiles | `scratch/processing.m`; backup `scratch/power_linear_backup/processing_power_dB.m` | `noise_factor` tuned from 30 to 60; §4.3 table |
| 2026-12-21 | Linear-power costs/correlation/interpolation; fixed truth radial velocity projection | `scratch/processing.m` | §4.3; current `lmax_half=2`: 41/41 covered, 0 ghosts |
| 2026-12-21 | Added Doppler peak-index → diagonal cell lookup | `find_doppler_diagonals.py` | `1027 -> d=+2`; `1022 -> d=-3`; `1025 -> d=0`; `814 --full -> d=-211` |
| 2026-12-21 | Added `--cpp` C++ array export for all 2048 CW velocity bins | `find_doppler_diagonals.py` | emits `kDopplerDiagonal[2048]` and first-cell `kDopplerDiagonalFirstCell[2048][2]`, indexed by raw unshifted C++ FFT bin (`DC=0`, `d = bin < 1024 ? bin : bin - 2048`; no fftshift) |
| 2026-12-21 | Added `--header` wrapper and generated C++ header | `PairProcessorComponent/src/doppler_diagonals.h`; `PairProcessorComponent/src/main.h` | guarded header included from `main.h`; regenerated via `find_doppler_diagonals.py --cpp --header`; backup `main.h.pre_doppler_diagonal.bak` |
| 2026-12-21 | Implemented `pair_picker` diagonal walk | `PairProcessorComponent/src/processing.cpp`; backup `processing.cpp.pre_pair_picker.bak` | raw CW mask → `kDopplerDiagonalFirstCell` → `(i+1,j+1)` while `< 1024` (Nyquist stop) → raw masks → raw-bin `Pair` on all three streams |
| 2026-12-21 | Replaced histogram peak detection on 128-bin angle profiles with MATLAB-only 1-D linear CA-CFAR (`guard=2`, `train=8`, `alpha=8.6388`); range spectra still use `power_histogram`/`noise_factor=60`; C++ `AngleFFTComponent` untouched | `scratch/processing.m`; backup `scratch/power_linear_backup/processing_pre_cfar.m` | §4.3 table; 41/41 covered, ghosts 27 (`lmax_half=0`) / 21 (`lmax_half=2`) from sidelobe/leakage peaks |

---

## 5. Tuning, failure modes, and limitations

### 5.1 Threshold margin

- A larger `noise_dB` reduces false peaks from window skirts but can drop weak targets.
- In the experimental linear-power branch (2026-12-21), threshold = `noise_factor × mode-bin(200-bin histogram over 0..100*mean(P))`. Raising `noise_factor` from 30 to 60 on the 41-target dense scene cut UP/DOWN/CW peaks from `77/77/77` to `56/56/62` at `lmax_half=0`, reduced duplicate in-box points from 36 to 15, and kept 41/41 truth coverage and 0 ghosts; at `lmax_half=2` both settings kept 41/41 coverage and 0 ghosts with 41/41/62 vs 41/41/77 peaks. The factor is scene-mean-dependent, not a fixed dB margin.
- In the small scene, sweeping the chirp margin from 12 to 20 dB kept ghosts at zero and dense coverage at 77%; sparse coverage stayed at 9/12.
- The CW margin must reject Hamming skirts of strong near returns. In the small scene a 15 dB margin cleared the CW skirt plateau; 12 dB admitted three skirt maxima that were harmless nested keys but still false keys.
- The 100 m scene uses 20 dB on UP/DOWN because the strong car at 20 m creates ~40 dB dynamic range and sidelobe maxima.

### 5.2 The global-statistics cliff

A single global histogram assumes noise occupies a large fraction of the in-band bins. If target density rises further, the band narrows, or diffuse surfaces fill many bins, the median rises into the signal region and the lower-half mode drifts upward. The threshold then climbs and weak targets disappear silently. In the experimental linear-power branch the histogram span itself is `100*mean(P)`, so strong-target energy changes the bin width and mode-bin floor even before thresholding; the same guard principles apply. Practical guards:

- split the band into 4–8 sub-bands with separate median/floor/threshold estimates;
- add an adjacent-peak guard that discards a weak maximum near a stronger peak;
- monitor median-to-floor separation as a health metric.

### 5.3 Pairing sensitivity

Important knobs:

| Knob | Effect |
|---|---|
| `eps_d` / velocity tolerance | Wider gate keeps more wall pairs with bin-quantized velocities but admits more ghosts; narrower gate risks dropping valid pairs. |
| `ang_rel_dB`, `ang_max_pts` | More components capture wider surfaces and same-range moving/static mixtures but increase candidate count and duplicate points. |
| `ang_match_deg` | Smaller values enforce tighter bearing agreement; larger values tolerate component disagreement. |
| Cost weights / threshold | Angle is the dominant discriminator, shape next; threshold controls greedy acceptance. |
| `min_sep` / `lmax_half` | Controls peak multiplicity and adjacent side-lobe sensitivity. |

### 5.4 Known limitations

- The reference pipeline operates on **range peaks, not full range–angle–Doppler cubes**; it cannot recover targets that never form a resolvable range peak.
- In very dense scenes, multiple targets inside one range resolution cell collapse into one range peak unless separated by bearing components.
- One-cycle CW velocity is unambiguous only within the sampling/band limits; check the velocity envelope for the scene.
- Greedy matching is not globally optimal. It is fast and effective because the CW gate removes most candidates; a global assignment could differ in ambiguous clusters.
- The component branch can output multiple points for one true extended surface; this is intended for point-cloud density but means point count is not target count.
- All current evidence is simulation-only; noise is complex AWGN and targets are ideal point/polygon rays. Hardware effects (phase noise, ADC nonlinearity, multipath, calibration errors) are not modeled yet.
- `scratch/processing.m` is experimental and changes frequently; the primary reference is `trapezoid_pairing_100m.m`.

---

## 6. Code map and how to run

All files live under `/home/light/MajorProject/waveform_study`.

| File | Role |
|---|---|
| `trapezoid_pairing_100m.m` | Primary full simulation + component-level pairing reference at 100 m. Base MATLAB. |
| `trapezoid_pairing_sim.m` | Small-scene dense/sparse reference with peak-level pairing; matches the analytic design note. Base MATLAB. |
| `trapezoid_pairing_steps.tex` / `.pdf` | Detailed design note for the small-scene histogram-threshold version. |
| `scratch/trapezoid_fmcw_waveform.m` | Exact optimized waveform signal chain using Phased Array System Toolbox; verifies TX segments, gating, mixing, decimation. |
| `scratch/optimize_upchirp.m` | Waveform optimizer that produced the exact parameters. |
| `scratch/simulation.m` | Toolbox big-six simulation of the current 41-target dense same-range scene at 30 m; saves `simulation_data.mat` (`2048×128` beats, 41-target truth). |
| `scratch/gen_targets.py` / `scratch/targets_scene.m` | Scene generator for 41 targets at `R = 30 m`, angles `-40:2:40°`, permuted velocities `-40:2:40 m/s`. |
| `scratch/processing.m` | Experimental base-MATLAB load-and-process pipeline using saved `simulation_data.mat`; current 2026-12-21 version is linear power with no dB in processing, 200-bin/60× floor histogram thresholding for range spectra, and MATLAB-only 1-D CA-CFAR (`guard=2`, `train=8`, `alpha=8.6388`) for 128-bin angle-profile peaks. |
| `scratch/process_debug.m` | Stale pre-power instrumented copy of `processing.m` (magnitude/dB, `[35,35,40]`, `target_vel(1,:)` truth, overlay figure 9); regenerate before relying on it. |
| `find_doppler_diagonals.py` | Maps a 1-based fftshifted CW Doppler FFT peak index (`DC=1025`) to signed bin/diagonal `d=i-j`, Doppler, velocity, and diagonal cells (local `0..10` table or `--full` `0..1023` grid); `--cpp` exports all-velocity C++ arrays in raw unshifted FFT bin order (`DC=0`); `--header` adds an include guard. |
| `PairProcessorComponent/src/doppler_diagonals.h` | Generated C++ header for all 2048 CW velocity bins; included from `PairProcessorComponent/src/main.h`; regenerate with `find_doppler_diagonals.py --cpp --header`. |
| `PairProcessorComponent/src/processing.cpp` | `pair_picker` walks CW-selected diagonals in the 0..1023 positive beat-bin grid up to Nyquist, checks raw `up_mask`/`down_mask`, and emits raw-bin pairs `(i, j==0 ? 0 : 2048-j)`; backup `processing.cpp.pre_pair_picker.bak`. |
| `same_range_result/`, `dense_same_range_result/` | 6-target and 41-target same-range validation harnesses (old dB/magnitude pipeline) with CSVs, summary logs, SVGs/PNGs and READMEs. |
| `scratch/abs_backup/`, `scratch/power_linear_backup/` | Backups of `processing.m` before power conversion, before dB removal, and before angle CFAR (`processing_pre_cfar.m`). |
| `trapezoid_presentation/` | 12-slide Beamer deck: technique, pair-difference table, validation, LiDAR-vs-radar comparison. |
| `scratch/process_not_greedy.m` | Alternative matching experiment. |
| `Papers/`, `patents/` | Literature and patent context. |

### Run commands

```matlab
% Primary 100 m reference (with figures, saves fig0..fig5 PNGs)
cd /home/light/MajorProject/waveform_study
trapezoid_pairing_100m

% Headless / batch
% shell:
TRAP_NOFIGS=1 matlab -batch "trapezoid_pairing_100m"

% Small-scene dense and sparse
TRAP_NOFIGS=1 matlab -batch "trapezoid_pairing_sim"
TRAP_NOFIGS=1 TRAP_SCENE=sparse matlab -batch "trapezoid_pairing_sim"

% Exact waveform-chain check
TRAP_NOFIGS=1 matlab -batch "run('scratch/trapezoid_fmcw_waveform.m')"

% Toolbox simulation then processing
matlab -batch "run('scratch/simulation.m')"
matlab -batch "run('scratch/processing.m')"

% Doppler peak index -> diagonal cells
python3 find_doppler_diagonals.py 1027
python3 find_doppler_diagonals.py 814 --full
```

`trapezoid_pairing_100m` accepts `TRAP_CAR=<metres>` to move the car; setting `TRAP_NOFIGS=1` skips all plotting.

---

## 7. Mapping to AIE / HLS (planned)

The repository currently contains only Vitis/CMake scaffolding in `aie_component/` and `hls_component/`; no kernel implementation exists yet. The intended hardware split follows the pipeline stages:

1. **Front end / FFT:** per-channel range FFTs for UP, DOWN, CW, plus channel magnitude accumulation (canonical) or channel power `|F|^2` accumulation (experimental 2026-12-21 branch).
2. **Peak detector:** canonical reference: in-band dB conversion, 180-bin histogram update, cumulative median, lower-half mode, threshold compare, local max, min-separation sort. Experimental linear-power branch: 200-bin histogram over `0..100*mean(P)`, mode-bin floor, `60×floor` threshold compare, local max for range spectra; MATLAB-only 1-D CA-CFAR (`guard=2`, `train=8`, `alpha=8.6388`) for 128-bin angle profiles.
3. **CW gate:** for each UP/DOWN pair, compute implied Doppler and compare against CW key list.
4. **Feature extraction:** shape window lookup; angle FFT for surviving peaks; bearing component extraction.
5. **Cost/matching:** candidate cost calculation, threshold filter, ascending sort, greedy resource allocation.
6. **Point assembly:** range/velocity/angle arithmetic and output stream.

Hardware notes:

- Histogram updates are data-dependent writes. A single-write-per-clock FPGA/AIE implementation needs replicated histograms or conflict-free update logic (180-bin dB histogram in canonical reference; 200-bin linear-power histogram in experimental branch).
- The detector can run on the channel-summed spectrum, so its input is only `N_up + N_dn + N_cw` bins, much smaller than the raw 128-channel FFT data.
- The angle FFT is only needed per detected range peak, not for every range bin in the reference algorithm.
- Sorting for min-separation and greedy matching are the main control-heavy stages; small peak counts make them good firmware/software candidates until candidate counts are profiled.
- Fixed-point design must cover dB conversion and exponentiation (`10^(dB/20)`) for the canonical reference, or squaring plus `0..100*mean(P)` range and `60×` floor headroom for the experimental linear-power branch; also cosine costs and threshold comparisons. Keep a bit-exact test path against the chosen MATLAB reference.

---

## 8. Glossary

| Term | Meaning |
|---|---|
| **Trapezoid cycle** | One UP chirp, one CW plateau, one DOWN chirp. |
| **Beat frequency** | Difference between transmitted and received chirp frequency after mixing. |
| **Range beat `f_r`** | Common frequency component of UP and DOWN beats encoding range. |
| **Doppler beat `f_d`** | Signed frequency shift encoding radial velocity. |
| **CW key** | Peak frequency detected on the CW segment, used as a Doppler gate. |
| **CFAR** | Cell-averaging constant false-alarm-rate detector; removed in favor of histogram thresholding in the reference scripts, used only for 128-bin angle profiles in experimental `scratch/processing.m` (2026-12-21, MATLAB only). |
| **Power histogram detector (scratch)** | Experimental 2026-12-21 `power_histogram`: 200 bins over `0..100*mean(P)`, noise floor = most-populated bin centre, threshold = `noise_factor × floor` (current `noise_factor = 60`); applies to UP/DOWN/CW range spectra, no dB in processing. |
| **Angle CFAR (scratch)** | Experimental `cfar_peaks`: 1-D linear-power CA-CFAR on 128-bin angle profiles, `guard=2`, `train=8`, `alpha=8.6388`, local max ±1 / ±3; MATLAB only, C++ unchanged. |
| **Bearing component** | One angle-profile maximum associated with a range peak. |
| **Ghost** | Output point with no true target inside joint range/velocity/angle tolerances. |
| **Coverage** | Fraction of true targets hit by at least one valid output point. |
| **Peak-pair label** | Whether the two parent peaks of a match associate to the same true target beat. |
| **Nyquist range** | Maximum unambiguous range of the FFT/beat geometry. |
