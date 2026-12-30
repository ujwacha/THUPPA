function pair_golden(input_dir, golden_dir, num_aie_channels, num_frames)
%PAIR_GOLDEN Generate golden PairProcessorComponent outputs for csim.
%
% Inputs are the AIE x86simulator range-FFT output files
%   temp_output0.txt  (UP)
%   temp_output1.txt  (CW)
%   temp_output2.txt  (DOWN)
% in 128-bit PLIO text format (512 lines per 2048-sample frame, 8 signed
% decimals per line = four packed cint16 samples, lane 0 first).
%
% Testbench size is configured in tb_config.txt (same directory as this
% script) or by optional arguments:
%   aie_channels : RX channel frames received from AIE per time frame
%                  (1..kChannels, where kChannels is read from
%                  ../src/main.h).  They are cyclically repeated to fill the
%                  kChannels channels expected by PairProcessorComponent.
%   frames       : number of time frames to test.  Each segment file must
%                  contain frames * aie_channels frames in frame-major order:
%                  frame 0 channels 0..C-1, frame 1 channels 0..C-1, ...
%
%   pair_golden
%   pair_golden(input_dir, golden_dir)
%   pair_golden(input_dir, golden_dir, aie_channels, num_frames)
%
% For each frame f (1..frames) the script writes to tb/golden/:
%   powers_{up,cw,down}_f<f>.txt    per-range-bin linear powers (>> 8)
%   masks_{up,cw,down}_f<f>.txt     2048-bit masks as 64 hex 32-bit words
%   valid_in_f<f>.txt               anglefft_chooser work list (+ 0xFFFF)
%   candidates_f<f>.txt             pair_picker candidate pairs and costs
%   mm_f<f>.txt                     expected accepted pairs and cost bits
%   angle_buf_{up,down}_f<f>.bin    2048 x 128 packed angle FFT buffers
%   angle_mask_{up,down}_f<f>.bin   2048 x 4 mask words (128 bits per row)
%   processor_candidates_f<f>.txt   supplemental cost-processor pairs
%   processor_mm_f<f>.txt           supplemental storeback golden

  script_dir = fileparts(mfilename('fullpath'));
  if isempty(script_dir)
    script_dir = pwd;
  end
  if nargin < 1 || isempty(input_dir)
    input_dir = fullfile(script_dir, '..', '..', 'aie_component', ...
                         'x86simulator_output', 'data');
  end
  if nargin < 2 || isempty(golden_dir)
    golden_dir = fullfile(script_dir, 'golden');
  end

  cfg = read_tb_config(fullfile(script_dir, 'tb_config.txt'));
  if nargin >= 3 && ~isempty(num_aie_channels)
    cfg.aie_channels = num_aie_channels;
  end
  if nargin >= 4 && ~isempty(num_frames)
    cfg.frames = num_frames;
  end
  aie_channels = cfg.aie_channels;
  num_frames = cfg.frames;

  N = 2048;
  CH = read_k_channels(fullfile(script_dir, '..', 'src', 'main.h'));
  angle_CH = 128;    % AngleFFT angle-FFT length (kAngleFftLen)

  if ~isscalar(aie_channels) || aie_channels < 1 || aie_channels > CH || ...
     aie_channels ~= floor(aie_channels)
    error('aie_channels must be an integer in 1..%d (kChannels)', CH);
  end
  if ~isscalar(num_frames) || num_frames < 1 || num_frames ~= floor(num_frames)
    error('frames must be a positive integer');
  end

  if exist(golden_dir, 'dir') ~= 7
    mkdir(golden_dir);
  end
  root_cfg = read_key_value_config(fullfile(script_dir, '..', '..', ...
                                            'thuppa_config.cfg'));
  alpha_range = root_cfg.range_noise_factor; % PairProcessor main.h
  half_range  = root_cfg.range_mask_half_width;
  alpha_angle = root_cfg.angle_noise_factor; % AngleFFT fft_controller.cpp
  half_angle  = root_cfg.angle_mask_half_width;
  cost_w_angle = single(root_cfg.cost_w_angle);
  cost_w_corr  = single(root_cfg.cost_w_corr);
  cost_w_amp   = single(root_cfg.cost_w_amp);
  cost_threshold = single(root_cfg.cost_threshold);

  fprintf('=== pair_golden ===\n');
  fprintf('input_dir   : %s\n', input_dir);
  fprintf('golden_dir  : %s\n', golden_dir);
  fprintf('kChannels   : %d\n', CH);
  fprintf('aie_channels: %d\n', aie_channels);
  fprintf('frames      : %d\n', num_frames);

  % ---- 0. Load all AIE range-FFT output frames -----------------------
  seg_names = {'up', 'cw', 'down'};
  Zall = cell(1, 3);
  expected_frames = aie_channels * num_frames;
  for s = 1:3
    path = fullfile(input_dir, sprintf('temp_output%d.txt', s - 1));
    Zin = read_plio_frames(path, N);
    fprintf('  %s: %d frame(s) x %d samples\n', ...
            path, size(Zin, 1), N);
    if size(Zin, 1) ~= expected_frames
      error(['%s has %d frame(s), but aie_channels=%d and frames=%d ' ...
             'require %d frame(s) per segment'], ...
            path, size(Zin, 1), aie_channels, num_frames, expected_frames);
    end
    Zall{s} = Zin;
  end

  % Q15 Hamming-128 coefficients used by the AngleFFT model.
  w128 = round(32767 * (0.54 - 0.46 * cos(2 * pi * (0:127) / 127)));

  for f = 0:(num_frames - 1)
    suffix = sprintf('_f%d', f + 1);
    fprintf('--- frame %d / %d ---\n', f + 1, num_frames);
    frame_base = f * aie_channels;

    % ---- 1. Build PairProcessor and angle-FFT channel frames -----------
    % PairProcessor golden uses kChannels channels from main.h.  The angle
    % FFT golden still uses the 128-channel angle-FFT input, cyclically
    % expanded from the same AIE channel frames.
    Z = cell(1, 3);
    Za = cell(1, 3);
    for s = 1:3
      chan_idx = frame_base + (0:(aie_channels - 1)) + 1;
      src = Zall{s}(chan_idx, :);
      Z{s} = expand_channels(src, CH);
      Za{s} = expand_channels(src, angle_CH);
    end

    % ---- 2. Linear power spectra --------------------------------------
    powers = cell(1, 3);
    masks = cell(1, 3);
    for s = 1:3
      powers{s} = accumulate_power_golden(Z{s});
      masks{s} = mask_generator_golden(powers{s}, alpha_range, half_range);
      write_u32_lines(fullfile(golden_dir, ...
          sprintf('powers_%s%s.txt', seg_names{s}, suffix)), powers{s});
      write_mask_words(fullfile(golden_dir, ...
          sprintf('masks_%s%s.txt', seg_names{s}, suffix)), masks{s});
    end

    % ---- 3. Pair picker and angle work list ---------------------------
    mu = masks{1};
    mc = masks{2};
    md = masks{3};

    pairs = pair_picker_golden(mu, mc, md);
    fprintf('  range masks: UP=%d CW=%d DOWN=%d peak(s)\n', ...
            sum(mu), sum(mc), sum(md));
    fprintf('  candidate pairs: %d\n', size(pairs, 1));

    valid = zeros(0, 1);
    for k = 0:(N - 1)
      if mu(k + 1)
        valid(end + 1, 1) = k; %#ok<AGROW>
      end
      if md(k + 1)
        valid(end + 1, 1) = 32768 + k; %#ok<AGROW>
      end
    end
    valid(end + 1, 1) = 65535;
    write_counted_lines(fullfile(golden_dir, ...
        sprintf('valid_in%s.txt', suffix)), valid);

    % ---- 4. Golden angle-FFT model used to emulate the AngleFFT responder
    [A_up, buf_up_words, mask_up_rows, mask_up_words] = ...
        angle_fft_and_mask_golden(Za{1}.', w128, alpha_angle, half_angle);
    [A_dn, buf_dn_words, mask_dn_rows, mask_dn_words] = ...
        angle_fft_and_mask_golden(Za{3}.', w128, alpha_angle, half_angle);

    write_u32_binary(fullfile(golden_dir, ...
        sprintf('angle_buf_up%s.bin', suffix)), buf_up_words);
    write_u32_binary(fullfile(golden_dir, ...
        sprintf('angle_buf_down%s.bin', suffix)), buf_dn_words);
    write_u32_binary(fullfile(golden_dir, ...
        sprintf('angle_mask_up%s.bin', suffix)), mask_up_words);
    write_u32_binary(fullfile(golden_dir, ...
        sprintf('angle_mask_down%s.bin', suffix)), mask_dn_words);

    % ---- 5. Candidate pair costs --------------------------------------
    n_cand = size(pairs, 1);
    corr_costs = zeros(n_cand, 1);
    amp_costs = zeros(n_cand, 1);
    angle_costs = zeros(n_cand, 1);

    p_up = double(powers{1});
    p_dn = double(powers{3});

    for i = 1:n_cand
      u = pairs(i, 1);
      v = pairs(i, 2);
      [amp_costs(i), corr_costs(i)] = range_costs_golden(u, v, p_up, p_dn);
      angle_costs(i) = angle_cost_golden(u, v, A_up, A_dn, ...
                                         mask_up_rows, mask_dn_rows);
    end

    write_candidates(fullfile(golden_dir, ...
        sprintf('candidates%s.txt', suffix)), pairs, ...
        corr_costs, amp_costs, angle_costs);

    % ---- 6. storeback golden ------------------------------------------
    total_costs = cost_w_angle * single(angle_costs) + ...
                  cost_w_corr * single(corr_costs) + ...
                  cost_w_amp * single(amp_costs);
    accepted = find(total_costs <= cost_threshold);
    fprintf('  accepted pairs (storeback): %d\n', numel(accepted));

    fid = fopen(fullfile(golden_dir, ...
        sprintf('mm%s.txt', suffix)), 'w');
    if fid < 0
      error('Cannot open golden mm%s.txt for writing', suffix);
    end
    fprintf(fid, '%d\n', numel(accepted));
    for a = 1:numel(accepted)
      idx = accepted(a);
      up = pairs(idx, 1);
      dn = pairs(idx, 2);
      pair_word = bitor(bitshift(uint32(dn), 16), uint32(up));
      cost_bits = typecast(total_costs(idx), 'uint32');
      fprintf(fid, '%08x %08x\n', pair_word, cost_bits);
    end
    fclose(fid);

    % ---- 7. Supplemental cost/storeback check -------------------------
    % The AIE x86sim data may yield zero pair_picker candidates.  Score a
    % deterministic list of valid range-bin pairs against the same
    % AIE-derived powers and angle buffers to exercise every cost
    % processor and storeback path.
    proc_pairs = [ ...
        0     0; ...
        1     0; ...
        139 134; ...
        150 140; ...
        160 150; ...
        200 190; ...
        210 200; ...
        139 200; ...
        210 134; ...
        2047  0; ...
        0  2047];

    n_proc = size(proc_pairs, 1);
    proc_corr = zeros(n_proc, 1);
    proc_amp = zeros(n_proc, 1);
    proc_angle = zeros(n_proc, 1);
    for i = 1:n_proc
      u = proc_pairs(i, 1);
      v = proc_pairs(i, 2);
      [proc_amp(i), proc_corr(i)] = range_costs_golden(u, v, p_up, p_dn);
      proc_angle(i) = angle_cost_golden(u, v, A_up, A_dn, ...
                                        mask_up_rows, mask_dn_rows);
    end
    write_candidates(fullfile(golden_dir, ...
        sprintf('processor_candidates%s.txt', suffix)), ...
        proc_pairs, proc_corr, proc_amp, proc_angle);

    proc_total = cost_w_angle * single(proc_angle) + ...
                 cost_w_corr * single(proc_corr) + ...
                 cost_w_amp * single(proc_amp);
    proc_accepted = find(proc_total <= cost_threshold);
    fprintf('  supplemental processor pairs accepted: %d / %d\n', ...
            numel(proc_accepted), n_proc);
    fid = fopen(fullfile(golden_dir, ...
        sprintf('processor_mm%s.txt', suffix)), 'w');
    if fid < 0
      error('Cannot open golden processor_mm%s.txt for writing', suffix);
    end
    fprintf(fid, '%d\n', numel(proc_accepted));
    for a = 1:numel(proc_accepted)
      idx = proc_accepted(a);
      up = proc_pairs(idx, 1);
      dn = proc_pairs(idx, 2);
      pair_word = bitor(bitshift(uint32(dn), 16), uint32(up));
      cost_bits = typecast(proc_total(idx), 'uint32');
      fprintf(fid, '%08x %08x\n', pair_word, cost_bits);
    end
    fclose(fid);
  end

  fprintf('Golden files written to %s\n', golden_dir);
end

% -------------------------------------------------------------------------
function cfg = read_key_value_config(path)
  cfg = struct('range_noise_factor', 10, 'range_mask_half_width', 0, ...
               'angle_noise_factor', 25, 'angle_mask_half_width', 1, ...
               'cost_w_angle', 1.0, 'cost_w_corr', 0.0, ...
               'cost_w_amp', 0.0, 'cost_threshold', 0.4);
  fid = fopen(path, 'r');
  if fid < 0
    return;
  end
  while true
    ln = fgetl(fid);
    if ~ischar(ln)
      break;
    end
    ln = strtrim(ln);
    if isempty(ln) || ln(1) == '#' || ln(1) == '%'
      continue;
    end
    eq = find(ln == '=', 1);
    if isempty(eq)
      continue;
    end
    key = strtrim(ln(1:eq - 1));
    val = str2double(strtrim(ln(eq + 1:end)));
    if isfinite(val) && isfield(cfg, key)
      cfg.(key) = val;
    end
  end
  fclose(fid);
end

% -------------------------------------------------------------------------
function cfg = read_tb_config(path)
  cfg = struct('aie_channels', 2, 'frames', 1);
  fid = fopen(path, 'r');
  if fid < 0
    fprintf('WARNING: %s not found; using defaults aie_channels=%d frames=%d\n', ...
            path, cfg.aie_channels, cfg.frames);
    return;
  end
  while true
    ln = fgetl(fid);
    if ~ischar(ln)
      break;
    end
    ln = strtrim(ln);
    if isempty(ln) || ln(1) == '#' || ln(1) == '%'
      continue;
    end
    eq = find(ln == '=', 1);
    if isempty(eq)
      continue;
    end
    key = strtrim(ln(1:eq - 1));
    val = strtrim(ln(eq + 1:end));
    v = str2double(val);
    if isnan(v) || v ~= floor(v) || v < 1
      error('Invalid value for "%s" in %s', key, path);
    end
    switch key
      case 'aie_channels'
        cfg.aie_channels = v;
      case 'frames'
        cfg.frames = v;
      otherwise
        fprintf('WARNING: unknown config key "%s" ignored\n', key);
    end
  end
  fclose(fid);
end

% -------------------------------------------------------------------------
function k = read_k_channels(main_h)
  txt = fileread(main_h);
  tok = regexp(txt, 'constexpr\s+int\s+kChannels\s*=\s*(\d+)\s*;', ...
               'tokens', 'once');
  if isempty(tok)
    error('Could not parse kChannels from %s', main_h);
  end
  k = str2double(tok{1});
end

% -------------------------------------------------------------------------
function Zin = read_plio_frames(path, N)
  fid = fopen(path, 'r');
  if fid < 0
    error('Cannot open %s', path);
  end
  raw = fscanf(fid, '%d', [8 Inf]);
  fclose(fid);
  raw = raw.';
  if isempty(raw) || mod(size(raw, 1), N / 4) ~= 0
    error('%s: line count %d is not a multiple of %d', ...
          path, size(raw, 1), N / 4);
  end
  if any(raw(:) < -32768) || any(raw(:) > 32767)
    error('%s: value outside int16 range', path);
  end
  n_frames = size(raw, 1) / (N / 4);
  vals = complex(double(raw(:, 1:2:end)), double(raw(:, 2:2:end)));
  flat = vals.';
  Zin = reshape(flat(:), N, n_frames).';
end

function Z = expand_channels(Zin, CH)
  nf = size(Zin, 1);
  idx = mod(0:(CH - 1), nf) + 1;
  Z = Zin(idx, :);
end

function p = accumulate_power_golden(Z)
  N = size(Z, 2);
  acc = zeros(1, N, 'uint64');
  for ch = 1:size(Z, 1)
    re = int64(real(Z(ch, :)));
    im = int64(imag(Z(ch, :)));
    pwr = uint64(re .* re + im .* im);
    acc = acc + pwr;
  end
  p = uint32(bitshift(acc, -8));
end

function mask = mask_generator_golden(powers, alpha, half_width)
  P = double(powers(:));
  N = numel(P);
  mask = false(N, 1);
  total = sum(P);
  mean_p = floor(total / 2048);
  hi = mean_p * 4;
  if hi == 0
    return;
  end

  hist = zeros(1, 100);
  for i = 1:N
    p = P(i);
    if p <= hi
      b = floor(p * 100 / hi);
      if b >= 100
        b = 99;
      end
      hist(b + 1) = hist(b + 1) + 1;
    end
  end

  [best_count, idx] = max(hist);
  best_bin = idx - 1;
  floor_p = floor((2 * best_bin + 1) * hi / 200);
  if best_count == 0
    floor_p = hi;
  end
  if floor_p == 0
    floor_p = 1;
  end
  threshold = alpha * floor_p;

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

function pairs = pair_picker_golden(mu, mc, md)
  pairs = zeros(0, 2);
  for c = 0:2047
    if ~mc(c + 1)
      continue;
    end
    if c < 1024
      d = c;
    else
      d = c - 2048;
    end
    if d == -1024
      continue;
    end
    i = max(d, 0);
    j = max(-d, 0);
    while i < 1024 && j < 1024
      up_raw = i;
      if j == 0
        down_raw = 0;
      else
        down_raw = 2048 - j;
      end
      if mu(up_raw + 1) && md(down_raw + 1)
        pairs(end + 1, :) = [up_raw, down_raw]; %#ok<AGROW>
      end
      i = i + 1;
      j = j + 1;
    end
  end
end

function [A, buf_words, mask_rows, mask_words] = ...
    angle_fft_and_mask_golden(B, w128, alpha, half_width)
  N = size(B, 1);
  L = size(B, 2);
  if L ~= 128
    error('Expected 128 angle channels, got %d', L);
  end

  % Q15 Hamming-128 multiply exactly as AngleFFTComponent fft_tx().
  re_w = floor(real(B) .* w128 / 32768);
  im_w = floor(imag(B) .* w128 / 32768);
  X = fft(complex(re_w, im_w), 128, 2) / (2^7);

  qre = min(32767, max(-32768, round(real(X))));
  qim = min(32767, max(-32768, round(imag(X))));
  A = complex(qre, qim);

  re_i = int16(qre);
  im_i = int16(qim);
  re_u = uint32(mod(double(re_i), 65536));
  im_u = uint32(mod(double(im_i), 65536));
  words = bitor(bitshift(im_u, 16), re_u); % 2048 x 128
  % fft_rx stores row-major: buffer[row * 128 + channel].
  tmp = words.';
  buf_words = tmp(:);

  mask_rows = false(N, L);
  mask_words = uint32(zeros(N, 4));
  for row = 1:N
    mask = angle_mask_row_golden(A(row, :), alpha, half_width);
    mask_rows(row, :) = mask;
    for m = 0:(L - 1)
      if mask(m + 1)
        w = floor(m / 32);
        mask_words(row, w + 1) = bitor(mask_words(row, w + 1), ...
                                        bitshift(uint32(1), mod(m, 32)));
      end
    end
  end

  mw_t = mask_words.';
  mask_words = mw_t(:);
end

function mask = angle_mask_row_golden(a_row, alpha, half_width)
  L = 128;
  re = int64(real(a_row));
  im = int64(imag(a_row));
  p64 = re .* re + im .* im;
  p64 = min(p64, int64(2147483647));
  p = uint64(p64);

  mean_acc = uint64(0);
  for i = 1:L
    mean_acc = mean_acc + p(i);
  end
  mean = bitshift(mean_acc, -7);
  hi = mean * uint64(4);

  mask = false(1, L);
  if hi == 0
    return;
  end

  Q24 = uint64(16777216); % 2^24
  scale_q24 = idivide(uint64(25) * Q24, mean, 'floor');
  hist = uint64(zeros(1, 100));
  for i = 1:L
    pi = p(i);
    if pi <= hi
      b = idivide(pi * scale_q24, Q24, 'floor');
      if b >= 100
        b = uint64(99);
      end
      hist(b + 1) = hist(b + 1) + 1;
    end
  end

  [best_count, idx] = max(hist);
  best_bin = idx - 1;
  floor_p = idivide(uint64(2 * best_bin + 1) * hi, ...
                    uint64(200), 'floor');
  if best_count == 0
    floor_p = hi;
  end
  if floor_p == 0
    floor_p = uint64(1);
  end
  threshold = uint64(alpha) * floor_p;

  check_local_max = logical(half_width);
  for i = 1:L
    pi = p(i);
    if pi <= threshold
      continue;
    end
    if check_local_max
      is_peak = true;
      if i > 1 && pi < p(i - 1)
        is_peak = false;
      end
      if i < L && pi < p(i + 1)
        is_peak = false;
      end
    else
      is_peak = true;
    end
    if is_peak
      mask(i) = true;
    end
  end
end

function corr = cosine_golden(a, b)
  n0 = sum(a .* a);
  n1 = sum(b .* b);
  den = sqrt(n0 * n1);
  if den <= 0
    corr = 0;
  else
    corr = sum(a .* b) / den;
    corr = min(1, max(0, corr));
  end
end

function [amp, corr] = range_costs_golden(u, v, p_up, p_dn)
  a = zeros(1, 5);
  b = zeros(1, 5);
  for t = -2:2
    iu = u + t + 1;
    if iu >= 1 && iu <= 2048
      a(t + 3) = p_up(iu);
    end
    iv = v + t + 1;
    if iv >= 1 && iv <= 2048
      b(t + 3) = p_dn(iv);
    end
  end
  % correlation_cost_processor returns 1 - cosine similarity.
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

function cost = angle_cost_golden(u, v, A_up, A_dn, ...
                                  mask_up_rows, mask_dn_rows)
  max_cor = 0;
  up_mask = mask_up_rows(u + 1, :);
  dn_mask = mask_dn_rows(v + 1, :);

  for up_pos = 1:128
    if ~up_mask(up_pos)
      continue;
    end
    lo = max(1, up_pos - 1);
    hi = min(128, up_pos + 1);
    for dn_pos = lo:hi
      if ~dn_mask(dn_pos)
        continue;
      end
      up_win = zeros(1, 5);
      dn_win = zeros(1, 5);
      for t = -2:2
        iu = up_pos + t;
        if iu >= 1 && iu <= 128
          z = A_up(u + 1, iu);
          up_win(t + 3) = real(z)^2 + imag(z)^2;
        end
        id = dn_pos + t;
        if id >= 1 && id <= 128
          z = A_dn(v + 1, id);
          dn_win(t + 3) = real(z)^2 + imag(z)^2;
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

function write_u32_lines(path, values)
  fid = fopen(path, 'w');
  if fid < 0
    error('Cannot open %s', path);
  end
  fprintf(fid, '%u\n', values);
  fclose(fid);
end

function write_mask_words(path, mask)
  N = numel(mask);
  words = uint32(zeros(N / 32, 1));
  for k = 0:(N - 1)
    if mask(k + 1)
      w = floor(k / 32);
      words(w + 1) = bitor(words(w + 1), ...
                           bitshift(uint32(1), mod(k, 32)));
    end
  end
  fid = fopen(path, 'w');
  if fid < 0
    error('Cannot open %s', path);
  end
  fprintf(fid, '%08x\n', words);
  fclose(fid);
end

function write_counted_lines(path, values)
  fid = fopen(path, 'w');
  if fid < 0
    error('Cannot open %s', path);
  end
  fprintf(fid, '%d\n', numel(values));
  fprintf(fid, '%u\n', values);
  fclose(fid);
end

function write_candidates(path, pairs, corr_costs, amp_costs, angle_costs)
  fid = fopen(path, 'w');
  if fid < 0
    error('Cannot open %s', path);
  end
  fprintf(fid, '%d\n', size(pairs, 1));
  for i = 1:size(pairs, 1)
    fprintf(fid, '%d %d %.9g %.9g %.9g\n', ...
            pairs(i, 1), pairs(i, 2), ...
            corr_costs(i), amp_costs(i), angle_costs(i));
  end
  fclose(fid);
end

function write_u32_binary(path, values)
  fid = fopen(path, 'wb', 'ieee-le');
  if fid < 0
    error('Cannot open %s', path);
  end
  fwrite(fid, uint32(values(:)), 'uint32');
  fclose(fid);
end
