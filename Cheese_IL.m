% ============================================================
% LAND USE SUMMARY - ISRAEL
% Units: km^2 and percentage of total territory
% ============================================================

%clear;
%clc;
%close all;

% ------------------------------------------------------------
% Total territory
% ------------------------------------------------------------
total_area = 22145;       % km^2, approximate area of Israel

% ------------------------------------------------------------
% Land-use data
% ------------------------------------------------------------
categories = {
    'Arable land'
    'Permanent crops'
    'Permanent pasture'
    'Forest'
    'Built-up'
    'Other land'
};

% Approximate percentages from the data discussed
percentage = [
    14.0
    4.0
    7.6
    6.7
    5.0
    62.7
];

% ------------------------------------------------------------
% Calculate area
% ------------------------------------------------------------
area_km2 = total_area .* percentage / 100;

% ------------------------------------------------------------
% Create summary table
% ------------------------------------------------------------
printf('\n============================================\n');
printf('        ISRAEL LAND USE SUMMARY\n');
printf('============================================\n');
printf('Total territory: %.0f km^2\n\n', total_area);

printf('%-25s %12s %15s\n', ...
       'CATEGORY', 'PERCENT (%)', 'AREA (km^2)');
printf('------------------------------------------------------------\n');

for i = 1:length(categories)
    printf('%-25s %12.2f %15.1f\n', ...
           categories{i}, percentage(i), area_km2(i));
end

printf('------------------------------------------------------------\n');
printf('%-25s %12.2f %15.1f\n', ...
       'TOTAL', sum(percentage), sum(area_km2));

% ------------------------------------------------------------
% Agriculture subtotal
% ------------------------------------------------------------
agriculture_pct = percentage(1) + ...
                  percentage(2) + ...
                  percentage(3);

agriculture_area = area_km2(1) + ...
                   area_km2(2) + ...
                   area_km2(3);

printf('\nAGRICULTURE\n');
printf('Percentage: %.2f %%\n', agriculture_pct);
printf('Area:       %.1f km^2\n', agriculture_area);

% ------------------------------------------------------------
% Built + productive land
% ------------------------------------------------------------
productive_pct = percentage(1) + ...
                 percentage(2) + ...
                 percentage(3) + ...
                 percentage(5);

productive_area = area_km2(1) + ...
                  area_km2(2) + ...
                  area_km2(3) + ...
                  area_km2(5);

printf('\nPRODUCTIVE / USED LAND\n');
printf('Percentage: %.2f %%\n', productive_pct);
printf('Area:       %.1f km^2\n', productive_area);

% ------------------------------------------------------------
% Pie chart
% ------------------------------------------------------------
figure;
pie(percentage);
title('Israel - Approximate Land Use');

legend(categories, 'location', 'eastoutside');

% ------------------------------------------------------------
% Bar chart
% ------------------------------------------------------------
figure;
bar(area_km2);
set(gca, 'xtick', 1:length(categories));
set(gca, 'xticklabel', categories);
ylabel('Area (km^2)');
title('Israel - Land Use by Area');
grid on;

% ------------------------------------------------------------
% Export CSV
% ------------------------------------------------------------
fid = fopen('israel_land_use_summary.csv', 'w');

fprintf(fid, 'Category,Percentage,Area_km2\n');

for i = 1:length(categories)
    fprintf(fid, '%s,%.2f,%.2f\n', ...
            categories{i}, percentage(i), area_km2(i));
end

fclose(fid);

printf('\nCSV file created: israel_land_use_summary.csv\n');
