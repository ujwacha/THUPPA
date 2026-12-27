%% processing.m - load simulated beats from disk and plot spectra
clear; clc;

script_dir = fileparts(mfilename('fullpath'));
load(fullfile(script_dir, 'simulation_data.mat'));

%% Spectra (power spectra: |FFT|^2, summed across Rx)
% Do NOT take abs(beat) before the FFT: that discards the complex phase and
% gives an envelope spectrum instead of the range/Doppler spectrum.
% Each RX channel contributes power |FFT|^2; processing stays in linear power
% and dB is used only in plots.
[N, M] = size(beat_up);

up_spec   = zeros(N, 1);
cw_spec   = zeros(N, 1);
down_spec = zeros(N, 1);
up_env    = zeros(N, 1);
cw_env    = zeros(N, 1);
down_env  = zeros(N, 1);

for rx = 1:M
    up_spec   = up_spec   + abs(fft(beat_up(:, rx) .* hamming(N))).^2;
    cw_spec   = cw_spec   + abs(fft(beat_cw(:, rx) .* hamming(N))).^2;
    down_spec = down_spec + abs(fft(beat_down(:, rx) .* hamming(N))).^2;

    up_env    = up_env    + abs(beat_up(:, rx)).^2;
    cw_env    = cw_env    + abs(beat_cw(:, rx)).^2;
    down_env  = down_env  + abs(beat_down(:, rx)).^2;
end

% Two-sided frequency axes (fftshift puts DC in the center)
f_up = ((0:N-1).' - N/2) * (fs_adc_up/N) / 1e6;   % MHz
f_cw = ((0:N-1).' - N/2) * (fs_adc_cw/N) / 1e6;   % MHz



%% Do a range angle on both

% fftshift the range axis (rows) so pk_up / pk_down row indices line up
% with the shifted spectra used for peak detection. Apply the same Hamming
% range window as the 1D spectra to suppress range sidelobes across angles.
range_angle_up   = fftshift(fft2(beat_up   .* hamming(N)), 1);
range_angle_down = fftshift(fft2(beat_down .* hamming(N)), 1);
vel_angle_cw     = fftshift(fft2(beat_cw   .* hamming(N)), 1);


%% Linear-power histograms for noise-floor estimation
% Thresholding uses only power: 200 bins over 0..100*mean(power); the
% most-populated bin centre is the noise floor and a peak must exceed
% noise_factor * noise_floor.  dB appears only in plots.
hist_bins    = 100;
span_factor  = 4;
noise_factor = 2;

% 1-D cell-averaging CFAR for angle-FFT peak detection (linear power).
% 8 training cells per side, 2 guard cells per side, alpha for Pfa 1e-3.
cfar_guard   = 2;
cfar_train   = 8;
cfar_alpha   = 8.6388;

% Use the shifted spectra for both the plots and the peak search so that the
% peak indices line up directly with the frequency axis.
up_plot   = fftshift(up_spec);
down_plot = fftshift(down_spec);
cw_plot   = fftshift(cw_spec);

[floor_up, ~, up_hist_centers, hist_up] = ...
    power_histogram(up_plot, hist_bins, span_factor);
[floor_down, ~, down_hist_centers, hist_down] = ...
    power_histogram(down_plot, hist_bins, span_factor);
[floor_cw, ~, cw_hist_centers, hist_cw] = ...
    power_histogram(cw_plot, hist_bins, span_factor);


%% Find peaks in linear power

thresh_up   = noise_factor * floor_up;
thresh_down = noise_factor * floor_down;
thresh_cw   = noise_factor * floor_cw;

% Local maximum over +/- lmax_half bins, above threshold, then keep the
% strongest peak within min_sep bins.
lmax_half = 0;
min_sep   = 3;

pk_up   = find_peaks(up_plot,   thresh_up,   lmax_half);
pk_down = find_peaks(down_plot, thresh_down, lmax_half);
pk_cw   = find_peaks(cw_plot,   thresh_cw,   0);

fprintf('Noise floors: UP %.4g, DOWN %.4g, CW %.4g\n', ...
        floor_up, floor_down, floor_cw);
fprintf('Thresholds (x%g): UP %.4g, DOWN %.4g, CW %.4g\n', ...
        noise_factor, thresh_up, thresh_down, thresh_cw);
fprintf('Peaks: UP %d, DOWN %d, CW %d\n', ...
        numel(pk_up), numel(pk_down), numel(pk_cw));




%% All candidate pairs, that do not match the velocity are removed
cp_q = {}; % this is the cost
cost_threshold = 0.4;

% CW peak bins -> radial velocities used to gate the UP/DOWN pairs.
vel_cw = lambda * (f_cw(pk_cw) * 1e6) / 2;

for ii = 1:length(pk_up)
    for jj = 1:length(pk_down)
        % check if the two combination's difference is accepted by the
        % peaks in cw and add the touple  to cp_q
        % we will find the cost using function defined, and add them to
        % cp_q (which will be a touple)
        % and after this loop, we'll do greedy bipartite
        % and plot everything
        ind_up = pk_up(ii);
        ind_down = pk_down(jj);
        if vel_matches(vel_cw, ind_up, ind_down)
            cor = correlation_five(up_plot, down_plot, ind_up, ind_down);
            corcost = 1 - cor;
            ac = amp_cost(up_plot, down_plot, ind_up, ind_down, 1.0);
            ang_cor = ang_correlation_five(range_angle_up, range_angle_down, ...
                                           ind_up, ind_down, cfar_guard, ...
                                           cfar_train, cfar_alpha);
            ang_cost = 1 - ang_cor;
            cost = total_cost(ang_cost, ac, corcost);

            if cost <= cost_threshold
                cp_q{end + 1} = [ind_up, ind_down, cost];
            end
        end
    end
end

% Sort cp_q by cost (best first), then greedy bipartite matching: accept a
% pair only when neither its UP nor its DOWN peak has been used yet.
matched = zeros(0, 3);
if ~isempty(cp_q)
    cand = cell2mat(cp_q(:));
    [~, cost_order] = sort(cand(:, 3));
    cand = cand(cost_order, :);

    used_up   = false(N, 1);
    used_down = false(N, 1);

    for ii = 1:size(cand, 1)
        ind_up   = cand(ii, 1);
        ind_down = cand(ii, 2);
        if ~used_up(ind_up) && ~used_down(ind_down)
            used_up(ind_up)     = true;
            used_down(ind_down) = true;
            matched(end + 1, :) = cand(ii, :); %#ok<AGROW>
        end
    end
end
matched = sortrows(matched, 1);

% Matched (UP, DOWN) bins -> range / velocity target points:
%   f_range = (f_up - f_down)/2,  v = lambda/4 * (f_up + f_down)
f_up_hz    = (matched(:, 1) - 1 - N/2) * (fs_adc_up/N);
f_down_hz  = (matched(:, 2) - 1 - N/2) * (fs_adc_up/N);
f_range_hz = 0.5 * (f_up_hz - f_down_hz);
v_mps      = lambda/4 * (f_up_hz + f_down_hz);
range_m    = c * T_up / (2*B) * f_range_hz;
target_points = [range_m, v_mps, matched(:, 3)];

fprintf('Greedy matched pairs: %d\n', size(matched, 1));
for k = 1:size(matched, 1)
    fprintf('  target %2d: range %6.2f m, v %+6.2f m/s, cost %7.3f\n', ...
            k, target_points(k, 1), target_points(k, 2), target_points(k, 3));
end

% For every matched frequency pair, re-detect angle peaks in the UP and DOWN
% range-angle rows. Peaks that match (or are 1 bin apart) give one point;
% the point angle is the average of the parabolic fits on UP and DOWN.
det_angle_deg = zeros(0, 1);
det_range_m   = zeros(0, 1);
det_vel_mps   = zeros(0, 1);
det_cost      = zeros(0, 1);

for im = 1:size(matched, 1)
    up_prof = abs(fftshift(range_angle_up(matched(im, 1), :), 2)).^2;
    dn_prof = abs(fftshift(range_angle_down(matched(im, 2), :), 2)).^2;

    ang_pk_up = cfar_peaks(up_prof, 3, cfar_guard, cfar_train, cfar_alpha);
    ang_pk_dn = cfar_peaks(dn_prof, 3, cfar_guard, cfar_train, cfar_alpha);

    for iu = 1:numel(ang_pk_up)
        for id = 1:numel(ang_pk_dn)
            if abs(ang_pk_dn(id) - ang_pk_up(iu)) <= 1
                up_ref = parabolic_peak(up_prof, ang_pk_up(iu));
                dn_ref = parabolic_peak(dn_prof, ang_pk_dn(id));

                ang_up = angle_from_shifted_bin(up_ref, M);
                ang_dn = angle_from_shifted_bin(dn_ref, M);
                ang_avg = 0.5 * (ang_up + ang_dn);

                det_angle_deg(end + 1, 1) = ang_avg; %#ok<AGROW>
                det_range_m(end + 1, 1)   = target_points(im, 1); %#ok<AGROW>
                det_vel_mps(end + 1, 1)   = target_points(im, 2); %#ok<AGROW>
                det_cost(end + 1, 1)      = target_points(im, 3); %#ok<AGROW>
            end
        end
    end
end
fprintf('Angle-matched detection points: %d from %d matched frequency pairs\n', ...
        numel(det_angle_deg), size(matched, 1));

% Ground-truth points from the simulation scene (sensor-relative x,y).
truth_range_m   = sqrt(sum(target_pos(1:2, :).^2, 1)).';
truth_angle_deg = atan2d(target_pos(2, :), target_pos(1, :)).';
truth_vel_mps   = sum(target_vel .* (target_pos ./ vecnorm(target_pos, 2, 1)), 1).';


%% Plot
figure(1);
subplot(2, 1, 1);
plot(f_up, log(up_plot)); hold on;
plot(f_up(pk_up), log(up_plot(pk_up)), 'rv', ...
     'MarkerFaceColor', 'r', 'MarkerSize', 6);
plot(f_up(matched(:, 1)), log(up_plot(matched(:, 1))), 'go', ...
     'MarkerSize', 10, 'LineWidth', 1.5); hold off;
grid on; xlabel('Frequency (MHz)'); ylabel('log |FFT|^2');
title(sprintf('log power FFT beat up (positive range beat): %d peaks, %d matched', ...
              numel(pk_up), size(matched, 1)));
legend('spectrum', 'peaks', 'matched', 'Location', 'best');

subplot(2, 1, 2);
plot(up_env);
grid on; xlabel('Sample'); ylabel('Power');
title('sum_{Rx} |beat up|^2');


figure(2);
subplot(2, 1, 1);
plot(f_up, log(down_plot)); hold on;
plot(f_up(pk_down), log(down_plot(pk_down)), 'rv', ...
     'MarkerFaceColor', 'r', 'MarkerSize', 6);
plot(f_up(matched(:, 2)), log(down_plot(matched(:, 2))), 'go', ...
     'MarkerSize', 10, 'LineWidth', 1.5); hold off;
grid on; xlabel('Frequency (MHz)'); ylabel('log |FFT|^2');
title(sprintf('log power FFT beat down (negative range beat): %d peaks, %d matched', ...
              numel(pk_down), size(matched, 1)));
legend('spectrum', 'peaks', 'matched', 'Location', 'best');

subplot(2, 1, 2);
plot(down_env);
grid on; xlabel('Sample'); ylabel('Power');
title('sum_{Rx} |beat down|^2');


figure(3);
subplot(2, 1, 1);
plot(f_cw, log(cw_plot)); hold on;
plot(f_cw(pk_cw), log(cw_plot(pk_cw)), 'rv', ...
     'MarkerFaceColor', 'r', 'MarkerSize', 6); hold off;
grid on; xlabel('Frequency (MHz)'); ylabel('log |FFT|^2');
title(sprintf('log power FFT beat cw (Doppler): %d peaks', numel(pk_cw)));
legend('spectrum', 'peaks', 'Location', 'best');

subplot(2, 1, 2);
plot(cw_env);
grid on; xlabel('Sample'); ylabel('Power');
title('sum_{Rx} |beat cw|^2');


%% Range-angle view, coloured by velocity: processed vs simulation truth
fig5 = figure(5); clf(fig5);
set(fig5, 'Color', 'w', 'Position', [100 100 1150 500]);

v_all = [det_vel_mps; truth_vel_mps];
v_lo = floor(min(v_all));
v_hi = ceil(max(v_all));
if v_hi <= v_lo
    v_hi = v_lo + 1;
end

subplot(1, 2, 1);
if ~isempty(det_angle_deg)
    scatter(det_angle_deg, det_range_m, 45, det_vel_mps, 'filled');
end
grid on; xlabel('Angle (deg)'); ylabel('Range (m)');
title(sprintf('Processed target points (%d points, %d pairs)', ...
              numel(det_angle_deg), size(matched, 1)));
xlim([-45 45]); ylim([25 35]); clim([v_lo v_hi]);
colormap(fig5, jet(256));
cb1 = colorbar; ylabel(cb1, 'Velocity (m/s)');

subplot(1, 2, 2);
scatter(truth_angle_deg, truth_range_m, 45, truth_vel_mps, 'filled');
grid on; xlabel('Angle (deg)'); ylabel('Range (m)');
title(sprintf('Simulation truth (%d targets)', numel(truth_range_m)));
xlim([-45 45]); ylim([25 35]); clim([v_lo v_hi]);
cb2 = colorbar; ylabel(cb2, 'Velocity (m/s)');


%% Range-angle heatmap near the 30 m dense same-range targets (29-31 m)
r_lo = 29;
r_hi = 31;
row_lo = round(2*B*r_lo / (c*T_up) / (fs_adc_up/N) + N/2 + 1);
row_hi = round(2*B*r_hi / (c*T_up) / (fs_adc_up/N) + N/2 + 1);
rows_up = row_lo:row_hi;
rows_dn = N + 2 - rows_up;
r_axis = c * T_up / (2*B) * ((rows_up - 1 - N/2) * (fs_adc_up/N));

k_angle = (-M/2 : M/2-1).';
angle_axis_deg = -asind(2 * k_angle / M);

map_up = abs(fftshift(range_angle_up(rows_up, :), 2)).^2;
map_dn = abs(fftshift(range_angle_down(rows_dn, :), 2)).^2;
patch_max = max([map_up(:); map_dn(:)]);
map_up_dB = 10*log10(map_up / patch_max + eps);
map_dn_dB = 10*log10(map_dn / patch_max + eps);

fig6 = figure(6); clf(fig6);
set(fig6, 'Color', 'w', 'Position', [100 100 1100 500]);

subplot(1, 2, 1);
imagesc(angle_axis_deg, r_axis, map_up_dB);
axis xy; colormap(fig6, jet(256));
ylim([r_axis(1) r_axis(end)]);
xlim([-45 45]);
clim([-45 0]);
xlabel('Angle (deg)'); ylabel('Range (m)');
title(sprintf('UP angle FFT, range %.1f-%.1f m', r_axis(1), r_axis(end)));
cb1 = colorbar; ylabel(cb1, 'dB');

subplot(1, 2, 2);
imagesc(angle_axis_deg, r_axis, map_dn_dB);
axis xy; colormap(fig6, jet(256));
ylim([r_axis(1) r_axis(end)]);
xlim([-45 45]);
clim([-45 0]);
xlabel('Angle (deg)'); ylabel('Range (m)');
title(sprintf('DOWN angle FFT, range %.1f-%.1f m', r_axis(1), r_axis(end)));
cb2 = colorbar; ylabel(cb2, 'dB');


%% Full-angle profiles for the matched candidate pair nearest 30 m (fig 7)
if ~isempty(matched)
    [~, im_near30] = min(abs(target_points(:, 1) - 30));
    row_up_30 = matched(im_near30, 1);
    row_dn_30 = matched(im_near30, 2);

    up_prof_30 = abs(fftshift(range_angle_up(row_up_30, :), 2)).^2;
    dn_prof_30 = abs(fftshift(range_angle_down(row_dn_30, :), 2)).^2;
    up_prof_30_dB = 10*log10(up_prof_30 / max(up_prof_30) + eps);
    dn_prof_30_dB = 10*log10(dn_prof_30 / max(dn_prof_30) + eps);

    fig7 = figure(7); clf(fig7);
    set(fig7, 'Color', 'w', 'Position', [100 100 1100 450]);

    subplot(1, 2, 1);
    plot(angle_axis_deg, up_prof_30_dB, 'LineWidth', 1.2);
    grid on; xlabel('Angle (deg)'); ylabel('dB re row max');
    title(sprintf('UP full angle profile @ %.2f m (bin %d), cost %.3f', ...
                  target_points(im_near30, 1), row_up_30, target_points(im_near30, 3)));
    xlim([min(angle_axis_deg) max(angle_axis_deg)]); ylim([-60 3]);

    subplot(1, 2, 2);
    plot(angle_axis_deg, dn_prof_30_dB, 'LineWidth', 1.2);
    grid on; xlabel('Angle (deg)'); ylabel('dB re row max');
    title(sprintf('DOWN full angle profile @ %.2f m (bin %d), cost %.3f', ...
                  target_points(im_near30, 1), row_dn_30, target_points(im_near30, 3)));
    xlim([min(angle_axis_deg) max(angle_axis_deg)]); ylim([-60 3]);
end


%% Full-angle profiles for the matched pair with the largest |velocity| (fig 8)
if ~isempty(matched)
    [~, im_fast] = max(abs(target_points(:, 2)));
    row_up_fast = matched(im_fast, 1);
    row_dn_fast = matched(im_fast, 2);

    up_prof_fast = abs(fftshift(range_angle_up(row_up_fast, :), 2)).^2;
    dn_prof_fast = abs(fftshift(range_angle_down(row_dn_fast, :), 2)).^2;
    up_prof_fast_dB = 10*log10(up_prof_fast / max(up_prof_fast) + eps);
    dn_prof_fast_dB = 10*log10(dn_prof_fast / max(dn_prof_fast) + eps);

    fig8 = figure(8); clf(fig8);
    set(fig8, 'Color', 'w', 'Position', [100 100 1100 450]);

    subplot(1, 2, 1);
    plot(angle_axis_deg, up_prof_fast_dB, 'LineWidth', 1.2);
    grid on; xlabel('Angle (deg)'); ylabel('dB re row max');
    title(sprintf('UP full angle profile @ %.2f m (bin %d), v %+.2f m/s', ...
                  target_points(im_fast, 1), row_up_fast, target_points(im_fast, 2)));
    xlim([min(angle_axis_deg) max(angle_axis_deg)]); ylim([-60 3]);

    subplot(1, 2, 2);
    plot(angle_axis_deg, dn_prof_fast_dB, 'LineWidth', 1.2);
    grid on; xlabel('Angle (deg)'); ylabel('dB re row max');
    title(sprintf('DOWN full angle profile @ %.2f m (bin %d), v %+.2f m/s', ...
                  target_points(im_fast, 1), row_dn_fast, target_points(im_fast, 2)));
    xlim([min(angle_axis_deg) max(angle_axis_deg)]); ylim([-60 3]);
end


%% Histogram plots (display only; thresholds were computed in linear power)
fig4 = figure(4); clf(fig4);
set(fig4, 'Color', 'w', 'Position', [100 100 1000 850]);

hist_vals    = {up_plot, down_plot, cw_plot};
hist_counts  = {hist_up, hist_down, hist_cw};
hist_centers = {up_hist_centers, down_hist_centers, cw_hist_centers};
hist_titles  = {'UP spectrum', 'DOWN spectrum', 'CW spectrum'};
floors = [floor_up, floor_down, floor_cw];
thrs   = [thresh_up, thresh_down, thresh_cw];
xmaxes = span_factor * [mean(up_plot), mean(down_plot), mean(cw_plot)];

for s = 1:3
    subplot(3, 1, s);
    bar(hist_centers{s}, hist_counts{s}, 1, ...
        'FaceColor', [0.25 0.45 0.75], 'EdgeColor', 'none');
    set(gca, 'YScale', 'log');
    grid on; hold on;

    yl = ylim;
    plot([floors(s) floors(s)], yl, 'g-', 'LineWidth', 1.5);
    plot([thrs(s) thrs(s)], yl, 'r-', 'LineWidth', 1.8);
    hold off;

    xlim([0 xmaxes(s)]);
    xlabel(sprintf('Power (linear; %d bins over 0..%g*mean)', ...
                   hist_bins, span_factor));
    ylabel('number of bins');
    title(sprintf('%s: noise floor %.3g, threshold %.3g (%gx floor)', ...
                  hist_titles{s}, floors(s), thrs(s), noise_factor));
    if s == 1
        legend('histogram', 'noise floor', 'threshold', ...
               'Location', 'northeast');
    end
end

fig_dir = fullfile(script_dir, 'figs_processing');
if ~exist(fig_dir, 'dir')
    mkdir(fig_dir);
end
exportgraphics(fig4, fullfile(fig_dir, 'histograms.png'), 'Resolution', 150);
fprintf('Saved %s\n', fullfile(fig_dir, 'histograms.png'));


%% Functions

function [floor_p, edges, centers, counts] = power_histogram(power_vals, nbins, span_factor)
% Histogram linear power over 0..span_factor*mean and take the mode bin as
% the noise floor.  No dB conversion is used in processing.
    if nargin < 2 || isempty(nbins)
        nbins = 200;
    end
    if nargin < 3 || isempty(span_factor)
        span_factor = 100;
    end

    p = power_vals(:);
    hi = span_factor * mean(p);
    if ~isfinite(hi) || hi <= 0
        hi = max(p);
    end
    if ~isfinite(hi) || hi <= 0
        hi = eps;
    end

    edges = linspace(0, hi, nbins + 1);
    centers = 0.5 * (edges(1:end-1) + edges(2:end));
    counts = histcounts(p, edges);
    if ~any(counts)
        floor_p = hi;
    else
        [~, k] = max(counts);
        floor_p = centers(k);
    end
end


function idx = cfar_peaks(vals_power, half_width, guard_cells, train_cells, alpha)
% 1-D cell-averaging CFAR peak detector in linear power.
% Local noise is the mean of up to train_cells bins on each side, excluding
% guard_cells adjacent bins (truncated at the profile edges).  A bin is kept
% when it exceeds alpha * local noise and is a local maximum over
% +/- half_width bins.
    vals = vals_power(:);
    n = numel(vals);
    is_peak = false(n, 1);

    for k = 1:n
        lo1 = max(1, k - guard_cells - train_cells);
        hi1 = k - guard_cells - 1;
        lo2 = k + guard_cells + 1;
        hi2 = min(n, k + guard_cells + train_cells);

        noise_sum = 0;
        ntrain = 0;
        if hi1 >= lo1
            noise_sum = noise_sum + sum(vals(lo1:hi1));
            ntrain = ntrain + (hi1 - lo1 + 1);
        end
        if hi2 >= lo2
            noise_sum = noise_sum + sum(vals(lo2:hi2));
            ntrain = ntrain + (hi2 - lo2 + 1);
        end

        if ntrain > 0
            local_thresh = alpha * (noise_sum / ntrain);
        else
            local_thresh = inf;
        end

        lo = max(1, k - half_width);
        hi = min(n, k + half_width);
        if vals(k) > local_thresh && vals(k) >= max(vals(lo:hi))
            is_peak(k) = true;
        end
    end

    idx = find(is_peak);
end


function idx = find_peaks(vals_power, threshold_power, half_width)
% Local maxima in linear power above the power threshold. Keeps plateaus.
    vals = vals_power(:);
    n = numel(vals);
    is_peak = false(n, 1);

    for k = 1:n
        lo = max(1, k - half_width);
        hi = min(n, k + half_width);
        if vals(k) >= max(vals(lo:hi)) && vals(k) > threshold_power
            is_peak(k) = true;
        end
    end

    candidates = find(is_peak);


    idx = candidates; %sort(keep);
end



function cor = correlation_five(val_power_up, val_power_down, ind_up, ind_down)
% Cosine similarity of linear-power values over +/- 2 bins around the peaks.
    half_width = 2;
    u_n        = numel(val_power_up);
    d_n        = numel(val_power_down);
    lo_up      = max(1, ind_up - half_width);
    hi_up      = min(u_n, ind_up + half_width);
    lo_down    = max(1, ind_down - half_width);
    hi_down    = min(d_n, ind_down + half_width);


    up_values   = val_power_up(lo_up : hi_up);
    down_values = val_power_down(lo_down : hi_down);


    if (length(up_values) ~= length(down_values)) 
        cor = 0;
    else
        denominator = sqrt(sum(up_values .* up_values) * sum(down_values .* down_values));
        
        cor = sum(up_values .* down_values) / denominator;
    end
end

function a = amp_cost(val_power_up, val_power_down, ind_up, ind_down, scale)
    % Normalized linear-power mismatch cost in [0, 1]: 0 = equal, 1 = far.
    pu = val_power_up(ind_up);
    pd = val_power_down(ind_down);
    a = min(1, abs(pu - pd) / (scale * (pu + pd) + eps));
end

function ang_cor = ang_correlation_five(rect_lin_up, rect_lin_down, ind_up, ind_down, ...
                                        guard_cells, train_cells, alpha)

    % angle power profiles for the given range bins
    current_up   = abs(rect_lin_up(ind_up, :)).^2;
    current_down = abs(rect_lin_down(ind_down, :)).^2;

    % linear CA-CFAR peak detection on each 128-bin angle profile
    peaks_up   = cfar_peaks(current_up,   1, guard_cells, train_cells, alpha);
    peaks_down = cfar_peaks(current_down, 1, guard_cells, train_cells, alpha);
    
    % find peaks that are close
    q_peaks = {};
    for ii = 1:length(peaks_up)
        for jj = 1:length(peaks_down)
            if abs(peaks_down(jj) - peaks_up(ii)) <= 1
                q_peaks{end + 1} = [peaks_up(ii), peaks_down(jj)];
            end
        end
    end

   max_val = 0;
   for ii = 1:length(q_peaks)
       pair = q_peaks{ii};
       up_ind = pair(1);
       down_ind = pair(2);
       cor = correlation_five(current_up, current_down, up_ind, down_ind);
       if (cor > max_val) 
           max_val = cor;
       end
   end
   ang_cor = max_val;
end

function idx_ref = parabolic_peak(vals, idx)
% Three-point parabolic interpolation around a peak bin.
    n = numel(vals);
    if idx <= 1 || idx >= n
        idx_ref = idx;
        return;
    end
    y1 = vals(idx - 1);
    y2 = vals(idx);
    y3 = vals(idx + 1);
    den = y1 - 2*y2 + y3;
    if abs(den) < eps
        delta = 0;
    else
        delta = 0.5 * (y1 - y3) / den;
    end
    delta = max(-0.5, min(0.5, delta));
    idx_ref = idx + delta;
end

function ang_deg = angle_from_shifted_bin(idx_ref, M)
% Shifted angle-FFT bin (fractional) -> physical angle in degrees.
    k_center = idx_ref - 1 - M/2;
    ang_deg = -asind(2 * k_center / M);
end

function cost = total_cost(angle_cost, amp_cost, cor_cost)
    %cost = 0.45*angle_cost + 0.35*cor_cost + 0.2*amp_cost;
    cost = 0.55*angle_cost + 0.4*cor_cost + 0.05*amp_cost;
end

function out = vel_matches(vel_peaks, ind_up, ind_down)
    % Pair velocity from an UP/DOWN peak pair vs CW-derived velocity peaks.
    % Tolerance is +/- vel_tol_res velocity resolutions (widened so wall
    % peaks whose UP/DOWN bins differ by a few bins are still accepted).
    %
    % FFT bins are the fftshift'ed indices of the 2048-pt UP/DOWN spectra
    % (fs = 1 GS/s). The DOWN beat is negative for positive range, so the
    % pair's velocity is proportional to f_up + f_down (signed):
    %   v_pair = lambda/4 * (f_up + f_down)
    % and 1 velocity resolution is lambda/4 * df_up = lambda/2 * df_cw.

    lambda   = 1550e-9;
    N_fft    = 2048;
    fs_up    = 1e9;
    fs_cw    = 0.5e9;
    vel_tol_res = 5;

    df_up = fs_up / N_fft;
    dv    = vel_tol_res * lambda / 2 * (fs_cw / N_fft);

    f_up_bin   = (ind_up   - 1 - N_fft/2) * df_up;
    f_down_bin = (ind_down - 1 - N_fft/2) * df_up;

    v_pair = lambda / 4 * (f_up_bin + f_down_bin);

    out = any(abs(vel_peaks - v_pair) <= dv);
end