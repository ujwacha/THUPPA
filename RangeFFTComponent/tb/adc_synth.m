% adc_synth.m
% Raw ADC synthesis for FPGA AIE DSP pipeline verification.
% Outputs (written next to this script):
%   input.bin   packed cint16 ADC samples
%   golden.bin  reference detection points per time frame
%   truth.bin   true scene target points per time frame
%   truth.mat   scene truth and synthesis metadata
%
% Shared waveform/detector/angle/cost parameters are read from
%   THUPPA/thuppa_config.cfg
% (with built-in defaults matching the hardware constants in
% common/thuppa_config.h).  Range/angle sizes come from thuppa_config.cfg:
%   N_fft        : samples (range bins) per beat.
%   M            : RX elements/ULA channels; must equal angle_fft_len.
% Testbench frame count is configured in tb_config.txt:
%   frames       : number of time frames.
%   aie_channels : kept for testbench compatibility; must match M.
%
% Data layout in input.bin (all cint16, little-endian, interleaved re/im),
% outermost to innermost:
%   [time frame][segment][RX element][sample]
%   time frame : frames from tb_config.txt
%   segment    : 3  (1=UP, 2=CW, 3=DOWN)
%   element    : M from thuppa_config.cfg (32 for 32 angle bins)
%   sample     : N_fft samples from thuppa_config.cfg (32; varies fastest)
%
% UP and DOWN are sampled at fs_adc_up / fs_adc_dn (1 GHz).  CW is sampled at
% fs_adc_cw (0.5 GHz), matching PairProcessorComponent/sim/data/sim_params.csv
% and the Doppler diagonal table.
%
% Frame timing: frames are back-to-back; each frame = UP + CW + DOWN beats.
%   beat_time = N/fs_segment; frame interval = N/fs_up + N/fs_cw + N/fs_dn.

clear; clc; rng(7);

script_dir = fileparts(mfilename('fullpath'));
if isempty(script_dir)
    script_dir = pwd;
end
tb_cfg = read_tb_config(fullfile(script_dir, 'tb_config.txt'));
gcfg = read_key_value_config(fullfile(script_dir, '..', '..', ...
                                      'thuppa_config.cfg'));

%% ==================== CONSTANTS ====================
lambda = gcfg.lambda;
c      = gcfg.c;
fs_up  = gcfg.fs_adc_up;
fs_cw  = gcfg.fs_adc_cw;
fs_dn  = gcfg.fs_adc_dn;
B      = gcfg.B;
Tup    = gcfg.T_up;
Tdown  = gcfg.T_dn;
N      = gcfg.N_fft;              % samples per beat (all three beats)
Tcw    = N / fs_cw;              % gated CW duration
M      = gcfg.M;                 % ULA elements / angle-FFT channels
d      = lambda/2;
N_frames = tb_cfg.frames;   % time frames
N_beats  = 3;
frame_sep = N/fs_up + N/fs_cw + N/fs_dn;

if M ~= gcfg.angle_fft_len
    error('adc_synth: M=%d must equal angle_fft_len=%d in thuppa_config.cfg', ...
          M, gcfg.angle_fft_len);
end
if tb_cfg.aie_channels ~= M
    warning('adc_synth: tb_config.txt aie_channels=%d differs from M=%d; using M from thuppa_config.cfg', ...
            tb_cfg.aie_channels, M);
end

%% ==================== SCENE ====================
cfg.B = B; cfg.fs = fs_up; cfg.fs_up = fs_up; cfg.fs_cw = fs_cw;
cfg.fs_dn = fs_dn; cfg.Tup = Tup; cfg.Tdown = Tdown; cfg.Tcw = Tcw;
cfg.M = M; cfg.d = d; cfg.c = c; cfg.lambda = lambda;
cfg.power_shift = gcfg.power_shift;
cfg.range_hist_bins = gcfg.range_hist_bins;
cfg.range_hist_span = gcfg.range_hist_span;
cfg.range_mask_half_width = gcfg.range_mask_half_width;
cfg.range_noise_factor = gcfg.range_noise_factor;
cfg.angle_fft_len = gcfg.angle_fft_len;
cfg.angle_hist_bins = gcfg.angle_hist_bins;
cfg.angle_hist_span = gcfg.angle_hist_span;
cfg.angle_mask_half_width = gcfg.angle_mask_half_width;
cfg.angle_noise_factor = gcfg.angle_noise_factor;
cfg.cost_w_angle = gcfg.cost_w_angle;
cfg.cost_w_corr = gcfg.cost_w_corr;
cfg.cost_w_amp = gcfg.cost_w_amp;
cfg.cost_threshold = gcfg.cost_threshold;
cfg.max_stored_pairs = gcfg.max_stored_pairs;
cfg.N_targets = 200; cfg.Dc = 20;
cfg.SNR_dB = 30; cfg.R_ref = 10; cfg.refl_std_dB = 4;

h  = 1.5;  D = 100;  Hw = 6.0;  Dc = cfg.Dc;  Hc = 1.45;
V_road = 0;  V_car = 30;  V_wall = 0;

theta_min_deg = -12;
theta_max_deg = rad2deg(atan2(Hw-h, D)) - 1e-6;
theta_rays    = linspace(theta_min_deg, theta_max_deg, cfg.N_targets);
th_rays       = deg2rad(theta_rays);

car_poly = [ Dc, 0.30; Dc, 0.95; Dc+0.90, 0.95; Dc+1.60, Hc; Dc+2.70, Hc;
             Dc+3.60, 1.00; Dc+4.50, 1.00; Dc+4.50, 0.30; Dc, 0.30 ];
car_xy   = [car_poly(:,1), car_poly(:,2) - h];

th_w_base = atan2(-h, D);  th_w_top = atan2(Hw-h, D);
r_road = -h ./ sin(th_rays);  r_road(th_rays >= 0) = Inf;
r_wall =  D ./ cos(th_rays);  r_wall(~(th_rays >= th_w_base & th_rays <= th_w_top)) = Inf;
r_car  = ray_polygon(th_rays, car_xy);

Rcand = [r_road; r_wall; r_car];
[r_rays, sid_rays] = min(Rcand, [], 1);
N_rays = numel(r_rays);

target_pos_rays = [r_rays.*cos(th_rays); r_rays.*sin(th_rays); zeros(1,N_rays)];
Vx_rays = zeros(1,N_rays);
Vx_rays(sid_rays==1) = V_road;
Vx_rays(sid_rays==2) = V_wall;
Vx_rays(sid_rays==3) = V_car;
target_vel_rays = [Vx_rays; zeros(1,N_rays); zeros(1,N_rays)];
LOS_rays = target_pos_rays ./ sqrt(sum(target_pos_rays.^2,1));
v_rad_rays = sum(target_vel_rays .* LOS_rays, 1);

N_car2 = 40; R_car2 = 35 + 2*rand(1,N_car2); th_car2 = linspace(-1.5, 1.5, N_car2); v_car2 =  25*ones(1,N_car2);
N_car3 = 40; R_car3 = 55 + 2*rand(1,N_car3); th_car3 = linspace(-1.0, 1.0, N_car3); v_car3 = -20*ones(1,N_car3);
N_car4 = 40; R_car4 = 75 + 3*rand(1,N_car4); th_car4 = linspace(-0.8, 0.8, N_car4); v_car4 =  30*ones(1,N_car4);
N_car5 = 40; R_car5 = 88 + 2*rand(1,N_car5); th_car5 = linspace(-0.5, 0.5, N_car5); v_car5 = -15*ones(1,N_car5);

r_true  = [r_rays,   R_car2,  R_car3,  R_car4,  R_car5];
theta   = [theta_rays, th_car2, th_car3, th_car4, th_car5];
surf_id = [sid_rays, 4*ones(1,N_car2), 5*ones(1,N_car3), 6*ones(1,N_car4), 7*ones(1,N_car5)];
v_rad   = [v_rad_rays, v_car2, v_car3, v_car4, v_car5];
th      = deg2rad(theta);
Nt      = numel(r_true);

f_d_true  = 2*v_rad/lambda;
f_r_true  = 2*B*r_true/(c*Tup);
f_up_true =  f_r_true + f_d_true;
f_dn_true = -f_r_true + f_d_true;

mm = (0:M-1)';
steer = cos(th) .* exp(1j*pi*(mm*sin(th)));

refl = 10.^(cfg.refl_std_dB * randn(1,Nt) / 20);
% Use 1/R range compensation (instead of physical 1/R^2) so the far
% negative-velocity cars cross the adaptive range-mask threshold.
Amp  = refl .* (cfg.R_ref ./ r_true);
noise_sigma = 1/sqrt(2*10^(cfg.SNR_dB/10));

fprintf('Scene: %d targets, angles %.2f..%.2f deg, ranges %.2f..%.2f m\n', ...
        Nt, min(theta), max(theta), min(r_true), max(r_true));

%% ==================== SYNTHESIS (N_frames time frames) ====================
ADC = zeros(N, M, N_beats, N_frames);      % sample × element × beat × frame
t_up = (0:N-1)' / fs_up;
t_cw = (0:N-1)' / fs_cw;
t_dn = (0:N-1)' / fs_dn;

for fr = 1:N_frames
    rng(1000 + fr*97);                    % different noise per frame

    phi_up = 2*pi*rand(1,Nt);
    phi_cw = 2*pi*rand(1,Nt);
    phi_dn = 2*pi*rand(1,Nt);

    % UP (fs_up = 1.0 GHz)
    E = exp(1j*2*pi*(t_up*f_up_true));
    X = (Amp .* exp(1j*phi_up)).' .* steer.';
    ADC(:,:,1,fr) = E*X + noise_sigma*(randn(N,M) + 1j*randn(N,M));

    % CW (fs_cw = 0.5 GHz)
    E = exp(1j*2*pi*(t_cw*f_d_true));
    X = (Amp .* exp(1j*phi_cw)).' .* steer.';
    ADC(:,:,2,fr) = E*X + noise_sigma*(randn(N,M) + 1j*randn(N,M));

    % DOWN (fs_dn = 1.0 GHz)
    E = exp(1j*2*pi*(t_dn*f_dn_true));
    X = (Amp .* exp(1j*phi_dn)).' .* steer.';
    ADC(:,:,3,fr) = E*X + noise_sigma*(randn(N,M) + 1j*randn(N,M));
end

%% ==================== QUANTIZE TO cint16 & WRITE input.bin ====================
max_amp = max(abs(ADC(:)));
scale   = 30000 / max_amp;                 % ~95% of int16 range, 8% headroom

% ADC dimensions are [sample, element, segment, time frame].  Flattening in
% MATLAB column-major order writes sample fastest, then element, segment, and
% finally time frame slowest, i.e. [time frame][segment][element][sample].
re_i16  = int16(round(real(ADC(:)) * scale));
im_i16  = int16(round(imag(ADC(:)) * scale));

interleaved = zeros(2*numel(re_i16), 1, 'int16');
interleaved(1:2:end) = re_i16;
interleaved(2:2:end) = im_i16;

input_path = fullfile(script_dir, 'input.bin');
fid = fopen(input_path, 'wb');
if fid < 0
    error('adc_synth: cannot open %s for writing', input_path);
end
fwrite(fid, interleaved, 'int16', 'ieee-le');
fclose(fid);

file_bytes = numel(interleaved) * 2;
fprintf('input.bin: %d bytes (%.2f MiB)  scale=%.4g\n', ...
        file_bytes, file_bytes/1024/1024, scale);

%% ==================== DEQUANTIZE (what FPGA sees) ====================
% Read back the exact int16 the FPGA receives, dequantize, and recover the
% [sample, element, segment, time frame] array without changing the layout.
ADC_q = reshape(complex(double(re_i16), double(im_i16)) / scale, ...
                [N, M, N_beats, N_frames]);

%% ==================== GOLDEN PIPELINE ====================
golden_rows = zeros(0, 5);      % frame, R, v, theta, level

for fr = 1:N_frames
    S_up = ADC_q(:,:,1,fr);
    S_cw = ADC_q(:,:,2,fr);
    S_dn = ADC_q(:,:,3,fr);

    [R_hat, v_hat, th_hat, lev] = run_golden_pipeline(S_up, S_cw, S_dn, cfg);

    fprintf('Frame %d: %d golden points\n', fr, numel(R_hat));
    for p = 1:numel(R_hat)
        golden_rows(end+1,:) = [fr, R_hat(p), v_hat(p), th_hat(p), lev(p)];
    end
end

golden_path = fullfile(script_dir, 'golden.bin');
fid = fopen(golden_path, 'w');
if fid < 0
    error('adc_synth: cannot open %s for writing', golden_path);
end
fprintf(fid, '# frame R[m] v[m/s] theta[deg] level[dB]\n');
for p = 1:size(golden_rows,1)
    fprintf(fid, '%d %.4f %.4f %.4f %.3f\n', golden_rows(p,:));
end
fclose(fid);
fprintf('golden.bin: %d points\n', size(golden_rows,1));

%% ==================== SAVE TRUTH ====================
truth.r       = r_true;
truth.theta   = theta;
truth.v_rad   = v_rad;
truth.surf_id = surf_id;
truth.N_frames = N_frames;
truth.N_elements = M;
truth.scale   = scale;
truth.f_up_true = f_up_true;
truth.f_dn_true = f_dn_true;
truth.f_d_true  = f_d_true;
truth.fs_adc_up = fs_up;
truth.fs_adc_cw = fs_cw;
truth.fs_adc_dn = fs_dn;
truth.N_samples_per_beat = N;
truth.frame_sep_s = frame_sep;
truth_path = fullfile(script_dir, 'truth.mat');
save(truth_path, 'truth');
fprintf('truth.mat saved\n');

% Also write the true scene targets as a text point cloud (same per frame,
% with an explicit frame column) so truth, golden and app output can be
% compared directly.  The steering model above uses exp(+j*pi*m*sin(theta)),
% while the angle-FFT bearing convention has the opposite sign, so store
% truth theta in the pipeline bearing convention (-theta).
truth_bin_path = fullfile(script_dir, 'truth.bin');
fid = fopen(truth_bin_path, 'w');
if fid < 0
    error('adc_synth: cannot open %s for writing', truth_bin_path);
end
fprintf(fid, '# frame R[m] v[m/s] theta[deg] surf_id\n');
for fr = 1:N_frames
    for p = 1:Nt
        fprintf(fid, '%d %.4f %.4f %.4f %d\n', ...
                fr, r_true(p), v_rad(p), -theta(p), surf_id(p));
    end
end
fclose(fid);
fprintf('truth.bin: %d points (%d targets x %d frame(s))\n', ...
        Nt * N_frames, Nt, N_frames);

%% ==================== LOCAL FUNCTIONS ====================

function cfg = read_tb_config(path)
    cfg = struct('aie_channels', 32, 'frames', 1);
    fid = fopen(path, 'r');
    if fid < 0
        error('adc_synth: cannot open %s', path);
    end
    cleaner = onCleanup(@() fclose(fid));
    while true
        line = fgetl(fid);
        if ~ischar(line)
            break;
        end
        line = strtrim(line);
        if isempty(line) || line(1) == '#' || line(1) == '%'
            continue;
        end
        parts = strsplit(line, '=');
        if numel(parts) ~= 2
            continue;
        end
        key = strtrim(parts{1});
        val = strtrim(parts{2});
        v = str2double(val);
        if ~isfinite(v) || v < 1 || v ~= floor(v)
            error('adc_synth: invalid %s value "%s" in %s', key, val, path);
        end
        switch key
            case 'aie_channels'
                cfg.aie_channels = v;
            case 'frames'
                cfg.frames = v;
            otherwise
                warning('adc_synth: unknown config key "%s" ignored', key);
        end
    end
    if cfg.aie_channels < 1 || cfg.frames < 1
        error('adc_synth: aie_channels and frames must be >= 1');
    end
end

function cfg = read_key_value_config(path)
    % Defaults match common/thuppa_config.h / thuppa_config.cfg.
    cfg = struct( ...
        'c', 300000000, 'lambda', 1.55e-6, ...
        'fs_adc_up', 1.0e9, 'fs_adc_cw', 0.5e9, 'fs_adc_dn', 1.0e9, ...
        'N_fft', 32, 'M', 32, 'B', 2477050781.25, ...
        'T_up', 3.382e-6, 'T_dn', 3.382e-6, 'T_cw', 5.428e-6, ...
        'power_shift', 8, ...
        'range_hist_bins', 100, 'range_hist_span', 4, ...
        'range_mask_half_width', 0, 'range_noise_factor', 10, ...
        'angle_fft_len', 32, 'angle_hist_bins', 100, ...
        'angle_hist_span', 4, 'angle_mask_half_width', 1, ...
        'angle_noise_factor', 25, ...
        'cost_w_angle', 1.0, 'cost_w_corr', 0.0, 'cost_w_amp', 0.0, ...
        'cost_threshold', 0.4, 'max_stored_pairs', 32);
    if ~isfile(path)
        fprintf('WARNING: %s not found; using built-in defaults\n', path);
        return;
    end
    fid = fopen(path, 'r');
    if fid < 0
        error('adc_synth: cannot open %s', path);
    end
    cleaner = onCleanup(@() fclose(fid));
    while true
        line = fgetl(fid);
        if ~ischar(line)
            break;
        end
        line = strtrim(line);
        if isempty(line) || line(1) == '#' || line(1) == '%'
            continue;
        end
        parts = strsplit(line, '=');
        if numel(parts) ~= 2
            continue;
        end
        key = strtrim(parts{1});
        val = strtrim(parts{2});
        v = str2double(val);
        if ~isfinite(v)
            warning('adc_synth: invalid %s value "%s" ignored', key, val);
            continue;
        end
        if isfield(cfg, key)
            cfg.(key) = v;
        else
            warning('adc_synth: unknown config key "%s" ignored', key);
        end
    end
end

function [R_hat, v_hat, th_hat, lev_hat] = run_golden_pipeline(S_up, S_cw, S_dn, cfg)
    N = size(S_up,1);  M = size(S_up,2);  c = cfg.c;

    % Range FFTs (Hamming-N, N = cfg.N_fft).  CW has its own 0.5 GHz sample
    % clock, so the same N-point FFT spans a different frequency range.
    w_range = 0.54 - 0.46*cos(2*pi*(0:N-1)'/(N-1));
    Sf_up = fft(S_up .* w_range, [], 1);
    Sf_dn = fft(S_dn .* w_range, [], 1);
    Sf_cw = fft(S_cw .* w_range, [], 1);

    % Linear-power spectra matching PairProcessor accumulate_power():
    % sum |cint16 FFT|^2 over channels, then arithmetic >> power_shift.
    P_up = floor(sum(abs(Sf_up).^2, 2) / 2^cfg.power_shift);
    P_dn = floor(sum(abs(Sf_dn).^2, 2) / 2^cfg.power_shift);
    P_cw = floor(sum(abs(Sf_cw).^2, 2) / 2^cfg.power_shift);

    mask_up = mask_linear(P_up, cfg.range_mask_half_width, ...
                          cfg.range_noise_factor, ...
                          cfg.range_hist_bins, cfg.range_hist_span);
    mask_cw = mask_linear(P_cw, cfg.range_mask_half_width, ...
                          cfg.range_noise_factor, ...
                          cfg.range_hist_bins, cfg.range_hist_span);
    mask_dn = mask_linear(P_dn, cfg.range_mask_half_width, ...
                          cfg.range_noise_factor, ...
                          cfg.range_hist_bins, cfg.range_hist_span);

    % Candidate range-bin pairs from CW Doppler diagonals, exactly as
    % PairProcessorComponent pair_picker().
    pairs = pair_picker_golden(mask_up, mask_cw, mask_dn, N);
    if isempty(pairs)
        R_hat=[]; v_hat=[]; th_hat=[]; lev_hat=[]; return;
    end

    % Angle FFT rows required by PairProcessor angle_cost_processor().
    up_rows = unique(pairs(:,1));
    dn_rows = unique(pairs(:,2));
    up_ang = angle_rows_golden(Sf_up, up_rows, cfg);
    dn_ang = angle_rows_golden(Sf_dn, dn_rows, cfg);

    % Cost every candidate pair and keep accepted pairs in pair_picker order,
    % matching storeback() with the shared config coefficients/threshold.
    nCand = size(pairs,1);
    cand_cost = zeros(nCand,1);
    for i = 1:nCand
        u = pairs(i,1);  v = pairs(i,2);
        ang_cost = angle_cost_golden(up_ang, dn_ang, u, v);
        [amp_cost, corr_cost] = range_costs_golden(u, v, P_up, P_dn, N);
        cand_cost(i) = cfg.cost_w_angle*ang_cost + ...
                       cfg.cost_w_corr*corr_cost + ...
                       cfg.cost_w_amp*amp_cost;
    end

    accepted = find(cand_cost <= cfg.cost_threshold);
    if numel(accepted) > cfg.max_stored_pairs
        accepted = accepted(1:cfg.max_stored_pairs);
    end
    if isempty(accepted)
        R_hat=[]; v_hat=[]; th_hat=[]; lev_hat=[]; return;
    end

    % Host reconstruction (app_component/app.cpp): sort accepted pairs by
    % cost, then up, then down; greedy one-to-one range-bin matching.
    acc_pairs = pairs(accepted,:);
    acc_cost = cand_cost(accepted);
    [~, ord] = sortrows([acc_cost, acc_pairs(:,1), acc_pairs(:,2)], [1 2 3]);
    usedU = false(N,1);  usedD = false(N,1);
    matched = zeros(0,3);
    for ii = 1:numel(ord)
        k = ord(ii);
        u = acc_pairs(k,1);  v = acc_pairs(k,2);
        if ~usedU(u+1) && ~usedD(v+1)
            usedU(u+1) = true;  usedD(v+1) = true;
            matched(end+1,:) = [u, v, acc_cost(k)]; %#ok<AGROW>
        end
    end

    df_up = cfg.fs_up / N;
    df_dn = cfg.fs_dn / N;
    range_scale = c * cfg.Tup / (2 * cfg.B);

    R_hat = zeros(0,1);  v_hat = zeros(0,1);
    th_hat = zeros(0,1); lev_hat = zeros(0,1);
    for im = 1:size(matched,1)
        u = matched(im,1);  v = matched(im,2);
        ku = signed_bin_golden(u, N);
        kd = signed_bin_golden(v, N);
        f_up_hz = ku * df_up;
        f_dn_hz = kd * df_dn;
        f_range_hz = 0.5 * (f_up_hz - f_dn_hz);
        range_m = range_scale * f_range_hz;
        vel_mps = (cfg.lambda / 4.0) * (f_up_hz + f_dn_hz);

        up_mask_row = up_ang(u+1).mask;
        dn_mask_row = dn_ang(v+1).mask;
        up_peaks = find(up_mask_row) - 1;   % raw angle bins 0-based
        dn_peaks = find(dn_mask_row) - 1;
        th_list = zeros(0,1);
        lev_list = zeros(0,1);
        for iu = 1:numel(up_peaks)
            ub = up_peaks(iu);
            us = mod(ub + M/2, M);
            for id = 1:numel(dn_peaks)
                db = dn_peaks(id);
                ds = mod(db + M/2, M);
                if abs(ds - us) > 1
                    continue;
                end
                a_up = angle_from_raw_bin_golden(up_ang(u+1).power, ub, M);
                a_dn = angle_from_raw_bin_golden(dn_ang(v+1).power, db, M);
                th_list(end+1,1) = 0.5 * (a_up + a_dn); %#ok<AGROW>
                pu = up_ang(u+1).power(ub+1);
                pd = dn_ang(v+1).power(db+1);
                lev_list(end+1,1) = 10*log10(max(0.5*(pu+pd), eps)); %#ok<AGROW>
            end
        end
        for ip = 1:numel(th_list)
            R_hat(end+1,1) = range_m; %#ok<AGROW>
            v_hat(end+1,1) = vel_mps; %#ok<AGROW>
            th_hat(end+1,1) = th_list(ip); %#ok<AGROW>
            lev_hat(end+1,1) = lev_list(ip); %#ok<AGROW>
        end
    end
end

function mask = mask_linear(P, half_width, noise_factor, hist_bins, hist_span)
    P = double(P(:));
    N = numel(P);
    mask = false(N,1);
    mean_p = floor(sum(P) / N);
    hi = mean_p * hist_span;
    if hi == 0
        return;
    end

    hist = zeros(1, hist_bins);
    for i = 1:N
        p = P(i);
        if p <= hi
            b = floor(p * hist_bins / hi);
            if b >= hist_bins
                b = hist_bins - 1;
            end
            hist(b + 1) = hist(b + 1) + 1;
        end
    end

    [best_count, idx] = max(hist);
    best_bin = idx - 1;
    floor_p = floor((2 * best_bin + 1) * hi / (2 * hist_bins));
    if best_count == 0
        floor_p = hi;
    end
    if floor_p == 0
        floor_p = 1;
    end
    threshold = noise_factor * floor_p;

    check_local_max = logical(half_width);
    for k = 1:N
        p = P(k);
        if p <= threshold
            continue;
        end
        if check_local_max
            is_peak = true;
            if k > 1 && p < P(k - 1)
                is_peak = false;
            end
            if k < N && p < P(k + 1)
                is_peak = false;
            end
        else
            is_peak = true;
        end
        if is_peak
            mask(k) = true;
        end
    end
end

function pairs = pair_picker_golden(mu, mc, md, N)
    pairs = zeros(0, 2);
    half = N/2;
    for c = 0:(N-1)
        if ~mc(c + 1)
            continue;
        end
        if c < half
            d = c;
        else
            d = c - N;
        end
        if d == -half
            continue;
        end
        i = max(d, 0);
        j = max(-d, 0);
        while i < half && j < half
            up_raw = i;
            if j == 0
                down_raw = 0;
            else
                down_raw = N - j;
            end
            if mu(up_raw + 1) && md(down_raw + 1)
                pairs(end + 1, :) = [up_raw, down_raw]; %#ok<AGROW>
            end
            i = i + 1;
            j = j + 1;
        end
    end
end

function rows = angle_rows_golden(Sf, raw_rows, cfg)
    % Bind each requested range row to its angle FFT + linear mask result.
    N = size(Sf,1);  M = size(Sf,2);
    L = cfg.angle_fft_len;
    if M ~= L
        error('adc_synth: angle channels M=%d must equal angle_fft_len=%d', ...
              M, L);
    end
    % Q15 Hamming-L (L = angle_fft_len, 32 here) followed by arithmetic >>15
    % (floor for negatives), matching AngleFFTComponent fft_tx()/fft_rx().
    w_angle = round(32767 * (0.54 - 0.46 * cos(2 * pi * (0:L-1)' / (L-1))));
    rows = repmat(struct('power', zeros(1,L), 'mask', false(1,L)), ...
                  N, 1);
    for ir = 1:numel(raw_rows)
        bin = raw_rows(ir);             % 0-based raw range bin
        x = Sf(bin + 1, :).';
        xw = complex(floor(real(x) .* w_angle / 32768), ...
                     floor(imag(x) .* w_angle / 32768));
        X = fft(xw, L, 1) / (2^7);
        qre = min(32767, max(-32768, round(real(X))));
        qim = min(32767, max(-32768, round(imag(X))));
        p = min(qre.^2 + qim.^2, 2147483647);
        rows(bin + 1).power = p.';
        rows(bin + 1).mask = mask_linear(p, cfg.angle_mask_half_width, ...
            cfg.angle_noise_factor, cfg.angle_hist_bins, ...
            cfg.angle_hist_span).';
    end
end

function cost = angle_cost_golden(up_ang, dn_ang, u, v)
    up_row = up_ang(u+1);
    dn_row = dn_ang(v+1);
    L = numel(up_row.power);
    max_cor = 0;
    for up_pos = 1:L
        if ~up_row.mask(up_pos)
            continue;
        end
        lo = max(1, up_pos - 1);
        hi = min(L, up_pos + 1);
        for dn_pos = lo:hi
            if ~dn_row.mask(dn_pos)
                continue;
            end
            up_win = zeros(1,5);
            dn_win = zeros(1,5);
            for t = -2:2
                iu = up_pos + t;
                if iu >= 1 && iu <= L
                    up_win(t + 3) = up_row.power(iu);
                end
                id = dn_pos + t;
                if id >= 1 && id <= L
                    dn_win(t + 3) = dn_row.power(id);
                end
            end
            c = cosine_golden(up_win, dn_win);
            if c > max_cor
                max_cor = c;
            end
        end
    end
    cost = 1 - max_cor;
end

function corr = cosine_golden(a, b)
    den = sqrt(sum(a .* a) * sum(b .* b));
    if den <= 0
        corr = 0;
    else
        corr = sum(a .* b) / den;
        corr = min(1, max(0, corr));
    end
end

function [amp, corr] = range_costs_golden(u, v, p_up, p_dn, N)
    a = zeros(1,5);  b = zeros(1,5);
    for t = -2:2
        iu = u + t + 1;
        if iu >= 1 && iu <= N
            a(t + 3) = p_up(iu);
        end
        iv = v + t + 1;
        if iv >= 1 && iv <= N
            b(t + 3) = p_dn(iv);
        end
    end
    corr = 1 - cosine_golden(a, b);
    pu = p_up(u + 1);
    pd = p_dn(v + 1);
    denom = pu + pd;
    if denom > 0
        amp = min(1, abs(pu - pd) / denom);
    else
        amp = 0;
    end
end

function k = signed_bin_golden(raw, N)
    if raw < N/2
        k = raw;
    else
        k = raw - N;
    end
end

function ang = angle_from_raw_bin_golden(power_row, raw_bin, M)
    % Same conversion as app_component/app.cpp angle_from_raw_bin().
    s = mod(raw_bin + M/2, M);
    delta = 0;
    if s > 0 && s < M - 1
        idx1 = mod(raw_bin - 1, M) + 1;
        idx2 = raw_bin + 1;
        idx3 = mod(raw_bin + 1, M) + 1;
        y1 = power_row(idx1);
        y2 = power_row(idx2);
        y3 = power_row(idx3);
        den = y1 - 2*y2 + y3;
        if abs(den) > 1e-300
            delta = 0.5*(y1 - y3)/den;
        end
        delta = max(-0.5, min(0.5, delta));
    end
    raw_signed = signed_bin_golden(raw_bin, M);
    k_center = raw_signed + delta;
    arg = 2 * k_center / M;
    arg = max(-1, min(1, arg));
    ang = -asind(arg);
end

function r = ray_polygon(th, poly)
    N = numel(th); r = inf(1,N);
    d = [cos(th(:)).'; sin(th(:)).'];
    for e = 1:size(poly,1)-1
        A = poly(e,:);  B = poly(e+1,:);  s = B-A;
        den = s(1)*d(2,:) - s(2)*d(1,:);
        ok  = abs(den) > 1e-12;  den(~ok) = 1;
        t = (s(1)*A(2) - s(2)*A(1)) ./ den;
        u = (d(1,:)*A(2) - A(1)*d(2,:)) ./ den;
        hit = ok & t > 1e-9 & u >= 0 & u <= 1;
        r(hit) = min(r(hit), t(hit));
    end
end
