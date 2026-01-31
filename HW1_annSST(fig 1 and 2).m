%% =========================================================================
% OCES 7008 HW #1 by Tongyang LI (M-C5-5362-1)
% Figure 1 and 2: Analysis using Surface Temperature (Ts+dSST)

%% =========================================================================
%  PART 1: Load Data
% =========================================================================
name2 = 'aravg.ann.ocean.60N.90N.v5.0.0.202212.asc';
name1 = 'aravg.ann.ocean.90S.90N.v5.0.0.202212.asc';
name3 = 'aravg.ann.ocean.90S.60S.v5.0.0.202212.asc';

sst_glob = readmatrix(name1, 'FileType', 'text');
sst_arc  = readmatrix(name2, 'FileType', 'text');
sst_so   = readmatrix(name3, 'FileType', 'text');

%% =========================================================================
%  PART 2: Calculations
% =========================================================================

% Linear Regression: 1960-1990 & 1991-2022
% 定义分割点
id1 = find(sst_glob(:,1) == 1960);
id2 = find(sst_glob(:,1) == 1990);

% use X\y to do regress
calc_linear = @(y) [ones(length(y),1) (1:length(y))'] \ y; 

% Global
a_glob1 = calc_linear(sst_glob(id1:id2, 2));       % 1960-1990
a_glob2 = calc_linear(sst_glob(id2+1:end, 2));     % 1991-2022
% Arctic
a_arc1  = calc_linear(sst_arc(id1:id2, 2));
a_arc2  = calc_linear(sst_arc(id2+1:end, 2));
% Southern Ocean
a_so1   = calc_linear(sst_so(id1:id2, 2));
a_so2   = calc_linear(sst_so(id2+1:end, 2));

% obtian data in 1960-2022 
idx_all = find(sst_glob(:,1) >= 1960 & sst_glob(:,1) <= 2022);
x_year  = sst_glob(idx_all, 1); 

% quadratic coefficient [a, b, c]
p_glob_quad = polyfit(x_year, sst_glob(idx_all, 2), 2);
p_arc_quad  = polyfit(x_year, sst_arc(idx_all, 2), 2);
p_so_quad   = polyfit(x_year, sst_so(idx_all, 2), 2);

% Y
y_glob_quad = polyval(p_glob_quad, x_year);
y_arc_quad  = polyval(p_arc_quad, x_year);
y_so_quad   = polyval(p_so_quad, x_year);

%===================plot Obs (Figure 1)===========
figure('Color', 'w'); % 白底
hold on;
grid on;

h1 = plot(sst_glob(:,1), sst_glob(:,2), 'k.-', 'LineWidth', 1.2); % global
h2 = plot(sst_arc(:,1),  sst_arc(:,2),  'r.-', 'LineWidth', 1.2); % Arctic
h3 = plot(sst_so(:,1),   sst_so(:,2),   'b.-', 'LineWidth', 1.2); % S. Ocean

xlim([1880, 2022]);        
xticks(1880:10:2022);       

xtickangle(0);             
ylim([-2, 2]);         
yticks(-2:0.5:2);      

xlabel('Time (Year)', 'FontSize', 12, 'FontWeight', 'bold', 'FontName', 'Times New Roman');
ylabel('SST Anomaly (°C)', 'FontSize', 12,  'FontName', 'Times New Roman');

title('Long-term Surface Temperature Anomalies (1880-2022)', ...
      'FontSize', 14, 'FontWeight', 'bold', 'FontName', 'Times New Roman');

lgnd = legend([h1, h2, h3], ...
    'Global', ...
    'Arctic (64^{\circ}N - 90^{\circ}N)', ...     
    'Southern Ocean (90^{\circ}S - 64^{\circ}S)'); 

set(lgnd, 'Location', 'NorthWest');
set(lgnd, 'Box', 'on');
set(lgnd, 'FontSize', 10, 'FontName', 'Times New Roman');
set(gca, 'FontSize', 12, 'FontName', 'Times New Roman', 'LineWidth', 1);

%% =========================================================================
%  PART 3: Plotting Subplots
% =========================================================================

figure('Color', 'w', 'Position', [100, 100, 800, 900]); 

% =========================================================================
% Subplot (a):Linear Regression Analysis
% =========================================================================
subplot(2, 1, 1); 
hold on; grid on; box on;

% 1. Raw Data
h1 = plot(sst_glob(:,1), sst_glob(:,2), 'k.-', 'LineWidth', 1.0); % Global
h2 = plot(sst_arc(:,1),  sst_arc(:,2),  'r.-', 'LineWidth', 1.0); % Arctic
h3 = plot(sst_so(:,1),   sst_so(:,2),   'b.-', 'LineWidth', 1.0); % SO

% 2. Linear Trends
get_line_y = @(a, len) a(1) + a(2) * (1:len)'; 

time1 = sst_glob(id1:id2, 1);
time2 = sst_glob(id2+1:end, 1);

% Global Lines
h4 = plot(time1, get_line_y(a_glob1, length(time1)), 'k--', 'LineWidth', 1.5);
h5 = plot(time2, get_line_y(a_glob2, length(time2)), 'k--', 'LineWidth', 1.5);
% Arctic Lines
h6 = plot(time1, get_line_y(a_arc1, length(time1)), 'r--', 'LineWidth', 1.5);
h7 = plot(time2, get_line_y(a_arc2, length(time2)), 'r--', 'LineWidth', 1.5);
% SO Lines
h8 = plot(time1, get_line_y(a_so1, length(time1)), 'b--', 'LineWidth', 1.5);
h9 = plot(time2, get_line_y(a_so2, length(time2)), 'b--', 'LineWidth', 1.5);

xline(1990.5, ':', 'Color', [0.5 0.5 0.5], 'LineWidth', 1.2);
xlim([1960, 2024]); xticks(1960:10:2020);
ylim([-1.5, 2.5]);  yticks(-1.5:0.5:2.5);
ylabel('SST Anomaly (°C)', 'FontSize', 11, 'FontName', 'Times New Roman');
title('(a) SST Linear Trends (1960–1990 vs. 1991–2022)', 'FontSize', 12, 'FontWeight', 'bold', 'FontName', 'Times New Roman', 'Units', 'normalized', 'Position', [0.5, 1.02, 0]);

% add legend
lgnd_a = legend([h1, h2, h3, h4, h5, h6, h7, h8, h9], ...
    'Global Data', 'Arctic Data', 'S. Ocean Data', ...
    ['G 1960-1990: ', num2str(a_glob1(2), '%.2f'), ' /yr'], ['G 1991-2022: ', num2str(a_glob2(2), '%.2f'), ' /yr'], ...
    ['A 1960-1990: ', num2str(a_arc1(2), '%.2f'), ' /yr'],  ['A 1991-2022: ', num2str(a_arc2(2), '%.2f'), ' /yr'], ...
    ['S 1960-1990: ', num2str(a_so1(2), '%.2f'), ' /yr'],   ['S 1991-2022: ', num2str(a_so2(2), '%.2f'), ' /yr']);
set(lgnd_a, 'Location', 'NorthWest', 'NumColumns', 3, 'FontSize', 8, 'Box', 'off');

% =========================================================================
% Subplot (b): Quadratic Fit Analysis
% =========================================================================
subplot(2, 1, 2);
hold on; grid on; box on;

% 1. Raw Data
h1b = plot(sst_glob(:,1), sst_glob(:,2), 'k', 'LineWidth', 1.0);
h2b = plot(sst_arc(:,1),  sst_arc(:,2),  'r', 'LineWidth', 1.0);
h3b = plot(sst_so(:,1),   sst_so(:,2),   'b', 'LineWidth', 1.0);

% 2.Quadratic Curves
h_quad_glob = plot(x_year, y_glob_quad, 'g--', 'LineWidth', 2);
h_quad_arc  = plot(x_year, y_arc_quad,  'm--', 'LineWidth', 2);
h_quad_so   = plot(x_year, y_so_quad,   'c--', 'LineWidth', 2);

% 3. 
xlim([1960, 2024]); xticks(1960:10:2020);
ylim([-1.5, 2.5]);  yticks(-1.5:0.5:2.5);
xlabel('Time (Year)', 'FontSize', 11, 'FontWeight', 'bold', 'FontName', 'Times New Roman');
ylabel('SST Anomaly (°C)', 'FontSize', 11, 'FontName', 'Times New Roman');
title('(b) SST Quadratic Fits (1960–2022)', 'FontSize', 12, 'FontWeight', 'bold', 'FontName', 'Times New Roman', 'Units', 'normalized', 'Position', [0.5, 1.02, 0]);

% 4. Math Format
fmt_tex = @(x) sprintf('%s \\times 10^{%d}', extractBefore(sprintf('%.2e', x), 'e'), str2double(extractAfter(sprintf('%.2e', x), 'e')));

str_g = ['Global Fit (a = ', fmt_tex(p_glob_quad(1)), ')'];
str_a = ['Arctic Fit (a = ', fmt_tex(p_arc_quad(1)), ')'];
str_s = ['S.Ocean Fit (a = ', fmt_tex(p_so_quad(1)), ')'];

lgnd_b = legend([h1b, h2b, h3b, h_quad_glob, h_quad_arc, h_quad_so], ...
    'Global Data', 'Arctic Data', 'S. Ocean Data', ...
    str_g, str_a, str_s);
set(lgnd_b, 'Interpreter', 'tex', 'Location', 'NorthWest', 'FontSize', 9, 'Box', 'off', 'NumColumns', 2);

set(findobj(gcf,'type','axes'), 'FontSize', 12, 'FontName', 'Times New Roman', 'LineWidth', 1);