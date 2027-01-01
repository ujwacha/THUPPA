function plot_golden_vs_app(golden_path, app_csv_path, frame_no, truth_path)
%PLOT_GOLDEN_VS_APP Compare truth, golden and app point clouds.
%
%   plot_golden_vs_app
%   plot_golden_vs_app(golden_path, app_csv_path)
%   plot_golden_vs_app(golden_path, app_csv_path, frame_no)
%   plot_golden_vs_app(golden_path, app_csv_path, frame_no, truth_path)
%
% Panels      : Truth (RangeFFTComponent/tb/truth.bin)
%               Golden (RangeFFTComponent/tb/golden.bin)
%               App output (app_component point-cloud CSV)
%
% Axes are range [m] (y) and angle [deg] (x).  Marker color is radial
% velocity [m/s], shared between all panels and limited to common axes.
% A comparison summary is printed to the console and shown in the figure
% title.  A PNG is saved next to the app CSV as golden_vs_app_f<frame>.png.

    script_dir = fileparts(mfilename('fullpath'));
    if isempty(script_dir)
        script_dir = pwd;
    end
    if nargin < 1 || isempty(golden_path)
        golden_path = fullfile(script_dir, '..', '..', ...
                               'RangeFFTComponent', 'tb', 'golden.bin');
    end
    if nargin < 2 || isempty(app_csv_path)
        app_csv_path = fullfile(script_dir, 'out', 'component_points_f1.csv');
    end
    if nargin < 3 || isempty(frame_no)
        frame_no = 1;
    end
    if nargin < 4 || isempty(truth_path)
        truth_path = fullfile(script_dir, '..', '..', ...
                              'RangeFFTComponent', 'tb', 'truth.bin');
    end

    [truth_R, truth_v, truth_th, ~] = read_truth(truth_path, frame_no);
    [gold_R, gold_v, gold_th] = read_golden(golden_path, frame_no);
    [app_R, app_v, app_th] = read_app_csv(app_csv_path);

    if isempty(truth_R)
        error('No truth points found for frame %d in %s', ...
              frame_no, truth_path);
    end
    if isempty(gold_R)
        error('No golden points found for frame %d in %s', ...
              frame_no, golden_path);
    end
    if isempty(app_R)
        error('No app points found in %s', app_csv_path);
    end

    % Comparison tolerances: range-resolution scale, velocity-bin scale and
    % half an angle-FFT beam at broadside.  These are used only for the
    % matched-point summary; all points are still plotted.
    tol_R = 0.5;
    tol_v = 0.5;
    tol_th = 1.5;
    tol = [tol_R, tol_v, tol_th];

    gold_vs_truth = compare_clouds(truth_R, truth_v, truth_th, ...
                                   gold_R, gold_v, gold_th, ...
                                   'Golden vs truth', tol);
    app_vs_truth = compare_clouds(truth_R, truth_v, truth_th, ...
                                  app_R, app_v, app_th, ...
                                  'App vs truth', tol);
    app_vs_gold = compare_clouds(gold_R, gold_v, gold_th, ...
                                 app_R, app_v, app_th, ...
                                 'App vs golden', tol);

    fprintf('Frame %d comparison (tolerances: R<=%.3g m, v<=%.3g m/s, angle<=%.3g deg)\n', ...
            frame_no, tol_R, tol_v, tol_th);
    fprintf('  Points: truth=%d, golden=%d, app=%d\n', ...
            numel(truth_R), numel(gold_R), numel(app_R));
    print_summary(gold_vs_truth);
    print_summary(app_vs_truth);
    print_summary(app_vs_gold);

    all_R = [truth_R(:); gold_R(:); app_R(:)];
    all_th = [truth_th(:); gold_th(:); app_th(:)];
    all_v = [truth_v(:); gold_v(:); app_v(:)];
    xl = padded_limits(all_th, 0.08, 1);
    yl = padded_limits(all_R, 0.08, 1);
    vl = padded_limits(all_v, 0.05, 1);

    fig = figure('Color', 'w', ...
                 'Name', 'Truth vs Golden vs App point cloud', ...
                 'Position', [60, 100, 1900, 560]);

    subplot(1, 3, 1);
    draw_cloud(truth_th, truth_R, truth_v, vl, xl, yl);
    title(sprintf('Truth (frame %d, %d points)', ...
                  frame_no, numel(truth_R)));

    subplot(1, 3, 2);
    draw_cloud(gold_th, gold_R, gold_v, vl, xl, yl);
    title(sprintf('Golden.bin (frame %d, %d points)', ...
                  frame_no, numel(gold_R)));

    subplot(1, 3, 3);
    draw_cloud(app_th, app_R, app_v, vl, xl, yl);
    title(sprintf('App output (%d points)', numel(app_R)));

    sgtitle(sprintf(['Frame %d comparison: truth %d, golden %d (matches %d), ', ...
                     'app %d (matches truth %d, golden %d)'], ...
                    frame_no, numel(truth_R), numel(gold_R), ...
                    gold_vs_truth.matched_test, numel(app_R), ...
                    app_vs_truth.matched_test, app_vs_gold.matched_test));

    out_png = fullfile(fileparts(app_csv_path), ...
                       sprintf('golden_vs_app_f%d.png', frame_no));
    print(fig, out_png, '-dpng', '-r150');
    fprintf('Saved %s\n', out_png);
end

function draw_cloud(th, R, v, vl, xl, yl)
    scatter(th, R, 55, v, 'filled', 'MarkerEdgeColor', 'k');
    hold on;
    grid on;
    xlabel('Angle [deg]');
    ylabel('Range [m]');
    xlim(xl);
    ylim(yl);
    colormap(parula);
    caxis(vl);
    cb = colorbar;
    ylabel(cb, 'Velocity [m/s]');
end

function report = compare_clouds(ref_R, ref_v, ref_th, ...
                                test_R, test_v, test_th, label, tol)
    n_ref = numel(ref_R);
    n_test = numel(test_R);
    dR = abs(test_R(:) - ref_R(:).');
    dv = abs(test_v(:) - ref_v(:).');
    dth = abs(test_th(:) - ref_th(:).');
    score = (dR / tol(1)).^2 + (dv / tol(2)).^2 + (dth / tol(3)).^2;
    valid = dR <= tol(1) & dv <= tol(2) & dth <= tol(3);

    % Greedy one-to-one matching from the closest valid pairs outward.
    cand = find(valid);
    [~, order] = sort(score(cand));
    cand = cand(order);
    used_test = false(n_test, 1);
    used_ref = false(n_ref, 1);
    matched = 0;
    for q = 1:numel(cand)
        [ti, ri] = ind2sub([n_test, n_ref], cand(q));
        if ~used_test(ti) && ~used_ref(ri)
            used_test(ti) = true;
            used_ref(ri) = true;
            matched = matched + 1;
        end
    end

    % Nearest-neighbour error of every test point to the reference cloud.
    [~, nn] = min(score, [], 2);
    if isempty(nn)
        nearest_R = zeros(0, 1);
        nearest_v = zeros(0, 1);
        nearest_th = zeros(0, 1);
    else
        idx = sub2ind([n_test, n_ref], (1:n_test).', nn);
        nearest_R = dR(idx);
        nearest_v = dv(idx);
        nearest_th = dth(idx);
    end

    report.label = label;
    report.n_ref = n_ref;
    report.n_test = n_test;
    report.matched_test = matched;
    report.matched_ref = matched;
    report.missed_test = n_test - matched;
    report.unmatched_ref = n_ref - matched;
    report.mean_R = mean(nearest_R);
    report.max_R = max(nearest_R);
    report.mean_v = mean(nearest_v);
    report.max_v = max(nearest_v);
    report.mean_th = mean(nearest_th);
    report.max_th = max(nearest_th);
end

function print_summary(r)
    fprintf(['  %s: matched %d/%d test, %d/%d ref; missed test=%d, ', ...
             'unmatched ref=%d; NN max error R=%.3f m v=%.3f m/s ', ...
             'angle=%.3f deg\n'], ...
            r.label, r.matched_test, r.n_test, r.matched_ref, ...
            r.n_ref, r.missed_test, r.unmatched_ref, ...
            r.max_R, r.max_v, r.max_th);
end

function [R, v, th] = read_golden(path, frame_no)
    fid = fopen(path, 'r');
    if fid < 0
        error('Cannot open golden file: %s', path);
    end
    cleaner = onCleanup(@() fclose(fid));
    R = []; v = []; th = [];
    while true
        line = fgetl(fid);
        if ~ischar(line)
            break;
        end
        line = strtrim(line);
        if isempty(line) || line(1) == '#'
            continue;
        end
        vals = sscanf(line, '%f %f %f %f %f');
        if numel(vals) < 4
            continue;
        end
        if vals(1) ~= frame_no
            continue;
        end
        R(end + 1, 1) = vals(2);  %#ok<AGROW>
        v(end + 1, 1) = vals(3);  %#ok<AGROW>
        th(end + 1, 1) = vals(4); %#ok<AGROW>
    end
end

function [R, v, th, surf_id] = read_truth(path, frame_no)
    fid = fopen(path, 'r');
    if fid < 0
        error(['Cannot open truth file: %s\n', ...
               'Run RangeFFTComponent/tb/adc_synth.m first.'], path);
    end
    cleaner = onCleanup(@() fclose(fid));
    R = []; v = []; th = []; surf_id = [];
    while true
        line = fgetl(fid);
        if ~ischar(line)
            break;
        end
        line = strtrim(line);
        if isempty(line) || line(1) == '#'
            continue;
        end
        vals = sscanf(line, '%f %f %f %f %f');
        if numel(vals) < 5
            continue;
        end
        if vals(1) ~= frame_no
            continue;
        end
        R(end + 1, 1) = vals(2);       %#ok<AGROW>
        v(end + 1, 1) = vals(3);       %#ok<AGROW>
        th(end + 1, 1) = vals(4);      %#ok<AGROW>
        surf_id(end + 1, 1) = vals(5); %#ok<AGROW>
    end
end

function [R, v, th] = read_app_csv(path)
    fid = fopen(path, 'r');
    if fid < 0
        error(['Cannot open app output CSV: %s\n', ...
               'Run app_component/tb/run_tb.sh first.'], path);
    end
    cleaner = onCleanup(@() fclose(fid));
    R = []; v = []; th = [];
    header = fgetl(fid); %#ok<NASGU>
    while true
        line = fgetl(fid);
        if ~ischar(line)
            break;
        end
        line = strtrim(line);
        if isempty(line)
            continue;
        end
        fields = strsplit(line, ',');
        if numel(fields) < 8
            continue;
        end
        R(end + 1, 1) = str2double(fields{6});  %#ok<AGROW>
        v(end + 1, 1) = str2double(fields{7});  %#ok<AGROW>
        th(end + 1, 1) = str2double(fields{8}); %#ok<AGROW>
    end
end

function lims = padded_limits(x, frac, min_pad)
    lo = min(x);
    hi = max(x);
    if lo == hi
        pad = max(min_pad, abs(lo) * frac * 2);
    else
        pad = frac * (hi - lo);
    end
    lims = [lo - pad, hi + pad];
end
