function plot_golden_vs_app(golden_path, app_csv_path, frame_no)
%PLOT_GOLDEN_VS_APP Side-by-side range/angle/velocity point-cloud plot.
%
%   plot_golden_vs_app
%   plot_golden_vs_app(golden_path, app_csv_path)
%   plot_golden_vs_app(golden_path, app_csv_path, frame_no)
%
% Left panel  : RangeFFTComponent/tb/golden.bin
% Right panel : app_component point-cloud CSV
%
% Axes are range [m] (y) and angle [deg] (x).  Marker color is radial
% velocity [m/s], shared between both panels.  A PNG is saved next to the
% app CSV as golden_vs_app_f<frame>.png.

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

    [gold_R, gold_v, gold_th] = read_golden(golden_path, frame_no);
    [app_R, app_v, app_th] = read_app_csv(app_csv_path);

    if isempty(gold_R)
        error('No golden points found for frame %d in %s', ...
              frame_no, golden_path);
    end
    if isempty(app_R)
        error('No app points found in %s', app_csv_path);
    end

    all_v = [gold_v(:); app_v(:)];
    v_lo = min(all_v);
    v_hi = max(all_v);
    if v_lo == v_hi
        v_lo = v_lo - 1;
        v_hi = v_hi + 1;
    end

    fig = figure('Color', 'w', 'Name', 'Golden vs App point cloud', ...
                 'Position', [100, 100, 1400, 560]);

    subplot(1, 2, 1);
    scatter(gold_th, gold_R, 55, gold_v, 'filled', 'MarkerEdgeColor', 'k');
    hold on;
    grid on;
    xlabel('Angle [deg]');
    ylabel('Range [m]');
    title(sprintf('Golden.bin (frame %d, %d points)', ...
                  frame_no, numel(gold_R)));
    xlim_padded(gold_th);
    ylim_padded(gold_R);
    colormap(parula);
    caxis([v_lo, v_hi]);
    cb1 = colorbar;
    ylabel(cb1, 'Velocity [m/s]');

    subplot(1, 2, 2);
    scatter(app_th, app_R, 55, app_v, 'filled', 'MarkerEdgeColor', 'k');
    hold on;
    grid on;
    xlabel('Angle [deg]');
    ylabel('Range [m]');
    title(sprintf('App output (%d points)', numel(app_R)));
    xlim_padded(app_th);
    ylim_padded(app_R);
    colormap(parula);
    caxis([v_lo, v_hi]);
    cb2 = colorbar;
    ylabel(cb2, 'Velocity [m/s]');

    out_png = fullfile(fileparts(app_csv_path), ...
                       sprintf('golden_vs_app_f%d.png', frame_no));
    print(fig, out_png, '-dpng', '-r150');
    fprintf('Saved %s\n', out_png);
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

function xlim_padded(x)
    lo = min(x);  hi = max(x);
    if lo == hi
        pad = max(1, abs(lo) * 0.1);
    else
        pad = 0.08 * (hi - lo);
    end
    xlim([lo - pad, hi + pad]);
end

function ylim_padded(y)
    lo = min(y);  hi = max(y);
    if lo == hi
        pad = max(1, abs(lo) * 0.1);
    else
        pad = 0.08 * (hi - lo);
    end
    ylim([lo - pad, hi + pad]);
end
