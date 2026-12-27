% adc_synth.m
% Raw ADC synthesis for FPGA AIE DSP pipeline verification.
% Outputs (written next to this script):
%   input.bin   packed cint16 ADC samples
%   golden.bin  reference detection points per time frame
%   truth.mat   scene truth and synthesis metadata
%
% Testbench size is configured in tb_config.txt (same directory as this
% script):
%   aie_channels : RX elements/channel frames per time frame per segment.
%                  Must match kTotalRxElements in ../src/main.h.
%   frames       : number of time frames.
%
% Data layout in input.bin (all cint16, little-endian, interleaved re/im),
% outermost to innermost:
%   [time frame][segment][RX element][sample]
%   time frame : frames from tb_config.txt
%   segment    : 3  (1=UP, 2=CW, 3=DOWN)
%   element    : aie_channels from tb_config.txt
%   sample     : 2048 (2048 samples varies fastest)
%
% Time-frame order is kept intact: all segments and elements of time frame 0
% are written first, then time frame 1, etc.  Per-segment AIE PLIO files use
% the corresponding time-frame-major order:
%   frame 0 elements 0..C-1, frame 1 elements 0..C-1, ...
%
% Frame timing: frames are back-to-back; each frame = 3 beat times.
%   beat_time = 2048 / 1.0e9 = 2.048 us;  frame interval = 6.144 us.

clear; clc; rng(7);

script_dir = fileparts(mfilename('fullpath'));
if isempty(script_dir)
    script_dir = pwd;
end
tb_cfg = read_tb_config(fullfile(script_dir, 'tb_config.txt'));

%% ==================== CONSTANTS ====================
lambda = 1.55e-6;
c      = 300000000;
fs     = 1.0e9;
B      = 2477050781.25;
Tup    = 3.382e-6;
Tdown  = 3.382e-6;
N      = 2048;              % samples per beat (all three beats)
Tcw    = N/fs;              % 2.048 us (CW truncated to 2048 samples)
M      = tb_cfg.aie_channels; % ULA elements = RX elements per time frame
d      = lambda/2;
N_frames = tb_cfg.frames;   % time frames
N_beats  = 3;
frame_sep = 3 * (N/fs);     % 6.144 us (back-to-back frames)

%% ==================== SCENE ====================
cfg.B = B; cfg.fs = fs; cfg.Tup = Tup; cfg.Tdown = Tdown; cfg.Tcw = Tcw;
cfg.M = M; cfg.d = d; cfg.c = c;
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
Amp  = refl .* (cfg.R_ref ./ r_true).^2;
noise_sigma = 1/sqrt(2*10^(cfg.SNR_dB/10));

fprintf('Scene: %d targets, angles %.2f..%.2f deg, ranges %.2f..%.2f m\n', ...
        Nt, min(theta), max(theta), min(r_true), max(r_true));

%% ==================== SYNTHESIS (N_frames time frames) ====================
ADC = zeros(N, M, N_beats, N_frames);      % sample × element × beat × frame
t   = (0:N-1)' / fs;

for fr = 1:N_frames
    rng(1000 + fr*97);                    % different noise per frame

    phi_up = 2*pi*rand(1,Nt);
    phi_cw = 2*pi*rand(1,Nt);
    phi_dn = 2*pi*rand(1,Nt);

    % UP
    E = exp(1j*2*pi*(t*f_up_true));
    X = (Amp .* exp(1j*phi_up)).' .* steer.';
    ADC(:,:,1,fr) = E*X + noise_sigma*(randn(N,M) + 1j*randn(N,M));

    % CW (f_d directly, 2048 samples)
    E = exp(1j*2*pi*(t*f_d_true));
    X = (Amp .* exp(1j*phi_cw)).' .* steer.';
    ADC(:,:,2,fr) = E*X + noise_sigma*(randn(N,M) + 1j*randn(N,M));

    % DOWN
    E = exp(1j*2*pi*(t*f_dn_true));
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

fid = fopen('input.bin', 'wb');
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

    [R_hat, v_hat, th_hat, lev] = run_golden_pipeline(S_up, S_cw, S_dn, cfg, lambda);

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
truth.N_samples_per_beat = N;
truth.frame_sep_s = frame_sep;
truth_path = fullfile(script_dir, 'truth.mat');
save(truth_path, 'truth');
fprintf('truth.mat saved\n');

%% ==================== LOCAL FUNCTIONS ====================

function cfg = read_tb_config(path)
    cfg = struct('aie_channels', 2, 'frames', 1);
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

function [R_hat, v_hat, th_hat, lev_hat] = run_golden_pipeline(S_up, S_cw, S_dn, cfg, lambda)
    N = size(S_up,1);  M = size(S_up,2);  fs = cfg.fs;  c = cfg.c;

    % Range FFT (Hamming)
    w = 0.54 - 0.46*cos(2*pi*(0:N-1)'/(N-1));
    Sf_up = fft(S_up .* w, [], 1);
    Sf_dn = fft(S_dn .* w, [], 1);
    Sf_cw = fft(S_cw .* w, [], 1);

    P_up = sum(abs(Sf_up), 2);
    P_dn = sum(abs(Sf_dn), 2);
    P_cw = fftshift(sum(abs(Sf_cw), 2));

    % Signed frequency axis for unshifted range FFTs: the first half is
    % positive frequency and the second half is negative frequency.
    f_axis_signed = [0:N/2-1, -N/2:-1]' * (fs/N);
    f_axis_up = f_axis_signed;
    f_axis_dn = f_axis_signed;
    f_axis_cw = ((0:N-1)' - floor(N/2)) * (fs/N);

    % Peak detector configs (same as original)
    pc_up.hist_bins = 180; pc_up.hist_lo_dB = -100; pc_up.hist_hi_dB = 5;
    pc_up.noise_dB = 20; pc_up.min_sep = 3; pc_up.lmax_half = 2;
    pc_up.fmin = 20e6; pc_up.fmax = 0.96*fs;
    pc_dn = pc_up;
    pc_dn.fmin = -0.96*fs;
    pc_dn.fmax = -20e6;
    pc_cw = pc_up; pc_cw.noise_dB = 15; pc_cw.min_sep = 2;
    pc_cw.fmin = -0.25*fs; pc_cw.fmax = 0.25*fs;

    pk_up = detect_peaks(P_up, f_axis_up, pc_up);
    pk_dn = detect_peaks(P_dn, f_axis_dn, pc_dn);
    pk_cw = detect_peaks(P_cw, f_axis_cw, pc_cw);

    nU = numel(pk_up.bins);  nD = numel(pk_dn.bins);  nC = numel(pk_cw.bins);
    if nU==0 || nD==0 || nC==0
        R_hat=[]; v_hat=[]; th_hat=[]; lev_hat=[]; return;
    end

    % CW Doppler gate
    keys = pk_cw.f(:);
    f_hat = (pk_up.f + pk_dn.f.') / 2;
    dmin = inf(nU, nD);
    for kk = 1:numel(keys)
        dmin = min(dmin, abs(f_hat - keys(kk)));
    end
    gate = dmin < 3.0e6;

    % Shape windows
    W = 5;  SU = zeros(nU,W);  SD = zeros(nD,W);
    for i = 1:nU, SU(i,:) = extract_window(P_up, pk_up.bins(i), W); end
    for j = 1:nD, SD(j,:) = extract_window(P_dn, pk_dn.bins(j), W); end

    % Angle FFTs (no window)
    angU = zeros(M,nU);  angD = zeros(M,nD);
    for i = 1:nU
        x = Sf_up(pk_up.bins(i), :).';
        angU(:,i) = abs(fftshift(fft(x, [], 1)));
    end
    for j = 1:nD
        x = Sf_dn(pk_dn.bins(j), :).';
        angD(:,j) = abs(fftshift(fft(x, [], 1)));
    end

    % Angle components
    ang_min_sep = 1;  ang_rel_dB = 12;  ang_max_pts = 4;
    compU = cell(nU,1);  compD = cell(nD,1);
    for i = 1:nU, compU{i} = angle_comps(angU(:,i), ang_min_sep, ang_rel_dB, ang_max_pts); end
    for j = 1:nD, compD{j} = angle_comps(angD(:,j), ang_min_sep, ang_rel_dB, ang_max_pts); end

    % Cost matrix
    numS = SU*SD.';  denS = sqrt(sum(SU.^2,2)*sum(SD.^2,2).');
    Cshape = 1 - numS ./ max(denS, eps);
    numA = angU.'*angD;  denA = sqrt(sum(angU.^2,1).'*sum(angD.^2,1));
    Cangle = 1 - numA ./ max(denA, eps);
    AU = pk_up.amp(:);  AD = pk_dn.amp(:);
    Cint = abs(AU-AD.') ./ max(max(AU,AD.'), eps);
    WU = pk_up.width(:);  WD = pk_dn.width(:);
    Cwidth = abs(WU-WD.') ./ max(max(WU,WD.'), eps);

    ws=0.35; wa=0.40; wi=0.15; ww=0.10;
    C = ws*Cshape + wa*Cangle + wi*Cint + ww*Cwidth;
    C(~gate) = Inf;

    % Component-level candidates
    ang_match_deg = 2.0;  cost_thresh = 0.60;
    ci=zeros(0,1); ca=zeros(0,1); cj=zeros(0,1); cb=zeros(0,1); cc=zeros(0,1);
    for i = 1:nU
        for j = 1:nD
            if ~gate(i,j), continue; end
            for a = 1:numel(compU{i}.q)
                for b = 1:numel(compD{j}.q)
                    dth = abs(compU{i}.th(a) - compD{j}.th(b));
                    if dth > ang_match_deg, continue; end
                    ci(end+1,1)=i; ca(end+1,1)=a; cj(end+1,1)=j; cb(end+1,1)=b;
                    cc(end+1,1) = ws*Cshape(i,j) + wi*Cint(i,j) + ww*Cwidth(i,j) + ...
                        wa*(0.5*Cangle(i,j) + 0.5*min(1, dth/ang_match_deg));
                end
            end
        end
    end

    % Greedy matching
    ord = find(cc < cost_thresh);
    [~,s] = sort(cc(ord), 'ascend');  ord = ord(s);
    usedU = false(nU*ang_max_pts,1);  usedD = false(nD*ang_max_pts,1);
    matches = zeros(numel(ord), 5);  nM = 0;
    for ii = 1:numel(ord)
        kc = ord(ii);
        iu = (ci(kc)-1)*ang_max_pts + ca(kc);
        id = (cj(kc)-1)*ang_max_pts + cb(kc);
        if ~usedU(iu) && ~usedD(id)
            usedU(iu)=true;  usedD(id)=true;  nM = nM+1;
            matches(nM,:) = [ci(kc), ca(kc), cj(kc), cb(kc), cc(kc)];
        end
    end
    matches = matches(1:nM,:);

    % Points
    R_hat = zeros(nM,1);  v_hat = zeros(nM,1);
    th_hat = zeros(nM,1); lev_hat = zeros(nM,1);
    for p = 1:nM
        i_up = matches(p,1);  cu = matches(p,2);
        j_dn = matches(p,3);  cd = matches(p,4);
        fup = pk_up.f(i_up);  fdn = pk_dn.f(j_dn);
        R_hat(p) = (fup-fdn) * c * cfg.Tup / (4*cfg.B);
        v_hat(p) = lambda * (fup+fdn) / 4;
        th_hat(p)  = 0.5*(compU{i_up}.th(cu) + compD{j_dn}.th(cd));
        lev_hat(p) = 0.5*(compU{i_up}.lev(cu) + compD{j_dn}.lev(cd));
    end
end

function pk = detect_peaks(P, faxis, pc)
    P = P(:);  N = numel(P);  fv = faxis(:);
    if isfield(pc,'fmin')
        inband = (fv >= pc.fmin) & (fv <= pc.fmax);
    else
        inband = true(N,1);
    end
    if ~any(inband), inband = true(N,1); end
    Pmax = max(P);
    if ~(Pmax > 0)
        pk = make_pk([], faxis, P, NaN, NaN, NaN, [], []);  return;
    end
    vals_dB = 20*log10(P/Pmax + eps);
    [med_dB, floor_dB, hcnt, hedges] = hist_median_floor(vals_dB(inband), ...
        pc.hist_bins, pc.hist_lo_dB, pc.hist_hi_dB);
    thr_dB = floor_dB + pc.noise_dB;
    thr = Pmax * 10^(thr_dB/20);

    ispk = false(N,1);
    h = pc.lmax_half;
    for k = 1:N
        lo = max(1,k-h);  hi = min(N,k+h);
        if P(k) >= max(P(lo:hi)) && P(k) > thr
            ispk(k) = true;
        end
    end
    cand = find(ispk);
    if isempty(cand)
        pk = make_pk([], faxis, P, med_dB, floor_dB, thr_dB, hcnt, hedges);  return;
    end
    [~,ord] = sort(P(cand),'descend');
    keep = zeros(0,1);
    for ii = 1:numel(ord)
        k = cand(ord(ii));
        if isempty(keep) || all(abs(keep-k) >= pc.min_sep)
            keep(end+1,1) = k;
        end
    end
    keep = sort(keep);
    if isfield(pc,'fmin')
        valid = fv(keep) >= pc.fmin & fv(keep) <= pc.fmax;
        keep = keep(valid);
    end
    pk = make_pk(keep, faxis, P, med_dB, floor_dB, thr_dB, hcnt, hedges);
end

function pk = make_pk(keep, faxis, P, med_dB, floor_dB, thr_dB, hcnt, hedges)
    N = numel(P);
    pk.bins = keep;
    pk.f = faxis(keep);
    pk.amp = P(keep);
    pk.med_dB = med_dB;  pk.noise_dB = floor_dB;  pk.thr_dB = thr_dB;
    pk.hist_counts = hcnt;  pk.hist_edges = hedges;
    pk.width = zeros(numel(keep),1);
    for ii = 1:numel(keep)
        k = keep(ii);  hw = 0.5*P(k);  w = 1;
        for d = 1:10
            if k-d >= 1 && P(k-d) > hw, w = w+1; else, break; end
        end
        for d = 1:10
            if k+d <= N && P(k+d) > hw, w = w+1; else, break; end
        end
        pk.width(ii) = w;
    end
end

function [med_dB, mode_dB, cnt, edges] = hist_median_floor(v, nbin, lo_dB, hi_dB)
    v = min(max(v(:), lo_dB), hi_dB);
    edges = linspace(lo_dB, hi_dB, nbin+1);
    cnt = histcounts(v, edges);
    tot = sum(cnt);
    if tot == 0, med_dB = lo_dB;  mode_dB = lo_dB;  return; end
    c = cumsum(cnt);
    k = find(c >= tot/2, 1);
    below = c(k) - cnt(k);
    w = (tot/2 - below) / max(cnt(k),1);
    med_dB = edges(k) + w*(edges(k+1)-edges(k));
    sub = cnt;  sub(edges(1:end-1) >= med_dB) = 0;
    [~,km] = max(sub);
    delta = 0;
    if km > 1 && km < nbin && sub(km) > 0
        y1 = sub(km-1);  y2 = sub(km);  y3 = sub(km+1);
        den = y1 - 2*y2 + y3;
        if den ~= 0, delta = 0.5*(y1-y3)/den; end
    end
    binw = edges(2)-edges(1);
    mode_dB = 0.5*(edges(km)+edges(km+1)) + delta*binw;
end

function w = extract_window(P, k, W)
    P = P(:);  N = numel(P);
    w = zeros(1,W);  half = floor(W/2);
    lo = k - half;  hi = lo + W - 1;
    a = max(1,lo);  b = min(N,hi);
    w((a-lo+1):(b-lo+1)) = P(a:b).';
end

function r = ray_polygon(th, poly)
    N = numel(th);  r = inf(1,N);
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

function c = angle_comps(a, min_sep, rel_dB, max_pts)
    a = a(:);  M = numel(a);
    sd = 20*log10(a/max([max(a), eps]) + eps);
    [~,ord] = sort(sd,'descend');
    q = zeros(0,1);  lev = zeros(0,1);  th = zeros(0,1);
    used = false(M,1);
    for t = 1:M
        k = ord(t);
        if sd(k) < -rel_dB || numel(q) >= max_pts, break; end
        if used(k), continue; end
        delta = 0;
        if k > 1 && k < M
            y1 = a(k-1); y2 = a(k); y3 = a(k+1);
            den = y1 - 2*y2 + y3;
            if abs(den) > 1e-12
                delta = 0.5*(y1-y3)/den;
                delta = max(min(delta,0.5), -0.5);
            end
        end
        q_center = k - 1 - M/2;
        u_int = 2*(q_center + delta)/M;
        u_int = max(min(u_int,1), -1);
        th_int = -asind(u_int);
        q(end+1,1)=k;  lev(end+1,1)=sd(k);  th(end+1,1)=th_int;
        used(max(1,k-min_sep+1):min(M,k+min_sep-1)) = true;
    end
    c.q = q;  c.lev = lev;  c.th = th;
end