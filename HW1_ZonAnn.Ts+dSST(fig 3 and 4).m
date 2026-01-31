%% =========================================================================
% OCES 7008 HW #1 by Tongyang LI (M-C5-5362-1)
% Figure 3 and 4: Analysis using Surface Temperature (Ts+dSST)


%% =========================================================================
%  PART 1: Load Data
% =========================================================================
filename = 'ZonAnn.Ts+dSST.csv'; 
raw_data = readmatrix(filename); 

if isnan(raw_data(1,1))
    raw_data(1,:) = [];
end

% sst_glob: [Year, Glob] 
sst_glob = raw_data(:, [1, 2]); 
% sst_arc:  [Year, 64N-90N]
sst_arc  = raw_data(:, [1, 8]); 
% sst_so:   [Year, 90S-64S] 
sst_so   = raw_data(:, [1, 15]); 

%% =========================================================================
%  PART 2: Calculations
% =========================================================================

%===================plot Obs (Figure 1)===========
figure('Color', 'w', 'Position', [100, 100, 800, 500]); 
hold on; grid on; box on;

h1 = plot(sst_glob(:,1), sst_glob(:,2), 'k.-', 'LineWidth', 1, 'MarkerSize', 8); % Global
h2 = plot(sst_arc(:,1),  sst_arc(:,2),  'r.-', 'LineWidth', 1, 'MarkerSize', 8);% Arctic 
h3 = plot(sst_so(:,1),   sst_so(:,2),   'b.-', 'LineWidth', 1, 'MarkerSize', 8); % S. Ocean

xlim([1880, 2024]); 
xticks(1880:10:2020); 

y_all = [sst_glob(:,2); sst_arc(:,2); sst_so(:,2)];
ylim([min(y_all)-0.5, max(y_all)+0.5]);

xlabel('Time (Year)', 'FontSize', 12, 'FontWeight', 'bold', 'FontName', 'Times New Roman');
ylabel('Temperature Anomaly (°C)', 'FontSize', 12, 'FontWeight', 'bold', 'FontName', 'Times New Roman');
title('Long-term Surface Temperature Anomalies (1880-2022)', ...
      'FontSize', 14, 'FontWeight', 'bold', 'FontName', 'Times New Roman');
yline(0, '-', 'Color', [0.5 0.5 0.5], 'LineWidth', 1);

lgnd = legend([h1, h2, h3], ...
    'Global Surface Temp ', ...
    'Arctic Surface Temp (64^{\circ}N - 90^{\circ}N)', ...
    'S. Ocean Surface Temp (90^{\circ}S - 64^{\circ}S)');
set(lgnd, 'Location', 'NorthWest', 'FontSize', 10, 'Box', 'on', 'FontName', 'Times New Roman');

set(gca, 'FontSize', 12, 'FontName', 'Times New Roman', 'LineWidth', 1);

%% =========================================================================
%  PART 3: Calculations
% =========================================================================

id1 = find(sst_glob(:,1) == 1960);
id2 = find(sst_glob(:,1) == 1990);

do_regress = @(y) regress(y, [ones(length(y),1), (1:length(y))']);

% --- 1. Global ---
a_glob1 = do_regress(sst_glob(id1:id2, 2)); 
a_glob2 = do_regress(sst_glob(id2+1:end, 2));
% --- 2. Arctic (64N-90N) ---
a_arc1 = do_regress(sst_arc(id1:id2, 2));
a_arc2 = do_regress(sst_arc(id2+1:end, 2));
% --- 3. Southern Ocean (90S-64S) ---
a_so1 = do_regress(sst_so(id1:id2, 2));
a_so2 = do_regress(sst_so(id2+1:end, 2));

% --- 4. Quadratic ---
idx_all = find(sst_glob(:,1) >= 1960 & sst_glob(:,1) <= 2022);
x_year  = sst_glob(idx_all, 1); 

p_glob_quad = polyfit(x_year, sst_glob(idx_all, 2), 2);
p_arc_quad  = polyfit(x_year, sst_arc(idx_all, 2), 2);
p_so_quad   = polyfit(x_year, sst_so(idx_all, 2), 2);

% Y
y_glob_quad = polyval(p_glob_quad, x_year);
y_arc_quad  = polyval(p_arc_quad, x_year);
y_so_quad   = polyval(p_so_quad, x_year);

%% =========================================================================
%  PART 4: Plotting Subplots
% =========================================================================

figure('Color', 'w', 'Position', [100, 100, 800, 900]); 

% === Subplot (a): linear regression ===
subplot(2, 1, 1); 
hold on; grid on; box on;

% 1. Raw data
h1 = plot(sst_glob(:,1), sst_glob(:,2), 'k', 'LineWidth', 1.0); 
h2 = plot(sst_arc(:,1),  sst_arc(:,2),  'r', 'LineWidth', 1.0); 
h3 = plot(sst_so(:,1),   sst_so(:,2),   'b', 'LineWidth', 1.0); 

% 2. linear trends
get_line_y = @(a, len) a(1) + a(2) * (1:len)'; % 辅助函数生成Y值
time1 = sst_glob(id1:id2, 1);
time2 = sst_glob(id2+1:end, 1);

h4 = plot(time1, get_line_y(a_glob1, length(time1)), 'k--', 'LineWidth', 1.5);
h5 = plot(time2, get_line_y(a_glob2, length(time2)), 'k--', 'LineWidth', 1.5);
h6 = plot(time1, get_line_y(a_arc1, length(time1)), 'r--', 'LineWidth', 1.5);
h7 = plot(time2, get_line_y(a_arc2, length(time2)), 'r--', 'LineWidth', 1.5);
h8 = plot(time1, get_line_y(a_so1, length(time1)), 'b--', 'LineWidth', 1.5);
h9 = plot(time2, get_line_y(a_so2, length(time2)), 'b--', 'LineWidth', 1.5);

xline(1990.5, ':', 'Color', [0.5 0.5 0.5], 'LineWidth', 1.2); 
xlim([1960, 2024]); xticks(1960:10:2020);
y_vals = [sst_arc(idx_all,2); sst_glob(idx_all,2); sst_so(idx_all,2)];
ylim([min(y_vals)-0.5, max(y_vals)+0.5]); 
ylabel('Temp Anomaly (°C)', 'FontSize', 11, 'FontName', 'Times New Roman');
title('(a) Surface Temperature Linear Trends (1960–1990 vs. 1991–2022)', 'FontSize', 12, 'FontWeight', 'bold', 'FontName', 'Times New Roman', 'Units', 'normalized', 'Position', [0.5, 1.02, 0]);
lgnd_a = legend([h1, h2, h3, h4, h5, h6, h7, h8, h9], ...
    'Global', 'Arctic (64N-90N)', 'S. Ocean (90S-64S)', ...
    ['G 1960-1990: ', num2str(a_glob1(2), '%.3f')], ['G 1991-2022: ', num2str(a_glob2(2), '%.3f')], ...
    ['A 1960-1990: ', num2str(a_arc1(2), '%.3f')],  ['A 1991-2022: ', num2str(a_arc2(2), '%.3f')], ...
    ['S 1960-1990: ', num2str(a_so1(2), '%.3f')],   ['S 1991-2022: ', num2str(a_so2(2), '%.3f')]);
set(lgnd_a, 'Location', 'NorthWest', 'NumColumns', 3, 'FontSize', 8, 'Box', 'off');

% === Subplot (b): quadratic fits ===
subplot(2, 1, 2);
hold on; grid on; box on;

plot(sst_glob(:,1), sst_glob(:,2), 'k', 'LineWidth', 1.0);
plot(sst_arc(:,1),  sst_arc(:,2),  'r', 'LineWidth', 1.0);
plot(sst_so(:,1),   sst_so(:,2),   'b', 'LineWidth', 1.0);
h_quad_glob = plot(x_year, y_glob_quad, 'g--', 'LineWidth', 2);
h_quad_arc  = plot(x_year, y_arc_quad,  'm--', 'LineWidth', 2);
h_quad_so   = plot(x_year, y_so_quad,   'c--', 'LineWidth', 2);

xlim([1960, 2024]); xticks(1960:10:2020);
ylim([min(y_vals)-0.5, max(y_vals)+0.5]); 
xlabel('Time (Year)', 'FontSize', 11, 'FontWeight', 'bold', 'FontName', 'Times New Roman');
ylabel('Temp Anomaly (°C)', 'FontSize', 11, 'FontName', 'Times New Roman');
title('(b) Surface Temperature Quadratic Fits (1960–2022)', 'FontSize', 12, 'FontWeight', 'bold', 'FontName', 'Times New Roman', 'Units', 'normalized', 'Position', [0.5, 1.02, 0]);

fmt_tex = @(x) sprintf('%s \\times 10^{%d}', extractBefore(sprintf('%.2e', x), 'e'), str2double(extractAfter(sprintf('%.2e', x), 'e')));
lgnd_b = legend([h_quad_glob, h_quad_arc, h_quad_so], ...
    ['Global (a = ', fmt_tex(p_glob_quad(1)), ')'], ...
    ['Arctic (a = ', fmt_tex(p_arc_quad(1)), ')'], ...
    ['S.Ocean (a = ', fmt_tex(p_so_quad(1)), ')']);
set(lgnd_b, 'Interpreter', 'tex', 'Location', 'NorthWest', 'FontSize', 10, 'Box', 'off');

set(findobj(gcf,'type','axes'), 'FontSize', 12, 'FontName', 'Times New Roman');