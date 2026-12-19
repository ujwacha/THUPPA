# AGENTS.md — Trapezoidal FMCW LiDAR Technique (Agent Reference)

> **Audience:** AI coding agents and automated maintainers.
> **Purpose:** dense, operational, implementation-level knowledge of the technique, its variants, parameters, invariants, tests, and pitfalls.
> **Human guide:** [`TECHNIQUE.md`](TECHNIQUE.md)
> **Repository:** `/home/light/MajorProject/TrapezoidAlgorithm` (docs live in `docs/`).
> **Reference source snapshot:** `/home/light/MajorProject/waveform_study` as of **2026-12-18**.
> **Status:** algorithm + MATLAB simulation only. `aie_component/` and `hls_component/` are scaffolded Vitis/CMake projects with **no kernel implementation**.

---

## 0. Operating rules for agents

1. **Read the actual source before quoting parameters.** `waveform_study/scratch/processing.m` and related scratch files have been edited repeatedly; exact values can drift. Re-run `grep`/`sed` on disk before coding against them.
2. **Do not bypass gates to make outputs look good.** In particular, never replace `vel_matches`/Doppler gating with `out = true`, never set meaningless tolerances, and never silently drop the CW gate to increase matches.
3. **Respect intentional design decisions in the experimental scratch branch:**
   - CW peak detection in `scratch/processing.m` uses `lmax_half = 0` (every bin over threshold) intentionally to produce enough CW keys.
   - `min_sep` / peak sorting was intentionally removed in that branch.
   - Do not “fix” these without an explicit user request.
4. **Distinguish canonical reference from experimental scratch.**
   - Primary dense-scene reference: `trapezoid_pairing_100m.m` (component-level pairing, 100 m).
   - Small-scene reference matching the design note: `trapezoid_pairing_sim.m` (peak-level pairing, 2–10 m).
   - Experimental toolbox branch: `scratch/simulation.m` → `scratch/processing.m` (500 targets, wall 60 m).
5. **Never claim to have visually inspected figures from a headless sandbox.** GUI `figure` rendering can crash there; validate syntax/numerics via `checkcode` and prefix/headless runs.
6. **Preserve base-MATLAB constraint wherever it applies.** Only `scratch/simulation.m` / `scratch/trapezoid_fmcw_waveform.m` use Phased Array System Toolbox big-six objects; reference scripts and processing algorithms are base MATLAB.

---

## 1. One-paragraph technique summary

A 1550 nm FMCW LiDAR uses **one trapezoidal cycle**: UP chirp, CW plateau, DOWN chirp. Each segment is mixed to a beat signal and processed with per-RX Hamming FFT + channel magnitude sum. The detector estimates a global noise floor from a dB histogram (median, then lower-half mode) and thresholds peaks above floor + fixed margin (replacing CFAR). CW peaks provide Doppler keys; UP/DOWN peak pairs are hard-gated by implied Doppler `(f_up − f_dn)/2`. Surviving pairs are scored via shape, angle-profile, intensity, and width costs and matched greedily ascending by cost. The primary 100 m variant decomposes each range peak into up to four bearing components from its array angle spectrum and matches bearing-consistent components, so one range pair can emit multiple `(R, v, theta)` points. Truth checks (ghost, coverage, peak-pair label, error stat) are verification only.

---

## 2. Repository and source map

### In this repo (`/home/light/MajorProject/TrapezoidAlgorithm`)

| Path | State | Notes |
|---|---|---|
| `docs/TECHNIQUE.md` | present | human guide |
| `docs/AGENTS.md` | present | this file |
| `aie_component/` | scaffold only | `aiecompiler.cfg`, `vitis-comp.json`, `compile_commands.json`, `CMakeLists.txt`; no source kernels |
| `hls_component/` | scaffold only | `hls_config.cfg`, `vitis-comp.json`, `compile_commands.json`; no source kernels |
| `_ide/` | IDE metadata | not algorithmic |

### Reference code under `/home/light/MajorProject/waveform_study`

| File | Role | Key sections (line numbers as of snapshot) |
|---|---|---|
| `trapezoid_pairing_100m.m` | **Primary reference**: 100 m component pipeline, base MATLAB | config: 44–148; scene: 149–225; synth: 226–264; peak detect: 265–287; CW gate: 288–303; features/components: 304–342; cost: 343–398; greedy: 399–424; point/verify: 425–526; figures: 527–663; helpers: 664–869 |
| `trapezoid_pairing_sim.m` | Small-scene dense/sparse reference, peak-level matching | config: 36–121; scene: 122–188; synth: 189–227; detect: 228–250; gate: 251–266; features: 267–288; cost: 289–314; greedy: 315–334; point/verify: 335–417; helpers: 550–698 |
| `trapezoid_pairing_steps.tex` / `.pdf` | Analytic design note for small-scene histogram version | equations, tables, results |
| `scratch/trapezoid_fmcw_waveform.m` | Exact optimized waveform chain using big-6 toolbox objects | config/params: 46–86; TX segments: 87–117; scene: 118–130; big-6: 131–163; reflect/mix/decimate: 164–210; checks: 211–259; figures: 260–303; helper `wrap_phase`: 304 |
| `scratch/optimize_upchirp.m` | Waveform parameter optimizer (`res_req`, `R_req`, `v_max`, `fs_lim`, `N_fft`, `complex_iq`, `gate`, `full_fft`, `cw_res_factor`) | main: 1–552 |
| `scratch/upchirp_optimizer_run.m` | Example optimizer call producing the exact chain parameters | whole file |
| `scratch/simulation.m` | Toolbox big-six simulation of 500-target scene; saves `simulation_data.mat` | whole file |
| `scratch/gen_targets.py` | Generates `targets_scene.m`: road + 4 cars + wall 60 m | whole file |
| `scratch/targets_scene.m` | Generated `3 × 500` `target_pos`, `target_vel`, `surface_id` | do not hand edit |
| `scratch/simulation_data.mat` | Saved `beat_up`, `beat_cw`, `beat_down`, waveform metadata, truth arrays | current snapshot from 2026-12-18 |
| `scratch/processing.m` | Experimental load-and-process pipeline | spectra: 7–69; peaks: 70–96; gating/cost/greedy: 97–219; plots: 220–444; functions: 445–623 |
| `scratch/process_debug.m` | Instrumented `processing.m` + diagnostics + overlay fig 9 (figure 9 added 2026-12-18) | generated/edited from `processing.m`; debug prints before plots; `%% Plot` around 384; `%% Functions` around 609 |
| `scratch/process_not_greedy.m` | Non-greedy matching experiment | do not confuse with `processing.m` |
| `scratch/reference_old_code.m` | Original toolbox reference; context for mixing/decimation/gating conventions | not canonical algorithm |
| `scratch/simulated_parallell.m` | Batched toolbox simulation variant (memory batching) | same numerical intent as `simulation.m` |
| `scratch/vel_cw` helpers etc. | `velocityResolution.m`, `velocityMaximum.m`, `rangeResolution.m`, `rangeMaximum.m` | utility context |
| `Papers/`, `patents/` | Background literature / patent PDFs | not executable |
| `fig*.png`, `table.txt`, `make_table.py` | Generated figures/outputs | may be stale |

---

## 3. Canonical mathematical specification

### 3.1 Waveform and beats

Symbols: `c ≈ 3e8 m/s` (some toolbox code uses `299792458`), `lambda = 1550e-9 m`, `B` sweep bandwidth, `fs` ADC rate, `T_up`, `T_dn`, `T_cw` segment durations, `M=128` ULA elements, `d=lambda/2`.

```text
f_r  = 2 B R / (c T_up)
f_d  = 2 v_r / lambda                 # signed; positive = receding
f_up = f_r + f_d
f_dn = f_r − f_d
f_cw = f_d

R_hat = (f_up + f_dn) c T_up / (4 B)
v_hat = lambda (f_up − f_dn) / 4
θ(q)  = asin(2 q / M)                 # q = −M/2 .. M/2−1 after fftshift
ΔR    = c / (2 B)
R_nyq = c fs T_up / (2 B)
```

One-cycle velocity envelope used in checks:

```text
v_max(R) = (lambda fs / 2) * min(R/R_nyq, 1 − R/R_nyq)
```

Important sign-convention split:

- **`trapezoid_pairing_100m.m` / `trapezoid_pairing_sim.m`:** UP and DOWN spectra are on positive axes `0..fs`; `f_up=f_r+f_d`, `f_dn=f_r−f_d`; CW is fftshifted to signed `[-fs/2, fs/2)`.
- **`scratch/processing.m`:** all spectra are fftshifted to signed axes; DOWN beat is negative for positive range. Pair velocity is `v_pair = lambda/4 * (f_up_bin + f_down_bin)` and range uses `(f_up_bin − f_down_bin)/2`. Angle helper uses negative `asind` sign. Do not mix formulas across branches.

### 3.2 Synthesis (reference scripts)

```text
t          = (0:N−1)' / fs
E          = exp(j 2π t f_beat)                    # N × Nt
steer      = cos(theta) .* exp(j π m sin(theta))  # M × Nt, m=0..M−1
Amp        = refl .* (R_ref / r).^2                # refl log-normal dB spread
x          = E * ((Amp .* exp(j phi)).' * steer.') # N × M
x          = x + noise_sigma*(randn + 1j*randn)
w          = 0.54 − 0.46 cos(2π (0:N−1)'/(N−1))   # Hamming, no toolbox
Sf         = fft(x .* w, [], 1)                   # N × M complex range FFT
P          = sum(abs(Sf), 2)                      # N × 1 channel-summed magnitude
f_axis     = (0:N−1)' * (fs/N)
```

- `noise_sigma = 1 / sqrt(2 * 10^(SNR_dB/10))`.
- `u = p / ||p||_2`; `v_rad = v · u`; `f_d = 2 v_rad / lambda`.
- 100 m ref: `SNR_dB=30` at `R_ref=10`; `refl_std_dB=4`.
- Small-scene: `SNR_dB=20` at `R_ref=10`; `refl_std_dB=4`. (The TeX note describes 20 dB and 4 dB; verify code if changed.)
- 100 m CW is **full 9800-point** FFT at `fs=0.98 GS/s`; `P_cw=fftshift(P_cw_raw)`; `f_axis_cw=((0:Ncw−1)' − floor(Ncw/2))*(fs/Ncw)`.

### 3.3 Histogram detector (`detect_peaks`)

Given one channel-summed spectrum `P`, frequency axis `f_axis`, config `pc`:

```text
band = (f_axis >= pc.fmin) & (f_axis <= pc.fmax)    # fallback: all bins if empty
Pmax = max(P); if Pmax <= 0 -> no peaks
Y = 20*log10(P/Pmax + eps)
v = clip(Y(band), pc.hist_lo_dB, pc.hist_hi_dB)
edges = linspace(hist_lo_dB, hist_hi_dB, hist_bins+1)
cnt = histcounts(v, edges)

# median from cumulative histogram, linear interpolation in median bin
C = cumsum(cnt); k = first index C >= tot/2
w = (tot/2 − C_before(k)) / max(cnt(k),1)
med_dB = edges(k) + w*(edges(k+1)−edges(k))

# noise floor = mode of bins whose lower edge < median
sub = cnt; sub(edges(1:end−1) >= med_dB) = 0
km = argmax(sub)
delta = 0.5*(sub(km−1)−sub(km+1)) / (sub(km−1)−2*sub(km)+sub(km+1))  # if denom ≠ 0
floor_dB = 0.5*(edges(km)+edges(km+1)) + delta*binw

thr_dB  = floor_dB + pc.noise_dB
thr_amp = Pmax * 10^(thr_dB/20)

# candidate: local max over ±pc.lmax_half and P(k) > thr_amp
# plateau bins all pass (comparison is >= max over window incl. self)
cand = find(P >= max(P(window(k))) and P > thr_amp)

# min-separation filter strongest-first:
sort cand by P descending
keep = []
for k in cand_sorted:
    if keep empty or all(abs(keep − k) >= pc.min_sep):
        keep.append(k)
keep = sort(keep)                        # ascending bin order
keep = keep[f_axis(keep) in [fmin, fmax]]

# width: half = 0.5*P(k); count contiguous neighbors with P > half, up to 10 each side; width = 1 + left + right
```

`make_pk` stores `bins, f, amp, med_dB, noise_dB (=floor_dB), thr_dB, hist_counts, hist_edges, width`.

### 3.4 CW Doppler gate

```text
f_hat(i,j) = (f_up,i − f_dn,j) / 2
gate(i,j)  = min_q |f_hat(i,j) − f_cw,q| < eps_d
eps_d      = 3.0e6 Hz
C(~gate)   = Inf
```

`nCand = numel(pk_up)*numel(pk_dn)`. 100 m run: 49×47=2303 → 270 gated (11.72%). Small dense: 30×32=960 → 61 (6.35%). Small sparse: 15×18=270 → 26 (9.63%).

### 3.5 Per-peak features

```text
Shape:   W=5 window centered at peak bin, zero-padded at edges
         SU(i,:) = extract_window(P_up, k_i, W)
         Cshape = 1 − (SU * SD.') ./ max(sqrt(sum(SU.^2,2)*sum(SD.^2,2).'), eps)
         # NOTE: comment in code says "squared", but code is ordinary cosine distance (no square).

Angle:   w_ang = 0.5 − 0.5 cos(2π (0:M−1)'/(M−1))     # Hann across array
         x_i   = Sf(pk_bin_i, :).'                     # M×1 complex range-FFT row
         ang_i = abs(fftshift(fft(x_i .* w_ang)))      # M×1
         q_ang = (-M/2 : M/2−1)'
         ang_axis = asind(2*q_ang/M)
         Cangle = 1 − (angU.' * angD) ./ max(sqrt(sum(angU.^2,1).' * sum(angD.^2,1)), eps)

Intensity: AU = pk_up.amp; AD = pk_dn.amp
           Cint = abs(AU − AD.') ./ max(max(AU, AD.'), eps)

Width:     WU = pk_up.width; WD = pk_dn.width
           Cwidth = abs(WU − WD.') ./ max(max(WU, WD.'), eps)
```

Bearing components in `trapezoid_pairing_100m.m` (`angle_comps(a, min_sep, rel_dB, max_pts)`):

```text
a = |angle profile|(:);  sd = 20*log10(a/max(a) + eps)
order = argsort(sd) descending
for k in order:
    stop if sd(k) < −rel_dB or len(q) >= max_pts
    add k and sd(k)
    mark used(k−min_sep+1 .. k+min_sep−1)   # clipped to [1, M]
```

With defaults `ang_rel_dB=12`, `ang_min_sep=1`, `ang_max_pts=4`: `min_sep=1` marks only selected bin itself, so adjacent bins are allowed; `min_sep=2` enforces at least 2-bin spacing. Each peak stores `compU{i}.q` (M-bin indices) and `.lev` (dB levels).

### 3.6 Cost and matching

**Peak-level (small-scene):**

```text
C = 0.35 Cshape + 0.40 Cangle + 0.15 Cint + 0.10 Cwidth
C(~gate) = Inf
candidates: finite pairs with C < cost_thresh = 0.60
sort candidates by C ascending
greedy: accept (i,j) if row_used(i)==false and col_used(j)==false; mark both true
```

**Component-level (100 m reference):**

For each gated peak pair `(i,j)`, each UP component `(i,a)`, each DOWN component `(j,b)`:

```text
dth = |ang_axis(compU{i}.q(a)) − ang_axis(compD{j}.q(b))|
if dth > ang_match_deg (=2.0 deg): skip
C_comp = 0.35*Cshape(i,j) + 0.15*Cint(i,j) + 0.10*Cwidth(i,j)
       + 0.40*(0.5*Cangle(i,j) + 0.5*min(1, dth/ang_match_deg))
```

Candidate list stores `(pi, pa, pj, pb, pc)`; greedy uses expanded slots:

```text
slotU = (pi−1)*ang_max_pts + pa
slotD = (pj−1)*ang_max_pts + pb
sort candidates by pc ascending
accept if ~usedU(slotU) && ~usedD(slotD); mark both used
```

Output match tuple: `(i_up, comp_up, j_dn, comp_dn, cost)`.

### 3.7 Point reconstruction

Component branch (`trapezoid_pairing_100m.m`):

```text
R_hat(p) = (pk_up.f(i) + pk_dn.f(j)) * c * T_up / (4 B)
v_hat(p) = lambda * (pk_up.f(i) − pk_dn.f(j)) / 4
theta(p) = 0.5*(ang_axis(compU{i}.q(a)) + ang_axis(compD{j}.q(b)))
level(p) = 0.5*(compU{i}.lev(a) + compD{j}.lev(b))
```

Peak branch (`trapezoid_pairing_sim.m`):

```text
f_r = (f_up + f_dn)/2;  f_d = (f_up − f_dn)/2
R_hat = f_r * c * T_up / (2 B)
v_hat = lambda * f_d / 2
theta_hat = ang_axis(argmax(angU(:,i)))     # UP profile argmax only
```

### 3.8 Verification

```text
tol_R = 0.15 m; tol_v = 5.0 m/s; tol_theta = 3.0 deg; peak_label_bins = 3
normalized distance d(p,t) = max(|R_hat−r_t|/tol_R, |v_hat−v_t|/tol_v, |theta_hat−theta_t|/tol_theta)
nearest truth = argmin_t d(p,t)
ghost if min_t d(p,t) > 1
covered(t) if any_p d(p,t) <= 1
label each peak = nearest true beat f within peak_label_bins * (fs/N) frequency tolerance
match status:
  correct    if both parent peaks labeled and labels equal
  mispaired  if both labeled and labels differ
  unlabelled if either parent has no label
```

Error stats `|dR|`, `|dv|`, `|dtheta|` are computed against nearest truth for non-ghost points (mean/max). Note `status` is computed for every match, including ghosts, though ghost count is separate.

---

## 4. Parameter tables (exact snapshot)

### 4.1 `trapezoid_pairing_100m.m`

| Parameter | Value |
|---|---|
| `lambda`, `c` | `1550e-9`, `299792458` |
| `cfg.B`, `cfg.fs` | `2.907e9`, `0.98e9` |
| `cfg.Tup`, `cfg.Tdown`, `cfg.Tcw` | `2.09e-6`, `2.09e-6`, `10.0e-6` |
| Derived samples | `Nup=Ndn=2048`; `Ncw=9800` |
| `cfg.M`, `cfg.d` | `128`, `lambda/2` |
| `cfg.N_targets` | `100` |
| `cfg.Dc` | `20`; override env `TRAP_CAR` |
| Scene | `h=1.5, D=100, Hw=6.0, Hc=1.45`; `V_road=0, V_wall=0, V_car=30`; theta `-12° .. atan2(Hw-h,D)−1e-6` |
| `cfg.SNR_dB`, `cfg.R_ref`, `cfg.refl_std_dB` | `30`, `10`, `4` |
| `pc_up` / `pc_dn` | `hist_bins=180`, span `-100..5`, `noise_dB=20`, `min_sep=3`, `lmax_half=2`, `fmin=20e6`, `fmax=0.96*fs` |
| `pc_cw` | same except `noise_dB=15`, `min_sep=2`, `lmax_half=2`, `fmin=-0.25*fs`, `fmax=0.25*fs` |
| `eps_d` | `3.0e6` Hz |
| `Wshape` | `5` |
| `cost_thresh` | `0.60` |
| `w_shape`, `w_angle`, `w_int`, `w_width` | `0.35, 0.40, 0.15, 0.10` |
| `ang_rel_dB`, `ang_min_sep`, `ang_max_pts`, `ang_match_deg` | `12`, `1`, `4`, `2.0` |
| `tol_R`, `tol_v`, `tol_th`, `peak_label_bins` | `0.15`, `5.0`, `3.0`, `3` |
| `cfg.save_figs` | `true`; writes `fig0..fig5` PNGs next to cwd |
| Figure skip env | `TRAP_NOFIGS=1` |

### 4.2 `trapezoid_pairing_sim.m`

| Parameter | Value |
|---|---|
| `B`, `fs` | `6.0e9`, `1.0e9` |
| `Tup`, `Tdown`, `Tcw` | `0.8e-6`, `0.8e-6`, `4.0e-6` |
| Samples | `Nup=Ndn=800`, `Ncw=4000` |
| `M`, `d` | `128`, `lambda/2` |
| Scene | `h=1.5, D=10, Hw=3.5, Dc=5, Hc=1.4`; `V_road=0, V_car=150, V_wall=-120`; theta `-50° .. atan2(Hw-h,D)`; dense 100 rays or sparse 12 via `TRAP_SCENE=sparse` |
| `SNR_dB`, `R_ref`, `refl_std_dB` | `20`, `10`, `4` |
| `pc_up`/`pc_dn` | 180 bins, `-100..5`, `noise_dB=16`, `min_sep=3`, `lmax_half=2`, band `5e6..0.70*fs` |
| `pc_cw` | `noise_dB=15`, `min_sep=2`, `lmax_half=2`, band `-0.25*fs..0.25*fs` |
| Pairing | `eps_d=3e6`, `Wshape=5`, `cost_thresh=0.60`, weights `.35/.40/.15/.10` |
| Tolerances | `tol_R=0.15`, `tol_v=5.0`, `tol_th=3.0`, `peak_label_bins=3` |
| Figure skip env | `TRAP_NOFIGS=1` |

### 4.3 Exact optimized waveform/chain

From `scratch/optimize_upchirp.m` / `trapezoid_fmcw_waveform.m` / `simulation.m`:

| Parameter | Value |
|---|---|
| Design inputs | `res_req=0.1 m`, `R_req=100 m`, `v_max=30 m/s`, `fs_lim=[100e6,1e9]`, `N_fft=2048`, `complex_iq=true`, `gate=true`, `full_fft=true`, `cw_res_factor=2`, objective `fastest` |
| `c`, `lambda`, `fc` | `3e8`, `1550e-9`, `c/lambda` |
| `fs_tx` | `5e9` Hz |
| `D_up/D_cw/D_dn` | `5/10/5` |
| ADC rates | `fs_adc_up=fs_adc_dn=1e9`, `fs_adc_cw=0.5e9` |
| `tau_g` | `2*R_req/c` |
| `N_guard_up`, `N_up_adc`, `T_up` | `667`, `3382`, `3.382e-6` (same for DOWN) |
| `N_guard_cw`, `N_cw_adc`, `T_cw` | `333`, `2714`, `5.428e-6` |
| `B` | `2.47705078125e9` |
| TX samples | `N_up_tx=N_dn_tx=16910`, `N_cw_tx=27140` @5 GHz |
| Gate slices | UP/DOWN `668:2715` (2048 samples); CW `334:2381` (2048 samples) |
| TX chirps | `phased.FMCWWaveform` UP `0→B`, DOWN `B→0`, CW tone at `B`; each phase 0 independently |
| Big-6 sim | `phased.Transmitter(Gain=230, PeakPower=2000)`, isotropic TX, ULA128 cosine, FreeSpace two-way, RadarTarget RCS 1, ReceiverPreamp gain20 NF20 |
| Mixing | `beat_full = sig .* conj(s_received)`; decimate `beat_full(1:D:end,:)`; keep gated slice |
| `simulation.m` scene | generated 500 targets (road 120, wall 170, 4 cars 65/55/45/45), wall 60 m/H20, cars at 14/24/36/50 m with v `-25/+15/-10/+30` |
| `simulation.m` output | `simulation_data.mat` variables `beat_up, beat_cw, beat_down, fs_adc_up, fs_adc_cw, fs_tx, N_fft, M, B, T_up, T_dn, T_cw, lambda, c, target_pos, target_vel, surface_id`; each beat `2048×128` |

### 4.4 Experimental `scratch/processing.m` snapshot (changes often)

| Item | Current snapshot value |
|---|---|
| Data | `simulation_data.mat` (`N=2048, M=128`, 500 targets) |
| Spectra | per-RX `abs(fft(beat .* hamming(N)))`, channel sum; fftshifted axes in MHz; CW fs=0.5 GHz; UP/DOWN fs=1 GHz |
| 2D map | `range_angle_up = fftshift(fft2(beat_up .* hamming(N)), 1)`; same down/cw |
| Histogram | 180 bins, `-120..0 dB`; `histogram_stats` median = `median(vals_dB)` (all bins), floor = max-count center below median; no interpolation in this branch |
| `noise_dB` | `[35, 35, 40]` (UP/DOWN/CW) |
| Peak search | `lmax_half=0`, `min_sep=3` dead; `pk_up=find_peaks(up_dB, thresh_up, 0)`, same down, CW `...,0`; `find_peaks` returns all bins `> threshold` (local max trivial self)` |
| CW velocity axis | `vel_cw = lambda * (f_cw(pk_cw) * 1e6) / 2` (f_cw in MHz) |
| `vel_matches` | hardcodes `N_fft=2048`, `fs_up=1e9`, `fs_cw=0.5e9`, `vel_tol_res=5`; `dv=5*lambda/2*(0.5e9/2048) ≈ 0.946 m/s`; `f_up_bin=(ind−1−N/2)*fs_up/N`; `f_down_bin` same; `v_pair=lambda/4*(f_up_bin+f_down_bin)`; accepts if `any(abs(vel_peaks−v_pair)<=dv)` |
| Correlation | `correlation_five`: `half_width=2`, up to 5 bins, cosine of dB values `sum(up.*down)/sqrt(sum(up^2)*sum(down^2))`; `corcost=1−cor` |
| Amplitude cost | `amp_cost = 1 − exp(−abs(up_dB−down_dB)/1.0)` |
| Angle correlation | `ang_correlation_five`: row magnitude → dB → histogram floor+20 dB threshold → local max half-width 1 → match peaks within ±1 bin → max `correlation_five` of matched dB angle profiles; `ang_cost=1−ang_cor` |
| Total cost | `0.55*ang_cost + 0.40*cor_cost + 0.05*amp_cost`; threshold `0.4` |
| Greedy | peak-level; `cp_q` cells `[up_bin, dn_bin, cost]`; sort by cost; accept if `~used_up && ~used_down` using `N`-length masks |
| Detection pass | per matched pair recompute angle row profiles, histogram floor +20 threshold (floor floor `max(...,-20)`), local max half-width 3, pair angle peaks within ±1 bin, parabolic interpolation in dB, average both angles via `angle_from_shifted_bin = −asind(2*(idx_ref−1−M/2)/M)` |
| Snapshot result | peaks 160/171/20; Doppler-pass 3979/27360; cost-pass 2106; greedy 150; angle-matched points 143 |
| Known stale plot bug | Figures 6/7 still hardcoded around 80 m (`r_lo=79`, `r_hi=83`, nearest 80 m) though current wall is 60 m (and fig8 nearest 30 m). Do not treat as intended. |
| Intentional design decisions | CW `lmax_half=0`; `min_sep`/peak sorting removed per user |
| `process_debug.m` extras | prints load/peak lists/settings/CW keys/Doppler and cost stats/greedy diagnostics/matched table/per-match angle details/final table/truth summary; adds overlay figure 9: gray truth dots + velocity-colored processed points with black edges; existing logic otherwise unchanged |

---

## 5. Data structures and dimensions

### Reference 100 m script

| Variable | Shape/type | Meaning |
|---|---|---|
| `theta`, `th` | `1×100` | scan angles deg/rad |
| `r_true`, `surf_id` | `1×100` | true range and surface id (1 road, 2 wall, 3 car) |
| `target_pos`, `target_vel` | `3×100` | truth position/velocity |
| `v_rad`, `f_d_true` | `1×100` | radial velocity and Doppler frequency |
| `P_up`, `P_dn`, `P_cw` | `N×1` | channel-summed spectra |
| `Sf_up`, `Sf_dn` | `N×M` complex | per-channel range FFT |
| `f_axis_up`, `f_axis_dn` | `N×1` | positive beat frequency axes |
| `f_axis_cw` | `Ncw×1` | signed shifted Doppler axis |
| `pk_up`, `pk_dn`, `pk_cw` | struct | `.bins, .f, .amp, .width, .med_dB, .noise_dB, .thr_dB, .hist_counts, .hist_edges` |
| `gate` | `nU×nD` logical | CW gate |
| `SU`, `SD` | `nU×5`, `nD×5` | shape windows |
| `angU`, `angD` | `M×nU`, `M×nD` | angle profiles |
| `compU`, `compD` | cell(n,1) | each `.q` (bin indices), `.lev` (dB) |
| `C` | `nU×nD` | total cost, `Inf` outside gate |
| `matches` | `nM×5` | `[i_up, comp_up, j_dn, comp_dn, cost]` |
| `R_hat`, `v_hat`, `th_hat`, `pt_lev` | `nP×1` | reconstructed points |
| `err_R`, `err_v`, `err_th`, `is_ghost`, `best_t`, `status` | `nP×1` | verification |

### Small-scene script

`matches` is `nM×3 = [i_up, j_dn, cost]`; no components. `R_hat`, `v_hat`, `th_hat` computed directly from matched peaks; `theta` from `argmax(angU)`.

### Toolbox processing branch

| Variable | Shape | Notes |
|---|---|---|
| `beat_up`, `beat_down` | `2048×128` complex | gated ADC samples after mixing/decimation |
| `beat_cw` | `2048×128` complex | gated CW |
| `up_spec`, `down_spec`, `cw_spec` | `N×1` | channel-summed magnitudes, later fftshifted |
| `range_angle_up/down` | `N×M` complex | `fftshift(fft2(beat .* hamming), 1)` |
| `pk_up/down/cw` | `1×n` bin vectors | indices into shifted spectra |
| `vel_cw` | `1×nC` | `lambda*f_cw(pk_cw)/2` |
| `matched` | `nM×3` | `[up_bin, down_bin, cost]` (fftshifted indices) |
| `target_points` | `nM×3` | `[range_m, v_mps, cost]` |
| `det_angle_deg`, `det_range_m`, `det_vel_mps`, `det_cost` | column vectors | final angle-matched points |

---

## 6. Regression reference values

### 6.1 100 m component reference (`TRAP_NOFIGS=1 matlab -batch "trapezoid_pairing_100m"`)

```text
lambda = 1550 nm, B = 2.907 GHz, fs = 0.980 GS/s
T_up = 2.090 us (2048 samp), T_down = 2.090 us (2048 samp), T_cw = 10.000 us (9800 samp)
dR = 5.156 cm, R_nyq = 105.61 m
Scene (100 rays): road/wall/car = 59/19/22; angles ~ -12..2.6 deg; ranges 7.2..100 m; v ~0..30 m/s
UP   : median -70.4 dB, floor -71.0 dB, thr -51.0 dB -> 49 peaks
DOWN : median -69.9 dB, floor -70.5 dB, thr -50.5 dB -> 47 peaks
CW   : median -85.6 dB, floor -85.8 dB, thr -70.8 dB -> 4 peaks
candidate pairs: 270 of 2303 (11.72%)
angle components: 139 UP, 138 DOWN
finite candidate pairs: 270; cost min 0.000, median 0.151, max 0.686
bearing-consistent pair candidates: 1569
points (component matches): 135 (threshold 0.60)
ghosts: 0
points by surface: road 121, wall 3, car 11
peak-pair labels: correct 127, mispaired 8, unlabelled 0
true targets covered: 93/100 (93.0%)
|dR| mean/max: 0.012/0.028 m
|dv| mean/max: 0.016/0.326 m/s
|dtheta| mean/max: 0.615/1.266 deg
```

### 6.2 Small-scene dense / sparse

```text
# dense
UP   : median -60.4, floor -67.6, thr -51.6 dB -> 30 peaks
DOWN : median -63.8, floor -67.6, thr -51.6 dB -> 32 peaks
CW   : median -92.2, floor -93.4, thr -78.4 dB -> 11 peaks
candidate pairs: 61 of 960 (6.35%)
matches: 30 (threshold 0.60); ghosts 0
labels: correct 26, mispaired 3, unlabelled 1
covered: 77/100; |dR| .011/.120 m; |dv| .024/.366 m/s; |dtheta| .300/1.951 deg

# sparse (TRAP_SCENE=sparse)
UP   : median -66.2, floor -70.9, thr -54.9 dB -> 15 peaks
DOWN : median -67.7, floor -70.7, thr -54.7 dB -> 18 peaks
CW   : median -85.0, floor -85.2, thr -70.2 dB -> 7 peaks
candidate pairs: 26 of 270 (9.63%)
matches: 14; ghosts 0; labels: 9 correct / 0 mispaired / 5 unlabelled
covered: 9/12; |dR| .044/.116 m; |dv| .030/.242 m/s; |dtheta| .160/.410 deg
```

### 6.3 Experimental toolbox branch snapshot

```text
500 targets; wall 60 m; 4 cars; 2048×128 beat data
Peaks: UP 160, DOWN 171, CW 20
Doppler-gated pairs: 3979 / 27360
Cost-passing pairs: 2106
Greedy matched pairs: 150
Angle-matched detection points: 143
Accepted-pair mean costs: cor .9056, corcost .0944, amp .8569, angcor .9528, angcost .0472
Doppler-passed cost min/median/max: .00217/.23057/.82911
```

If `scratch/processing.m` changes, regenerate these values; do not assert them as invariant for that branch.

---

## 7. Commands and validation

```bash
cd /home/light/MajorProject/waveform_study

# 100 m canonical reference, headless
TRAP_NOFIGS=1 matlab -batch "trapezoid_pairing_100m"

# car at 70 m
TRAP_NOFIGS=1 TRAP_CAR=70 matlab -batch "trapezoid_pairing_100m"

# small scene
TRAP_NOFIGS=1 matlab -batch "trapezoid_pairing_sim"
TRAP_NOFIGS=1 TRAP_SCENE=sparse matlab -batch "trapezoid_pairing_sim"

# exact waveform chain
TRAP_NOFIGS=1 matlab -batch "run('scratch/trapezoid_fmcw_waveform.m')"
# optimizer run
matlab -batch "run('scratch/upchirp_optimizer_run.m')"

# toolbox simulation + processing
matlab -batch "run('scratch/simulation.m')"
matlab -batch "run('scratch/processing.m')"

# static syntax/lint without plotting
matlab -batch "checkcode('scratch/process_debug.m')"
```

**Headless validation trick used in prior work:** split a script at `%% Plot` (keep prefix) and append `%% Functions`; replace `script_dir = fileparts(mfilename('fullpath'));` with absolute path; run only that prefix to avoid GUI figure creation. `checkcode` catches syntax errors but will also report many pre-existing style warnings (`variable appears to change size`, suppressed analyzer messages); do not treat those as parse failures.

**Sandbox graphics caveat:** `matlab -batch` figure creation may fail with `QFontDatabase: Must construct a QGuiApplication...` or Qt authorization warnings. Numeric prefix validation is reliable; figure appearance is not verified headlessly.

---

## 8. Pitfalls / gotchas checklist

1. **Two definitions of “correlation”**:
   - Primary 100 m / small-scene: linear magnitude windows/profiles + cosine distance.
   - Experimental `processing.m`: dB-valued windows + cosine; amplitude exponential cost; angle correlation maximum over matched angle peaks.
   - `correlation_five` must keep `half_width = 2`; `0` degenerates to `sign(ab)` (~+1 for all negative dB windows) and makes `cor_cost ≈ 0`.
2. **`trapezoid_pairing_100m.m` cost comment says “squared” but code does not square.** Preserve current behavior unless explicitly fixing; it is normalized cosine distance.
3. **Angle sign conventions differ** between reference scripts (`asind(2q/M)`) and `processing.m` (`−asind(2k/M)`). Match the simulation/code branch you are editing.
4. **CW segment length differs**: 100 m reference uses 9800-point full CW FFT; optimized toolbox chain gates to 2048; processing loads gated 2048×128 data.
5. **Doppler sign differs**: positive `f_dn=f_r−f_d` on positive axes vs negative down beat on signed axes. The pairing reconstruction must use the branch's signed formula.
6. **`min_sep` / local-max semantics**: default `ang_min_sep=1` allows adjacent angle bins; `2` forbids adjacent. Peak detector `min_sep` is ignored in `processing.m` by design.
7. **CW gate is hard**: non-gated pairs have `C=Inf`; never soften or bypass to inflate matches.
8. **Greedy is not globally optimal**: sorted cost order and resource masks define deterministic output; ties depend on `sort` / `find` order.
9. **Truth scoring is verification only**: do not feed truth ranges/velocities/angles back into gating/features.
10. **Peak-pair labels can be “unlabelled”** when merged peaks sit farther than 3 bins from any true beat; this is expected on dense scenes.
11. **Multiple points per truth are intentional** in the component branch; point count ≠ target count. `npair` reports multi-bearing range pairs.
12. **Stale plot constants** in `processing.m` fig 6/7 around 80 m while wall is 60 m; not intentional algorithm behavior. `process_debug.m` overlay fig 9 was added separately.
13. **User edits files between turns**: re-check `processing.m` timestamp/content before regenerating `process_debug.m` or quoting scratch results.
14. **`trapezoid_pairing_100m.m` uses `cfg.save_figs = true`**; headless runs with figures disabled don't save thanks to enclosing `if do_figs`; interactive runs write PNGs to cwd.
15. **Scene coordinates are sensor-relative**: `y=0` ground maps to `-h` in sensor frame; `ray_polygon` returns `Inf` for misses; nearest surface wins (true occlusion).
16. **`trapezoid_pairing_sim.m` sparse mode** subsamples the 100-ray scene via `unique(round(linspace(1,100,12)))`; counts may differ slightly if source scene changes.

---

## 9. Hardware / AIE-HLS implementation guidance (not yet built)

Current repo scaffolding only. If implementing, preserve algorithmic semantics and build a bit-exact test path.

### Stage mapping

| Stage | Input → Output | Parallelism / notes |
|---|---|---|
| Range FFT | `2048×128` complex beat per segment → `F` per channel | FFT front end; 3 segments; streaming/tiled |
| Channel sum | `|F|` sum across 128 RX → `P[k]` | accumulator, vector reduction |
| Histogram detector | in-band `P[k]` → dB, histogram, median/floor, threshold, peaks | data-dependent histogram writes; replicate histograms or conflict-free update; 180 bins; scan cheap |
| Features | peak bins → 5-bin windows, angle FFT rows, widths, intensity | angle FFT only per peak; M=128 |
| CW gate | UP×DOWN pairs + CW keys → boolean mask | `nU×nD` small; compare implied Doppler to keys; eps 3 MHz |
| Cost | gated pairs/components → cost | fixed-point sqrt/division considerations; weights fixed |
| Greedy | candidate list sorted cost → resource mask | control-heavy; sort + allocation; candidates small (e.g. 1.5k) |
| Point assemble | match tuple → R/v/theta | arithmetic; verification optional/offline |

### Implementation cautions

- Histogram update: `hist[bin]++` with data-dependent bin index cannot sustain one update/clock on a single simple memory port without replication, banking, or multi-cycle update; measure throughput against FFT front end.
- Histogram scan: median via cumulative count + lower-half mode needs 180-bin pass; easy in logic/DSP.
- `dB` conversions and `10^(dB/20)` need adequate fixed-point range/precision or LUT; keep offsets relative to `Pmax` as in reference.
- Angle spectra need complex storage for rows at detected peak bins only; storing full range-angle cube defeats the architecture advantage.
- Cost matrix can be sparse via CW gate; compute only gated pairs.
- Sorting `K` candidates can be done with bitonic/merge network if `K` bounded; confirm max `K` on target scenes before fixing size.
- Keep `ang_max_pts=4`, `M=128` bounds; expanded slot resource masks size `nU*4`, `nD*4`.
- Maintain a MATLAB golden-vector harness (`simulation.m`/reference) comparing peak bins, gate mask, candidate costs, match tuples, reconstructed points for fixed rng seed.

### Open questions / risks

- Need finalize target platform numeric formats and throughput targets.
- Need port component branch versus peak-only branch; primary reference is component branch.
- Need validate robustness under non-AWGN noise, phase noise, calibration errors, multipath; current simulation is ideal.
- Need decide whether one cycle total time (~? for 100 m: 2.09+10+2.09 = 14.18 µs for reference script; exact optimized chain 3.382+5.428+3.382 = 12.192 µs) meets frame-rate budget.
- Need resolve scratch `processing.m` stale figures / experimental drift before using it as golden source.

---

## 10. Quick lookup / glossary

| Term | Definition |
|---|---|
| **Trapezoid cycle** | one UP sweep + CW plateau + DOWN sweep |
| **`f_r`, `f_d`, `f_up`, `f_dn`, `f_cw`** | range beat, signed Doppler beat, UP beat, DOWN beat, CW signed Doppler |
| **`R_nyq`** | `c fs T_up / (2 B)` |
| **Histogram detector** | histogram median → lower-half mode noise floor → floor + `noise_dB` threshold |
| **CW key** | frequency of a detected CW peak, gating UP/DOWN implied Doppler |
| **`eps_d`** | CW gate half-width, 3 MHz |
| **Shape cost** | 5-bin spectral cosine distance |
| **Angle cost** | 128-channel angle-profile cosine distance |
| **Bearing component** | angle-profile maximum attached to a range peak (up to 4) |
| **`ang_match_deg`** | max UP/DOWN component bearing difference, 2° |
| **Ghost** | point with no truth inside tolerance box |
| **Coverage** | fraction of true targets hit by ≥1 valid point |
| **Peak-pair label** | whether parent UP/DOWN peaks carry same nearest-truth label |
| **AIE / HLS** | AMD Vitis AI Engine / high-level synthesis target scaffolds in this repo |

---

## 11. Minimal agent checklist before modifying code

- [ ] Read current source file (not just docs) and confirm parameter values.
- [ ] Identify which branch you are changing: 100 m component reference, small-scene peak reference, or experimental toolbox branch.
- [ ] Preserve hard CW gate and intentional scratch design choices unless user explicitly changes them.
- [ ] Check sign conventions for DOWN beat and angle axis.
- [ ] Update both the algorithm and its verification expectations if a parameter changes.
- [ ] Run headless reference command; confirm ghost count / coverage / peak counts or report new values.
- [ ] If touching plots, verify syntax with `checkcode`; remember headless GUI may not render.
- [ ] Do not write generated artifacts into source tree unless requested; keep temp scripts under `/tmp/opencode` if sandboxed.
- [ ] Record any new parameter/semantic decision in `docs/TECHNIQUE.md` and this file.
