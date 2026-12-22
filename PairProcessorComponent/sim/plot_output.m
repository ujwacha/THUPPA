%% plot_output.m - plot PairProcessor csim E2E outputs.
%
% Reads:
%   out/e2e_output.csv      matched detections (range, velocity, angle, cost)
%   out/e2e_candidates.csv  all accepted candidates (sorted, with match flag)
%   ../../../waveform_study/scratch/simulation_data.mat  scene truth
%
% Writes:
%   out/e2e_plot.png

script_dir = fileparts(mfilename('fullpath'));
if isempty(script_dir)
    script_dir = pwd;
end

out_dir = fullfile(script_dir, 'out');
output_csv = fullfile(out_dir, 'e2e_output.csv');
candidates_csv = fullfile(out_dir, 'e2e_candidates.csv');
plot_png = fullfile(out_dir, 'e2e_plot.png');

if ~exist(output_csv, 'file')
    error('Missing %s; run the csim E2E test first.', output_csv);
end

det = readtable(output_csv);
if exist(candidates_csv, 'file')
    cand = readtable(candidates_csv);
else
    cand = table();
end

mat_path = fullfile(script_dir, '..', '..', '..', 'waveform_study', ...
                    'scratch', 'simulation_data.mat');
truth_range_m = [];
truth_angle_deg = [];
truth_vel_mps = [];
if exist(mat_path, 'file')
    S = load(mat_path, 'target_pos', 'target_vel');
    if isfield(S, 'target_pos')
        target_pos = S.target_pos;
        target_vel = S.target_vel;
        truth_range_m = sqrt(target_pos(1, :).^2 + target_pos(2, :).^2).';
        truth_angle_deg = atan2d(target_pos(2, :), target_pos(1, :)).';
        truth_vel_mps = sum(target_vel .* ...
            (target_pos ./ vecnorm(target_pos, 2, 1)), 1).';
    end
end

fprintf('Loaded %d matched detection(s), %d accepted candidate(s)\n', ...
        height(det), height(cand));

fig = findobj('Type', 'figure', 'Tag', 'pair_e2e_plot');
if isempty(fig)
    fig = figure('Tag', 'pair_e2e_plot', 'Name', 'PairProcessor E2E', ...
                 'Position', [100 100 1280 900]);
else
    fig = fig(1);
    figure(fig);
    clf(fig);
end

% Range-angle view: processed matched points.
subplot(2, 2, 1);
hold on;
if ~isempty(det)
    scatter(det.angle_deg, det.range_m, 45, det.velocity_mps, 'filled');
    colormap(gca, parula);
    cb = colorbar;
    ylabel(cb, 'velocity (m/s)');
end
grid on;
xlabel('angle (deg)');
ylabel('range (m)');
title(sprintf('Processed matched points (%d)', height(det)));
xlim([-90 90]);

% Range-angle view: simulation truth.
subplot(2, 2, 2);
hold on;
if ~isempty(truth_range_m)
    scatter(truth_angle_deg, truth_range_m, 45, truth_vel_mps, 'filled');
    colormap(gca, parula);
    cb = colorbar;
    ylabel(cb, 'velocity (m/s)');
end
grid on;
xlabel('angle (deg)');
ylabel('range (m)');
title(sprintf('Simulation truth (%d targets)', numel(truth_range_m)));
xlim([-90 90]);

% Range-velocity view: processed matched points and truth.
subplot(2, 2, 3);
hold on;
h_det = [];
h_truth = [];
if ~isempty(det)
    h_det = scatter(det.range_m, det.velocity_mps, 55, ...
                    det.cost, 'filled', 'MarkerEdgeColor', 'k');
end
if ~isempty(truth_range_m)
    h_truth = scatter(truth_range_m, truth_vel_mps, 80, 'r', 'x', ...
                      'LineWidth', 1.8);
end
grid on;
xlabel('range (m)');
ylabel('velocity (m/s)');
title('Range-velocity: matched detections vs truth');
if ~isempty(h_det)
    colormap(gca, turbo);
    cb = colorbar;
    ylabel(cb, 'combined cost');
end
legend_entries = {};
legend_handles = [];
if ~isempty(h_det)
    legend_handles(end + 1) = h_det;
    legend_entries{end + 1} = 'matched';
end
if ~isempty(h_truth)
    legend_handles(end + 1) = h_truth;
    legend_entries{end + 1} = 'truth';
end
if ~isempty(legend_handles)
    legend(legend_handles, legend_entries, 'Location', 'best');
end

% All accepted candidates (matched vs unmatched) in range-velocity space.
subplot(2, 2, 4);
hold on;
if ~isempty(cand)
    matched_mask = cand.matched ~= 0;
    if any(matched_mask)
        scatter(cand.range_m(matched_mask), cand.velocity_mps(matched_mask), ...
                45, cand.cost(matched_mask), 'filled', 'MarkerEdgeColor', 'k');
    end
    if any(~matched_mask)
        scatter(cand.range_m(~matched_mask), ...
                cand.velocity_mps(~matched_mask), ...
                35, cand.cost(~matched_mask), 'o', 'LineWidth', 1.2);
    end
    colormap(gca, turbo);
    cb = colorbar;
    ylabel(cb, 'combined cost');
end
grid on;
xlabel('range (m)');
ylabel('velocity (m/s)');
title(sprintf('Accepted candidates (%d, %d matched)', ...
              height(cand), sum(cand.matched ~= 0)));

exportgraphics(fig, plot_png, 'Resolution', 150);
% Keep the figure open/visible for interactive inspection and also write PNG.
fprintf('Wrote %s\n', plot_png);
