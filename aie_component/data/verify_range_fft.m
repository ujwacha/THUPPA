function ok = verify_range_fft(output_dir)
%VERIFY_RANGE_FFT Golden FFT verification for the 3 AIE range FFT streams.
%
%   Reads the 128-bit PLIO input files temp_input{0,1,2}.txt from this
%   directory, computes the 2048-point golden FFT (TP_SHIFT = 11), writes
%   temp_golden{0,1,2}.txt in the same PLIO TXT format, and compares the
%   golden output against the selected AIE simulator output
%   temp_output{0,1,2}.txt.
%
%   When no output directory argument is supplied, the function asks whether
%   to use the aiesimulator output or the x86simulator output (or a custom
%   path).  You can also select directly:
%
%       verify_range_fft                          % ask interactively
%       verify_range_fft('aiesim')                % aiesimulator_output/data
%       verify_range_fft('x86sim')                % x86simulator_output/data
%       verify_range_fft('path/to/output_dir')    % custom directory
%
%   For every compared frame an interactive MATLAB figure is opened comparing
%   the golden and AIE output magnitude (linear and dB), complex error, and
%   error magnitude.  The figures support MATLAB zoom/pan/data tips and stay
%   open after the script finishes.  Each comparison graph is also saved as a
%   PNG file in the selected output directory.
%
%   PLIO TXT format (UG1076):
%       512 lines per 2048-point frame, 8 signed integers per line:
%           r0 i0 r1 i1 r2 i2 r3 i3
%       Four cint16 samples per 128-bit beat, lowest lane (lane 0) first.
%       The first line of a frame holds samples 0..3.
%
%   The range FFT instances in ../src/graph.h use TP_SHIFT = 11, so the
%   golden result is fft(x, 2048) / 2^11 rounded/clamped to cint16.

  N = 2048;
  SHIFT = 11;
  CINT16_PER_BEAT = 4;
  LINES_PER_FRAME = N / CINT16_PER_BEAT;   % 512 lines
  NUM_STREAMS = 3;
  TOL = 5.0;                               % max |complex error| per sample

  script_dir = fileparts(mfilename('fullpath'));

  if nargin < 1 || isempty(output_dir) || ...
     (ischar(output_dir) && strcmpi(strtrim(output_dir), 'ask'))
    output_dir = choose_output_dir(script_dir);
  else
    output_dir = resolve_output_dir(char(output_dir), script_dir);
  end

  fprintf('=== verify_range_fft ===\n');
  fprintf('N = %d, TP_SHIFT = %d, tolerance = %.1f, cint16 clamp [-32768, 32767]\n', ...
          N, SHIFT, TOL);
  fprintf('input/golden dir: %s\n', script_dir);
  if isempty(output_dir)
    fprintf('WARNING: no AIE output directory selected; golden files will be generated only.\n');
  else
    fprintf('AIE output dir  : %s\n', output_dir);
  end

  all_ok = true;
  scale = 2^SHIFT;

  for stream = 0:(NUM_STREAMS - 1)
    in_path = fullfile(script_dir, sprintf('temp_input%d.txt', stream));
    golden_path = fullfile(script_dir, sprintf('temp_golden%d.txt', stream));
    out_path = fullfile(output_dir, sprintf('temp_output%d.txt', stream));

    x = read_plio_txt(in_path, LINES_PER_FRAME);
    n_in_frames = size(x, 2);

    golden = zeros(N, n_in_frames);
    for f = 1:n_in_frames
      g = fft(x(:, f), N) / scale;
      re = min(32767, max(-32768, round(real(g))));
      im = min(32767, max(-32768, round(imag(g))));
      golden(:, f) = complex(re, im);
    end
    write_plio_txt(golden_path, golden);

    fprintf('\n[range stream %d]\n', stream);
    fprintf('  wrote %s (%d frame(s) x %d samples)\n', ...
            golden_path, n_in_frames, N);

    if isempty(output_dir) || exist(out_path, 'file') ~= 2
      fprintf('  SKIP: %s not found\n', out_path);
      all_ok = false;
      continue;
    end

    y = read_plio_txt(out_path, LINES_PER_FRAME);
    n_out_frames = size(y, 2);
    n_cmp = min(n_in_frames, n_out_frames);

    fprintf('  loaded %s (%d frame(s) x %d samples)\n', ...
            out_path, n_out_frames, N);
    if n_out_frames ~= n_in_frames
      fprintf('  NOTE: frame count differs (golden=%d, output=%d); comparing %d frame(s).\n', ...
              n_in_frames, n_out_frames, n_cmp);
    end
    if n_cmp == 0
      fprintf('  FAIL: no frames to compare\n');
      all_ok = false;
      continue;
    end

    diff_complex = y(:, 1:n_cmp) - golden(:, 1:n_cmp);
    err = abs(diff_complex);
    max_err = max(err(:));
    rms_err = sqrt(mean(err(:) .^ 2));
    exact_pct = 100 * mean(diff_complex(:) == 0);
    stream_ok = (max_err <= TOL);

    for f = 1:n_cmp
      frame_err = err(:, f);
      frame_max = max(frame_err);
      frame_rms = sqrt(mean(frame_err .^ 2));
      frame_exact = 100 * mean(diff_complex(:, f) == 0);
      fprintf('  frame %d: max |error| = %.3f, rms |error| = %.3f, exact = %.2f%%\n', ...
              f - 1, frame_max, frame_rms, frame_exact);
      % visualize_comparison(stream, f - 1, golden(:, f), y(:, f), TOL, ...
      %                      output_dir);
    end

    fprintf('  max |error| : %.3f\n', max_err);
    fprintf('  rms |error| : %.3f\n', rms_err);
    fprintf('  exact match : %.2f%% of samples\n', exact_pct);
    if stream_ok
      fprintf('  result      : PASS\n');
    else
      fprintf('  result      : FAIL (max error %.3f > %.1f)\n', max_err, TOL);
    end
    all_ok = all_ok && stream_ok;
  end

  fprintf('\nOVERALL: %s\n', ternary(all_ok, 'PASS', 'FAIL'));
  ok = all_ok;
end

function output_dir = choose_output_dir(script_dir)
%CHOOSE_OUTPUT_DIR Ask the user which simulator output directory to use.

  aie_dir = fullfile(script_dir, '..', 'aiesimulator_output', 'data');
  x86_dir = fullfile(script_dir, '..', 'x86simulator_output', 'data');

  aie_found = exist(fullfile(aie_dir, 'temp_output0.txt'), 'file') == 2;
  x86_found = exist(fullfile(x86_dir, 'temp_output0.txt'), 'file') == 2;

  fprintf('\n=== Select AIE simulator output data ===\n');
  fprintf('  [1] aiesimulator : %s%s\n', ...
          aie_dir, ternary(aie_found, '  (found)', '  (not found)'));
  fprintf('  [2] x86simulator : %s%s\n', ...
          x86_dir, ternary(x86_found, '  (found)', '  (not found)'));
  fprintf('  [3] custom path\n');

  if aie_found
    default_choice = '1';
  elseif x86_found
    default_choice = '2';
  else
    default_choice = '1';
  end

  output_dir = aie_dir;
  for attempt = 1:5
    prompt = sprintf('Choose output data [1/2/3] (Enter = %s): ', default_choice);
    choice = strtrim(input(prompt, 's'));
    if isempty(choice)
      choice = default_choice;
    end

    switch lower(choice)
      case {'1', 'a', 'aie', 'aiesim', 'aiesimulator'}
        output_dir = aie_dir;
      case {'2', 'x', 'x86', 'x86sim', 'x86simulator'}
        output_dir = x86_dir;
      case {'3', 'c', 'custom'}
        output_dir = strtrim(input('Enter output directory: ', 's'));
        if isempty(output_dir)
          fprintf('No path entered.\n');
          continue;
        end
      otherwise
        output_dir = choice;   % allow entering a path directly
    end

    if exist(output_dir, 'dir') == 7
      return;
    end
    fprintf('Directory not found: %s\n', output_dir);
  end
end

function output_dir = resolve_output_dir(arg, script_dir)
%RESOLVE_OUTPUT_DIR Resolve aliases such as 'aiesim' / 'x86sim' to paths.

  arg = strtrim(arg);
  switch lower(arg)
    case {'aie', 'aiesim', 'aiesimulator'}
      output_dir = fullfile(script_dir, '..', 'aiesimulator_output', 'data');
    case {'x86', 'x86sim', 'x86simulator'}
      output_dir = fullfile(script_dir, '..', 'x86simulator_output', 'data');
    otherwise
      output_dir = arg;
  end
end

% function visualize_comparison(stream, frame, golden, actual, TOL, ...
%                               output_dir)
% %VISUALIZE_COMPARISON Plot golden vs AIE output for one frame.

%   N = numel(golden);
%   idx = 0:(N - 1);
%   err_c = actual - golden;
%   err = abs(err_c);
%   max_err = max(err);
%   rms_err = sqrt(mean(err .^ 2));

%   % Open a normal MATLAB figure window and keep it open.  Standard MATLAB
%   % figure interactions (zoom, pan, data tips, legend toggling, etc.) are
%   % enabled on every axes.
%   fig = figure('Name', sprintf('Range FFT stream %d, frame %d', stream, frame), ...
%                'NumberTitle', 'off', 'Color', 'w', 'Visible', 'on', ...
%                'WindowStyle', 'normal', ...
%                'Position', [100, 100, 1200, 800]);

%   % 1) Magnitude, linear scale
%   ax1 = subplot(2, 2, 1);
%   plot(idx, abs(golden), 'b-', 'LineWidth', 1.2);
%   hold on;
%   plot(idx, abs(actual), 'r--', 'LineWidth', 1.1);
%   grid on;
%   xlim([0, N - 1]);
%   xlabel('Sample index');
%   ylabel('Magnitude');
%   title('|FFT| linear: golden vs AIE output');
%   legend('golden', 'AIE output', 'Location', 'best');
%   make_axes_interactive(ax1);

%   % 2) Magnitude, dB scale
%   gdb = 20 * log10(max(abs(golden), 1e-12));
%   adb = 20 * log10(max(abs(actual), 1e-12));
%   top_db = max([gdb; adb]) + 5;
%   bot_db = top_db - 100;
%   ax2 = subplot(2, 2, 2);
%   plot(idx, gdb, 'b-', 'LineWidth', 1.2);
%   hold on;
%   plot(idx, adb, 'r--', 'LineWidth', 1.1);
%   grid on;
%   xlim([0, N - 1]);
%   ylim([bot_db, top_db]);
%   xlabel('Sample index');
%   ylabel('Magnitude (dB)');
%   title('|FFT| dB: golden vs AIE output');
%   legend('golden', 'AIE output', 'Location', 'best');
%   make_axes_interactive(ax2);

%   % 3) Complex error (real and imaginary parts)
%   ax3 = subplot(2, 2, 3);
%   plot(idx, real(err_c), 'b-', 'LineWidth', 1.0);
%   hold on;
%   plot(idx, imag(err_c), 'r-', 'LineWidth', 1.0);
%   grid on;
%   xlim([0, N - 1]);
%   xlabel('Sample index');
%   ylabel('Error');
%   title('Complex error: output - golden');
%   legend('Re(error)', 'Im(error)', 'Location', 'best');
%   make_axes_interactive(ax3);

%   % 4) Error magnitude with tolerance
%   ax4 = subplot(2, 2, 4);
%   plot(idx, err, 'k-', 'LineWidth', 1.1);
%   hold on;
%   yline(TOL, 'r--', sprintf('TOL = %.1f', TOL), 'LineWidth', 1.2);
%   grid on;
%   xlim([0, N - 1]);
%   ylim([0, max([err(:); TOL]) * 1.15 + 1e-3]);
%   xlabel('Sample index');
%   ylabel('|error|');
%   title(sprintf('|error| (max %.3f, rms %.3f)', max_err, rms_err));
%   make_axes_interactive(ax4);

%   % Enable data cursor/zoom/pan toolbar and let MATLAB manage the figure.
%   try
%     fig.MenuBar = 'figure';
%     fig.ToolBar = 'figure';
%   catch
%   end
%   sgtitle(sprintf('Range FFT stream %d, frame %d: golden vs AIE output', ...
%                   stream, frame));

%   % Always generate the comparison graph as a PNG file too.
%   png_path = fullfile(output_dir, ...
%                       sprintf('verify_range_fft_stream%d_frame%d.png', ...
%                               stream, frame));
%   if exist('exportgraphics', 'file') == 2
%     exportgraphics(fig, png_path, 'Resolution', 150);
%   else
%     print(fig, png_path, '-dpng', '-r150');
%   end
%   fprintf('  saved comparison plot: %s\n', png_path);

%   % Keep the MATLAB figure window open so it can be explored interactively.
%   drawnow;
% end

% function make_axes_interactive(ax)
% %MAKE_AXES_INTERACTIVE Enable MATLAB default interactions on an axes.

%   try
%     enableDefaultInteractivity(ax);
%   catch
%     % Older MATLAB releases have default interactions enabled already.
%   end
% end

function frames = read_plio_txt(path, lines_per_frame)
%READ_PLIO_TXT Read 128-bit PLIO TXT into frames x N complex samples.
%   Non-numeric trace lines (for example "T 5545600 ps" / "TLAST" written by
%   aiesimulator output) are ignored.

  fid = fopen(path, 'r');
  if fid < 0
    error('verify_range_fft: cannot open %s', path);
  end

  rows = zeros(0, 8);
  while true
    line = fgetl(fid);
    if ~ischar(line)
      break;
    end
    vals = sscanf(line, '%f');
    if numel(vals) == 8 && all(isfinite(vals))
      rows(end + 1, :) = vals(:).'; %#ok<AGROW>
    end
  end
  fclose(fid);

  if isempty(rows)
    error('verify_range_fft: %s contains no PLIO data lines', path);
  end
  if mod(size(rows, 1), lines_per_frame) ~= 0
    error('verify_range_fft: %s has %d PLIO lines, not a multiple of %d', ...
          path, size(rows, 1), lines_per_frame);
  end

  % Each row is: r0 i0 r1 i1 r2 i2 r3 i3 (4 lanes, lane 0 first).
  z = complex(rows(:, 1:2:end), rows(:, 2:2:end));  % lines x 4 lanes
  % Column-major over z.' yields line0 lane0..3, line1 lane0..3, ...
  frames = reshape(z.', lines_per_frame * 4, []);
end

function write_plio_txt(path, frames)
%WRITE_PLIO_TXT Write frames x N complex samples in 128-bit PLIO TXT format.

  [n, nframes] = size(frames);
  if mod(n, 4) ~= 0
    error('verify_range_fft: frame length %d is not a multiple of 4', n);
  end

  fid = fopen(path, 'w');
  if fid < 0
    error('verify_range_fft: cannot write %s', path);
  end

  for f = 1:nframes
    lanes = reshape(frames(:, f), 4, []).';  % (N/4) x 4, lane 0 first
    for r = 1:size(lanes, 1)
      v = lanes(r, :);
      r0 = int32(real(v(1))); i0 = int32(imag(v(1)));
      r1 = int32(real(v(2))); i1 = int32(imag(v(2)));
      r2 = int32(real(v(3))); i2 = int32(imag(v(3)));
      r3 = int32(real(v(4))); i3 = int32(imag(v(4)));
      fprintf(fid, '%d %d %d %d %d %d %d %d\n', ...
              r0, i0, r1, i1, r2, i2, r3, i3);
    end
  end
  fclose(fid);
end

function out = ternary(cond, a, b)
  if cond
    out = a;
  else
    out = b;
  end
end
