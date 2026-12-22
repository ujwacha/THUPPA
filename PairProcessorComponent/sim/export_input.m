%% export_input.m - export the current processing.m input for the HLS csim E2E test.
%
% processing.m loads simulation_data.mat (beat_up / beat_cw / beat_down,
% 2048 x 128) and takes a per-RX Hamming-windowed range FFT (unshifted, raw
% FFT bin order).  PairProcessorComponent's three 32-bit input streams expect
% those range-FFT samples as packed cint16 words (real [15:0], imag [31:16])
% in channel-major order: 128 channels x 2048 range bins.
%
% This script writes:
%   data/range_input.csv   channel-major packed range-FFT words (UP/CW/DOWN)
%   data/sim_params.csv    scalar waveform/FFT parameters for the csim TB
%
% Scaling:
%   range_fft_scale = 512   -> max |range FFT| ~ 11855 (fits int16, keeps
%                              the same 56/62/56 UP/CW/DOWN mask peaks as the
%                              unquantized MATLAB data)
%   The 128-point angle FFTs are run by the actual AIE x86sim graph
%   (aie_component, TP_SHIFT=7), not emulated in MATLAB/C++.

script_dir = fileparts(mfilename('fullpath'));
if isempty(script_dir)
    script_dir = pwd;
end

mat_path = fullfile(script_dir, '..', '..', '..', 'waveform_study', ...
                    'scratch', 'simulation_data.mat');
if ~exist(mat_path, 'file')
    mat_path = '/home/light/MajorProject/waveform_study/scratch/simulation_data.mat';
end
fprintf('Loading %s\n', mat_path);
load(mat_path);

data_dir = fullfile(script_dir, 'data');
if ~exist(data_dir, 'dir')
    mkdir(data_dir);
end
input_csv  = fullfile(data_dir, 'range_input.csv');
params_csv = fullfile(data_dir, 'sim_params.csv');

range_fft_scale = 512;

[N, M] = size(beat_up);
window = hamming(N);

% Per-RX range FFTs, raw unshifted FFT bin order (matching processing.m's
% spectra before its plotting-only fftshift).
F_up = fft(beat_up   .* window, [], 1);
F_cw = fft(beat_cw   .* window, [], 1);
F_dn = fft(beat_down .* window, [], 1);

q_up = quantize_complex(F_up, range_fft_scale);
q_cw = quantize_complex(F_cw, range_fft_scale);
q_dn = quantize_complex(F_dn, range_fft_scale);

word_up = pack_cint16_words(q_up);
word_cw = pack_cint16_words(q_cw);
word_dn = pack_cint16_words(q_dn);

% q_* are N x M (row = range bin, col = RX channel).  Hardware streams are
% channel-major: ch outer loop, range bin inner loop.
up_vec   = reshape(word_up, [], 1);
cw_vec   = reshape(word_cw, [], 1);
down_vec = reshape(word_dn, [], 1);

ch_vec  = repelem((0:M-1).', N);
bin_vec = repmat((0:N-1).', M, 1);
assert(numel(ch_vec) == M * N && numel(bin_vec) == M * N);

fid = fopen(input_csv, 'w');
if fid < 0
    error('Cannot open %s for writing', input_csv);
end
fprintf(fid, 'ch,bin,up_word,cw_word,down_word\n');
packed = [uint32(ch_vec) uint32(bin_vec) up_vec cw_vec down_vec].';
fprintf(fid, '%u,%u,%08x,%08x,%08x\n', packed);
fclose(fid);
fprintf('Wrote %s (%d channel-major samples, %.2f MB)\n', ...
        input_csv, M * N, dir(input_csv).bytes / 1e6);

fid = fopen(params_csv, 'w');
if fid < 0
    error('Cannot open %s for writing', params_csv);
end
fprintf(fid, 'key,value\n');
meta = { ...
    'c', c; ...
    'lambda', lambda; ...
    'fs_adc_up', fs_adc_up; ...
    'fs_adc_cw', fs_adc_cw; ...
    'fs_tx', fs_tx; ...
    'N_fft', N; ...
    'M', M; ...
    'B', B; ...
    'T_up', T_up; ...
    'T_dn', T_dn; ...
    'T_cw', T_cw; ...
    'range_fft_scale', range_fft_scale };
for k = 1:size(meta, 1)
    fprintf(fid, '%s,%.17g\n', meta{k, 1}, meta{k, 2});
end
fclose(fid);
fprintf('Wrote %s\n', params_csv);

max_up = max(abs(q_up(:)));
max_cw = max(abs(q_cw(:)));
max_dn = max(abs(q_dn(:)));
fprintf('Quantized range FFT max |q|: UP %.0f, CW %.0f, DN %.0f\n', ...
        max_up, max_cw, max_dn);

%% Local functions -------------------------------------------------------

function q = quantize_complex(F, scale)
    re = round(real(F) / scale);
    im = round(imag(F) / scale);
    re_i = int16(max(-32768, min(32767, re)));
    im_i = int16(max(-32768, min(32767, im)));
    q = complex(double(re_i), double(im_i));
end

function W = pack_cint16_words(q)
    re_i = int16(real(q));
    im_i = int16(imag(q));
    re_u = reshape(uint32(typecast(re_i(:), 'uint16')), size(q));
    im_u = reshape(uint32(typecast(im_i(:), 'uint16')), size(q));
    W = bitor(bitshift(im_u, 16), re_u);
end
