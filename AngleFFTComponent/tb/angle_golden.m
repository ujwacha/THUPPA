function angle_golden(input_dir, golden_dir, worklist_dir, ...
                      num_aie_channels, num_frames)
%ANGLE_GOLDEN Generate golden AngleFFTComponent outputs for HLS csim.
%
% Inputs:
%   AIE x86simulator range-FFT PLIO files in input_dir
%     temp_output<up_aie_file>.txt    (default temp_output0.txt, UP)
%     temp_output<down_aie_file>.txt  (default temp_output2.txt, DOWN)
%   PairProcessorComponent work lists in worklist_dir
%     valid_in_f<f>.txt               (0xFFFF-terminated angle work list)
%
% The test size and AIE stream mapping are read from tb_config.txt in the
% same directory as this script:
%   aie_channels, frames, up_aie_file, down_aie_file
% Optional arguments override aie_channels and frames:
%   angle_golden
%   angle_golden(input_dir, golden_dir)
%   angle_golden(input_dir, golden_dir, worklist_dir)
%   angle_golden(input_dir, golden_dir, worklist_dir, aie_channels, frames)
%
% For each time frame f (1..frames) the script writes to golden_dir:
%   valid_in_f<f>.txt          work list copied from PairProcessor golden
%   fft_in_{up,down}_f<f>.bin  expected out_fft_* Hamming-windowed rows
%   angle_buf_{up,down}_f<f>.bin   expected mm angle buffers (2048 x 128)
%   angle_mask_{up,down}_f<f>.bin  expected mm masks (2048 x 4 words)
%   requests_f<f>.txt          counted packed communicator request words (hex)
%   responses_f<f>.bin         expected communicator response words
%
% The golden model mirrors the hardware exactly:
%   1. collector transposes the 128 cyclically expanded channels into
%      row-major 2048 x 128 UP/DOWN buffers;
%   2. only rows named by valid_in are Hamming-windowed, packed for the AIE
%      angle FFT, transformed (fft/2^7, rounded to cint16), and masked with
%      the 100-bin linear-power histogram detector (alpha=25, half_width=1);
%   3. communicator requests exercise mask/value reads and edge cases.
%
% The AIE 128-point FFT outputs are represented by angle_buf_{up,down};
% test.cpp feeds the actual AIE x86sim outputs temp_output3..10.txt into
% in_fft in csim and compares the resulting buffers/masks against these
% golden files.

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
  if nargin < 3 || isempty(worklist_dir)
    worklist_dir = fullfile(script_dir, '..', '..', ...
                            'PairProcessorComponent', 'tb', 'golden');
  end

  cfg = read_tb_config(fullfile(script_dir, 'tb_config.txt'));
  if nargin >= 4 && ~isempty(num_aie_channels)
    cfg.aie_channels = num_aie_channels;
  end
  if nargin >= 5 && ~isempty(num_frames)
    cfg.frames = num_frames;
  end
  aie_channels = cfg.aie_channels;
  num_frames = cfg.frames;

  N = 2048;
  angle_CH = 128;
  if ~isscalar(aie_channels) || aie_channels < 1 || ...
     aie_channels > angle_CH || aie_channels ~= floor(aie_channels)
    error('aie_channels must be an integer in 1..%d', angle_CH);
  end
  if ~isscalar(num_frames) || num_frames < 1 || ...
     num_frames ~= floor(num_frames)
    error('frames must be a positive integer');
  end
  if cfg.up_aie_file < 0 || cfg.up_aie_file ~= floor(cfg.up_aie_file) || ...
     cfg.down_aie_file < 0 || cfg.down_aie_file ~= floor(cfg.down_aie_file)
    error('up_aie_file and down_aie_file must be non-negative integers');
  end

  if exist(golden_dir, 'dir') ~= 7
    mkdir(golden_dir);
  end

  root_cfg = read_key_value_config(fullfile(script_dir, '..', '..', ...
                                            'thuppa_config.cfg'));
  alpha_angle = root_cfg.angle_noise_factor;
  half_angle  = root_cfg.angle_mask_half_width;
  w128 = round(32767 * (0.54 - 0.46 * cos(2 * pi * (0:127) / 127)));

  fprintf('=== angle_golden ===\n');
  fprintf('input_dir   : %s\n', input_dir);
  fprintf('golden_dir  : %s\n', golden_dir);
  fprintf('worklist_dir: %s\n', worklist_dir);
  fprintf('aie_channels: %d\n', aie_channels);
  fprintf('frames      : %d\n', num_frames);
  fprintf('AIE mapping : UP=temp_output%d.txt, DOWN=temp_output%d.txt\n', ...
          cfg.up_aie_file, cfg.down_aie_file);

  % ---- Load UP and DOWN range-FFT frames from AIE x86sim output -------
  up_path = fullfile(input_dir, ...
                     sprintf('temp_output%d.txt', cfg.up_aie_file));
  dn_path = fullfile(input_dir, ...
                     sprintf('temp_output%d.txt', cfg.down_aie_file));
  Zin_up = read_plio_frames(up_path, N);
  Zin_dn = read_plio_frames(dn_path, N);
  expected_frames = aie_channels * num_frames;
  fprintf('  %s: %d frame(s) x %d samples\n', ...
          up_path, size(Zin_up, 1), N);
  fprintf('  %s: %d frame(s) x %d samples\n', ...
          dn_path, size(Zin_dn, 1), N);
  if size(Zin_up, 1) ~= expected_frames
    error('%s has %d frame(s), expected %d', ...
          up_path, size(Zin_up, 1), expected_frames);
  end
  if size(Zin_dn, 1) ~= expected_frames
    error('%s has %d frame(s), expected %d', ...
          dn_path, size(Zin_dn, 1), expected_frames);
  end

  for f = 0:(num_frames - 1)
    frame_no = f + 1;
    suffix = sprintf('_f%d', frame_no);
    fprintf('--- frame %d / %d ---\n', frame_no, num_frames);

    % ---- 1. Cyclically expand AIE channel frames to 128 channels -------
    frame_base = f * aie_channels;
    chan_idx = frame_base + (0:(aie_channels - 1)) + 1;
    Zup = expand_channels(Zin_up(chan_idx, :), angle_CH);  % 128 x 2048
    Zdn = expand_channels(Zin_dn(chan_idx, :), angle_CH);  % 128 x 2048

    % Collector stores row-major bin x channel: row = range bin.
    raw_up = pack_cint16_matrix(Zup.');  % 2048 x 128 uint32 packed words
    raw_dn = pack_cint16_matrix(Zdn.');

    buf_up = raw_up;
    buf_dn = raw_dn;
    fft_in_up = uint32(zeros(N, angle_CH));
    fft_in_dn = uint32(zeros(N, angle_CH));
    mask_up = uint32(zeros(N, 4));
    mask_dn = uint32(zeros(N, 4));

    % ---- 2. Load PairProcessor angle-FFT work list ---------------------
    valid_path = fullfile(worklist_dir, ...
                          sprintf('valid_in_f%d.txt', frame_no));
    valid = read_counted_dec(valid_path);
    if isempty(valid) || valid(end) ~= 65535
      error('%s must end with 0xFFFF terminator', valid_path);
    end
    write_counted_dec(fullfile(golden_dir, ...
        sprintf('valid_in_f%d.txt', frame_no)), valid);

    items = valid(1:(end - 1));
    n_up = sum(bitand(uint32(items), uint32(32768)) == 0);
    n_dn = numel(items) - n_up;
    fprintf('  work list: %d item(s) (UP=%d, DOWN=%d) + 0xFFFF\n', ...
            numel(items), n_up, n_dn);

    % ---- 3. Run angle FFT + mask model on every requested row ----------
    for i = 1:numel(items)
      item = uint32(items(i));
      is_down = bitand(item, uint32(32768)) ~= 0;
      row = double(bitand(item, uint32(2047))) + 1;  % 1-based row

      if is_down
        src_row = Zdn(:, row).';      % 1 x 128 complex range samples
      else
        src_row = Zup(:, row).';
      end

      % Q15 Hamming multiply exactly as fft_tx() (arithmetic >> 15).
      re_w = floor(real(src_row) .* w128 / 32768);
      im_w = floor(imag(src_row) .* w128 / 32768);
      win_row = complex(re_w, im_w);
      fft_in_row = pack_cint16_matrix(win_row);

      % 128-point angle FFT with AIE TP_SHIFT=7, rounded to cint16.
      X = fft(win_row, 128, 2) / (2^7);
      qre = min(32767, max(-32768, round(real(X))));
      qim = min(32767, max(-32768, round(imag(X))));
      A_row = complex(qre, qim);
      out_row = pack_cint16_matrix(A_row);
      mask_row = angle_mask_row_words(A_row, alpha_angle, half_angle);

      if is_down
        fft_in_dn(row, :) = fft_in_row;
        buf_dn(row, :) = out_row;
        mask_dn(row, :) = mask_row;
      else
        fft_in_up(row, :) = fft_in_row;
        buf_up(row, :) = out_row;
        mask_up(row, :) = mask_row;
      end
    end

    write_u32_binary(fullfile(golden_dir, ...
        sprintf('fft_in_up%s.bin', suffix)), fft_in_up);
    write_u32_binary(fullfile(golden_dir, ...
        sprintf('fft_in_down%s.bin', suffix)), fft_in_dn);
    write_u32_binary(fullfile(golden_dir, ...
        sprintf('angle_buf_up%s.bin', suffix)), buf_up);
    write_u32_binary(fullfile(golden_dir, ...
        sprintf('angle_buf_down%s.bin', suffix)), buf_dn);
    write_u32_binary(fullfile(golden_dir, ...
        sprintf('angle_mask_up%s.bin', suffix)), mask_up);
    write_u32_binary(fullfile(golden_dir, ...
        sprintf('angle_mask_down%s.bin', suffix)), mask_dn);

    % ---- 4. Deterministic communicator request/response golden ---------
    reqs = build_requests(valid, N);
    responses = communicator_golden(reqs, buf_up, buf_dn, mask_up, mask_dn);
    write_counted_hex(fullfile(golden_dir, ...
        sprintf('requests_f%d.txt', frame_no)), reqs);
    write_u32_binary(fullfile(golden_dir, ...
        sprintf('responses_f%d.bin', frame_no)), responses);
    fprintf('  communicator: %d request(s), %d response word(s)\n', ...
            numel(reqs), numel(responses));
  end

  fprintf('Golden files written to %s\n', golden_dir);
end

% -------------------------------------------------------------------------
function cfg = read_key_value_config(path)
  cfg = struct('angle_noise_factor', 25, 'angle_mask_half_width', 1);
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
  cfg = struct('aie_channels', 2, 'frames', 2, ...
               'up_aie_file', 0, 'down_aie_file', 2);
  fid = fopen(path, 'r');
  if fid < 0
    fprintf('WARNING: %s not found; using defaults\n', path);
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
    if isnan(v) || v ~= floor(v)
      error('Invalid value for "%s" in %s', key, path);
    end
    switch key
      case 'aie_channels'
        if v < 1
          error('aie_channels must be >= 1');
        end
        cfg.aie_channels = v;
      case 'frames'
        if v < 1
          error('frames must be >= 1');
        end
        cfg.frames = v;
      case 'up_aie_file'
        if v < 0
          error('up_aie_file must be >= 0');
        end
        cfg.up_aie_file = v;
      case 'down_aie_file'
        if v < 0
          error('down_aie_file must be >= 0');
        end
        cfg.down_aie_file = v;
      otherwise
        fprintf('WARNING: unknown config key "%s" ignored\n', key);
    end
  end
  fclose(fid);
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

function words = pack_cint16_matrix(Z)
  re_i = int16(real(Z));
  im_i = int16(imag(Z));
  re_u = uint32(typecast(re_i(:), 'uint16'));
  im_u = uint32(typecast(im_i(:), 'uint16'));
  w = bitor(bitshift(im_u, 16), re_u);
  words = reshape(w, size(Z));
end

function words = angle_mask_row_words(a_row, alpha, half_width)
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
  if hi ~= 0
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

  words = uint32(zeros(1, 4));
  for m = 0:(L - 1)
    if mask(m + 1)
      w = floor(m / 32);
      words(w + 1) = bitor(words(w + 1), ...
                           bitshift(uint32(1), mod(m, 32)));
    end
  end
end

function reqs = build_requests(valid, N)
  items = uint32(valid(1:(end - 1)));
  reqs = uint32(zeros(1, 0));
  for i = 1:numel(items)
    item = items(i);
    is_down = bitand(item, uint32(32768)) ~= 0;
    row = double(bitand(item, uint32(2047)));
    % One mask request and one five-value request per work item.  The
    % position schedule visits every angle index across the work list and
    % includes boundary windows when the list is long enough.
    reqs(end + 1) = pack_request(is_down, false, true, row, 0); %#ok<AGROW>
    pos = mod((i - 1) * 37, 128);
    reqs(end + 1) = pack_request(is_down, false, false, row, pos); %#ok<AGROW>
  end

  % Explicit edge coverage: boundaries, inactive rows, and out-of-range
  % indices for both directions.
  for is_down = [false true]
    reqs(end + 1) = pack_request(is_down, false, true, 0, 0); %#ok<AGROW>
    reqs(end + 1) = pack_request(is_down, false, false, 0, 0); %#ok<AGROW>
    reqs(end + 1) = pack_request(is_down, false, true, N - 1, 0); %#ok<AGROW>
    reqs(end + 1) = pack_request(is_down, false, false, N - 1, 127); %#ok<AGROW>
    reqs(end + 1) = pack_request(is_down, false, true, N, 0); %#ok<AGROW>
    reqs(end + 1) = pack_request(is_down, false, false, 65535, 2); %#ok<AGROW>
  end
  reqs(end + 1) = pack_request(false, true, false, 0, 0); % end marker
end

function w = pack_request(down, end_flag, mask_or_values, index, position)
  w = uint32(0);
  if down
    w = bitor(w, uint32(1));
  end
  if end_flag
    w = bitor(w, bitshift(uint32(1), 1));
  end
  if mask_or_values
    w = bitor(w, bitshift(uint32(1), 2));
  end
  w = bitor(w, bitshift(uint32(bitand(uint32(index), uint32(65535))), 3));
  w = bitor(w, bitshift(uint32(bitand(uint32(position), uint32(127))), 19));
end

function resp = communicator_golden(reqs, buf_up, buf_dn, mask_up, mask_dn)
  N = size(buf_up, 1);
  resp = uint32(zeros(1, 0));
  for i = 1:numel(reqs)
    w = reqs(i);
    is_down = bitand(w, uint32(1)) ~= 0;
    is_end = bitand(w, uint32(2)) ~= 0;
    mask_or_values = bitand(w, uint32(4)) ~= 0;
    index = double(bitand(bitshift(w, -3), uint32(65535)));
    center = double(bitand(bitshift(w, -19), uint32(127)));
    if is_end
      break;
    end
    if mask_or_values
      if index < N
        if is_down
          resp = [resp, mask_dn(index + 1, :)]; %#ok<AGROW>
        else
          resp = [resp, mask_up(index + 1, :)]; %#ok<AGROW>
        end
      else
        resp = [resp, uint32(zeros(1, 4))]; %#ok<AGROW>
      end
    else
      buf = buf_up;
      if is_down
        buf = buf_dn;
      end
      for k = -2:2
        pos = center + k;
        if index < N && pos >= 0 && pos < 128
          resp(end + 1) = buf(index + 1, pos + 1); %#ok<AGROW>
        else
          resp(end + 1) = uint32(0); %#ok<AGROW>
        end
      end
    end
  end
end

function vals = read_counted_dec(path)
  fid = fopen(path, 'r');
  if fid < 0
    error('Cannot open %s', path);
  end
  n = fscanf(fid, '%d', 1);
  if isempty(n) || n < 0
    fclose(fid);
    error('Invalid count in %s', path);
  end
  vals = fscanf(fid, '%u', n);
  fclose(fid);
  if numel(vals) ~= n
    error('%s: expected %d values, got %d', path, n, numel(vals));
  end
  vals = vals.';
end

function write_counted_dec(path, vals)
  fid = fopen(path, 'w');
  if fid < 0
    error('Cannot open %s', path);
  end
  fprintf(fid, '%d\n', numel(vals));
  fprintf(fid, '%u\n', vals);
  fclose(fid);
end

function write_counted_hex(path, vals)
  fid = fopen(path, 'w');
  if fid < 0
    error('Cannot open %s', path);
  end
  fprintf(fid, '%d\n', numel(vals));
  fprintf(fid, '%08x\n', vals);
  fclose(fid);
end

function write_u32_binary(path, values)
  fid = fopen(path, 'wb', 'ieee-le');
  if fid < 0
    error('Cannot open %s', path);
  end
  % Write matrices in row-major order (the C++ layout for row x channel and
  % row x mask-word arrays).  Row/column vectors are unchanged.
  tmp = uint32(values).';
  fwrite(fid, tmp(:), 'uint32');
  fclose(fid);
end
