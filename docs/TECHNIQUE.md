# Trapezoidal FMCW LiDAR Pairing Technique

> **Audience:** humans (engineers, reviewers, new contributors).
> **Companion for AI agents:** [`AGENTS.md`](AGENTS.md) — dense, implementation-oriented reference.
> **Status:** algorithm analysis and MATLAB simulation only. No hardware kernel is implemented yet.
> **Source snapshot:** `/home/light/MajorProject/waveform_study`, 2026-12-18. The reference scripts are the source of truth; re-read them before relying on exact scratch parameters.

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
- **Histogram global threshold instead of CFAR.** Peak detection estimates the noise floor from a histogram of the in-band spectrum and adds a fixed dB margin. There are no training cells or guard cells.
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

**Toolbox dense scene (`scratch/gen_targets.py` → `targets_scene.m`)**

- Sensor height `h = 1.5 m`; wall at 60 m, 20 m tall.
- Road 120 targets, wall 170 targets, plus four car silhouettes:
  - car 1 at ~14 m, `−25 m/s`
  - car 2 at ~24 m, `+15 m/s`
  - car 3 at ~36 m, `−10 m/s`
  - car 4 at ~50 m, `+30 m/s`
- 500 targets total, surface IDs `1 = road`, `2 = wall`, `3..6 = cars`.
- Saved to `scratch/targets_scene.m` and loaded by `scratch/simulation.m`.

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
per-RX range FFT + channel-summed magnitude |P[k]|
        │
        ▼
histogram global threshold + local-max peak picking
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

The 100 m reference keeps UP and DOWN spectra on positive frequency axes `0 .. fs`, and shifts the CW spectrum so signed Doppler lies in `[−fs/2, fs/2)`. The experimental `processing.m` branch uses `fftshift` axes for all spectra.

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

**Experimental `scratch/processing.m` variant.** This script is a separate, still-evolving peak-level branch. It uses a 5-bin dB-window correlation (`half_width = 2`), an exponential amplitude cost `1 − exp(−|ΔdB| / 1.0)`, a maximum angle-profile correlation over matched angle peaks, weights `0.55 angle + 0.40 correlation + 0.05 amplitude`, and `cost_threshold = 0.4`. It has not yet ported the component-level matching or verification labels. Treat it as experimental; do not mix its parameters with the reference scripts.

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

In `scratch/processing.m` the signed-axis convention maps to equivalent formulas using shifted bins and `v = lambda/4 * (f_up + f_dn)` because the DOWN beat appears at negative frequency on the two-sided axis.

A single accepted UP/DOWN range pair can therefore emit multiple points at different bearings. This is intentional in the component branch: it lets one extended surface contribute several points and prevents a static range cell from collapsing onto one argmax.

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

### 4.3 Experimental toolbox branch snapshot

The `scratch/simulation.m` + `scratch/processing.m` branch uses a 500-target scene (road 120, wall 170, four cars 65/55/45/45; wall 60 m). With the snapshot parameters `noise_dB = [35, 35, 40]`, `lmax_half = 0`, 5-bin correlation (`half_width = 2`), weights `0.55/0.40/0.05`, `vel_tol_res = 5`, `cost_threshold = 0.4`:

```text
UP peaks 160, DOWN peaks 171, CW peaks 20
Doppler-gated pairs 3979 of 27360
Cost-passing pairs 2106
Greedy matched pairs 150
Angle-matched detection points 143
```

This branch has known intentional design choices: CW peak detection deliberately uses `lmax_half = 0` so every threshold crossing becomes a CW key; `min_sep` and peak sorting are intentionally unused in `processing.m`. The scratch branch also still has stale figure 6/7 range-window constants around 80 m while the current wall is at 60 m. Do not treat those as bugs in the canonical reference scripts.

---

## 5. Tuning, failure modes, and limitations

### 5.1 Threshold margin

- A larger `noise_dB` reduces false peaks from window skirts but can drop weak targets.
- In the small scene, sweeping the chirp margin from 12 to 20 dB kept ghosts at zero and dense coverage at 77%; sparse coverage stayed at 9/12.
- The CW margin must reject Hamming skirts of strong near returns. In the small scene a 15 dB margin cleared the CW skirt plateau; 12 dB admitted three skirt maxima that were harmless nested keys but still false keys.
- The 100 m scene uses 20 dB on UP/DOWN because the strong car at 20 m creates ~40 dB dynamic range and sidelobe maxima.

### 5.2 The global-statistics cliff

A single global histogram assumes noise occupies a large fraction of the in-band bins. If target density rises further, the band narrows, or diffuse surfaces fill many bins, the median rises into the signal region and the lower-half mode drifts upward. The threshold then climbs and weak targets disappear silently. Practical guards:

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
| `scratch/simulation.m` | Toolbox big-six simulation of the 500-target scene; saves `simulation_data.mat`. |
| `scratch/gen_targets.py` / `scratch/targets_scene.m` | Scene generator for road + 4 cars + wall at 60 m. |
| `scratch/processing.m` | Experimental base-MATLAB load-and-process pipeline using saved `simulation_data.mat`. |
| `scratch/process_debug.m` | Instrumented copy of `processing.m` with detailed printed diagnostics and overlay figure 9. |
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
```

`trapezoid_pairing_100m` accepts `TRAP_CAR=<metres>` to move the car; setting `TRAP_NOFIGS=1` skips all plotting.

---

## 7. Mapping to AIE / HLS (planned)

The repository currently contains only Vitis/CMake scaffolding in `aie_component/` and `hls_component/`; no kernel implementation exists yet. The intended hardware split follows the pipeline stages:

1. **Front end / FFT:** per-channel range FFTs for UP, DOWN, CW, plus channel magnitude accumulation.
2. **Peak detector:** in-band dB conversion, histogram update, cumulative median, lower-half mode, threshold compare, local max, min-separation sort.
3. **CW gate:** for each UP/DOWN pair, compute implied Doppler and compare against CW key list.
4. **Feature extraction:** shape window lookup; angle FFT for surviving peaks; bearing component extraction.
5. **Cost/matching:** candidate cost calculation, threshold filter, ascending sort, greedy resource allocation.
6. **Point assembly:** range/velocity/angle arithmetic and output stream.

Hardware notes:

- Histogram updates are data-dependent writes. A single-write-per-clock FPGA/AIE implementation needs replicated histograms or conflict-free update logic.
- The detector can run on the channel-summed spectrum, so its input is only `N_up + N_dn + N_cw` bins, much smaller than the raw 128-channel FFT data.
- The angle FFT is only needed per detected range peak, not for every range bin in the reference algorithm.
- Sorting for min-separation and greedy matching are the main control-heavy stages; small peak counts make them good firmware/software candidates until candidate counts are profiled.
- Fixed-point design must cover dB conversion and exponentiation (`10^(dB/20)`), cosine costs, and threshold comparisons; keep a bit-exact test path against the MATLAB reference.

---

## 8. Glossary

| Term | Meaning |
|---|---|
| **Trapezoid cycle** | One UP chirp, one CW plateau, one DOWN chirp. |
| **Beat frequency** | Difference between transmitted and received chirp frequency after mixing. |
| **Range beat `f_r`** | Common frequency component of UP and DOWN beats encoding range. |
| **Doppler beat `f_d`** | Signed frequency shift encoding radial velocity. |
| **CW key** | Peak frequency detected on the CW segment, used as a Doppler gate. |
| **CFAR** | Cell-averaging constant false-alarm-rate detector; removed in favor of the histogram detector. |
| **Bearing component** | One angle-profile maximum associated with a range peak. |
| **Ghost** | Output point with no true target inside joint range/velocity/angle tolerances. |
| **Coverage** | Fraction of true targets hit by at least one valid output point. |
| **Peak-pair label** | Whether the two parent peaks of a match associate to the same true target beat. |
| **Nyquist range** | Maximum unambiguous range of the FFT/beat geometry. |
