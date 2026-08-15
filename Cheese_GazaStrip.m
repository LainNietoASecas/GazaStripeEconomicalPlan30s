% ============================================================
% GAZA STRIP - CONCEPTUAL LAND USE / MASTER PLAN
%
% Total area: 365 km^2
% Data center area: 7 km^2 = 7,000,000 m^2
% Housing + hotels: designed for 500,000 persons
%
% FIGURE 1: Land-use pie chart
% FIGURE 2: Geometrical conceptual map
%
% IMPORTANT:
% This is a conceptual engineering model, NOT a geographic
% or cadastral map.
% ============================================================

%clear;
%clc;
%close all;

%% ============================================================
% 1. TOTAL AREA
% =============================================================

Gaza_area_km2 = 365;

% ------------------------------------------------------------
% Conceptual land allocation
% ------------------------------------------------------------

zone_names = {
    'Data centers'
    'Housing + hotels'
    'Agriculture'
    'Industry + logistics'
    'Energy'
    'Transport'
    'Green / open space'
};

zone_area = [
     7
    80
   100
    35
    30
    25
    88
];

% Check total
if abs(sum(zone_area) - Gaza_area_km2) > 1e-6
    error('Land-use areas do not sum to 365 km^2');
endif

zone_percentage = 100 * zone_area / Gaza_area_km2;

%% ============================================================
% 2. PRINT SUMMARY
% =============================================================

printf('\n');
printf('====================================================\n');
printf('        GAZA CONCEPTUAL LAND USE MODEL\n');
printf('====================================================\n');

printf('Total Gaza area: %.1f km^2\n', Gaza_area_km2);
printf('Data centers: %.1f km^2 = %.1f million m^2\n', ...
       zone_area(1), zone_area(1));

printf('\n');

printf('%-25s %12s %12s\n', ...
       'ZONE', 'km^2', 'PERCENT');

printf('----------------------------------------------------\n');

for i = 1:length(zone_names)
    printf('%-25s %12.1f %11.2f %%\n', ...
           zone_names{i}, ...
           zone_area(i), ...
           zone_percentage(i));
end

printf('----------------------------------------------------\n');

printf('%-25s %12.1f %11.2f %%\n', ...
       'TOTAL', sum(zone_area), sum(zone_percentage));

%% ============================================================
% 3. POPULATION / HOUSING CALCULATION
% =============================================================

population = 500000;

housing_hotel_area_km2 = zone_area(2);

population_density = population / housing_hotel_area_km2;

printf('\n');
printf('POPULATION MODEL\n');
printf('Population:                 %d persons\n', population);
printf('Housing + hotel zone:       %.1f km^2\n', ...
       housing_hotel_area_km2);
printf('Gross density:              %.0f persons/km^2\n', ...
       population_density);

% Convert housing area to m2
housing_hotel_m2 = housing_hotel_area_km2 * 1e6;

m2_per_person = housing_hotel_m2 / population;

printf('Gross land per person:      %.1f m^2/person\n', ...
       m2_per_person);

%% ============================================================
% 4. DATA CENTER CALCULATION
% =============================================================

data_center_m2 = zone_area(1) * 1e6;

printf('\n');
printf('DATA CENTER\n');
printf('Data center area:           %.1f million m^2\n', ...
       zone_area(1));
printf('Data center area:           %.0f m^2\n', ...
       data_center_m2);
printf('Percentage of Gaza:        %.2f %%\n', ...
       zone_percentage(1));

%% ============================================================
% FIGURE 1
% PIE / CHEESE DIAGRAM
% =============================================================

figure;

pie(zone_area);

title('Gaza Strip - Conceptual Land Allocation');

legend(zone_names, ...
       'location', 'eastoutside');

%% ============================================================
% FIGURE 2
% GEOMETRICAL GAZA MASTER PLAN
%
% Approximate Gaza geometry:
% Length ~ 45 km
% Width  ~ 8 km average
%
% The drawing is schematic rather than geographic.
% =============================================================

figure;
clf;
hold on;

% ------------------------------------------------------------
% Approximate Gaza boundary
% ------------------------------------------------------------

L = 45;             % km, north-south length
W = 8.1;            % km, representative width

% Polygon coordinates
x_boundary = [
     0
     2
     5
    10
    15
    20
    25
    30
    35
    40
    45
    45
    40
    35
    30
    25
    20
    15
    10
     5
     0
];

y_boundary = [
    3.8
    4.2
    4.1
    4.4
    4.2
    4.3
    4.1
    4.0
    3.9
    3.7
    3.5
    0.0
    0.2
    0.1
    0.0
    0.1
    0.0
    0.1
    0.0
    0.2
    3.8
];

% This polygon is schematic only.
plot(x_boundary, y_boundary, 'k-', 'linewidth', 2);

%% ============================================================
% 5. DEFINE ZONES
% =============================================================

% ------------------------------------------------------------
% Northern Gaza / Gaza City
% ------------------------------------------------------------

% Urban / hotel / commercial
rectangle( ...
    'Position', [2.0, 2.3, 8.5, 1.4], ...
    'FaceColor', [0.75 0.75 0.75]);

text(6.2, 3.0, ...
     'Gaza City\nHousing + Hotels', ...
     'horizontalalignment', 'center');

% Data center zone
rectangle( ...
    'Position', [11.5, 2.3, 4.5, 1.4], ...
    'FaceColor', [0.60 0.60 0.85]);

text(13.75, 3.0, ...
     'DATA\nCENTERS', ...
     'horizontalalignment', 'center');

% ------------------------------------------------------------
% Central Gaza
% ------------------------------------------------------------

% Agriculture
rectangle( ...
    'Position', [17.0, 0.5, 12.0, 3.0], ...
    'FaceColor', [0.75 0.85 0.75]);

text(23.0, 2.0, ...
     'AGRICULTURE\n+ GREENHOUSES', ...
     'horizontalalignment', 'center');

% Industry
rectangle( ...
    'Position', [30.0, 2.1, 6.0, 1.3], ...
    'FaceColor', [0.80 0.70 0.60]);

text(33.0, 2.75, ...
     'INDUSTRY\n+ LOGISTICS', ...
     'horizontalalignment', 'center');

% ------------------------------------------------------------
% Southern Gaza / Rafah
% ------------------------------------------------------------

% Housing / New Rafah
rectangle( ...
    'Position', [36.5, 2.0, 5.5, 1.5], ...
    'FaceColor', [0.75 0.75 0.75]);

text(39.25, 2.75, ...
     'NEW RAFAH\nHOUSING', ...
     'horizontalalignment', 'center');

% Energy zone
rectangle( ...
    'Position', [16.0, 0.2, 8.0, 0.6], ...
    'FaceColor', [0.90 0.80 0.40]);

text(20.0, 0.5, ...
     'ENERGY', ...
     'horizontalalignment', 'center');

% ------------------------------------------------------------
% Transport corridor
% ------------------------------------------------------------

plot([1 44], [1.05 1.05], 'k--', 'linewidth', 2);

text(23, 1.15, ...
     'MAIN TRANSPORT / LOGISTICS CORRIDOR', ...
     'horizontalalignment', 'center');

%% ============================================================
% 6. COASTAL TOURISM STRIP
% =============================================================

% Mediterranean coast approximately represented by upper edge
plot([0 45], [4.0 3.5], 'b-', 'linewidth', 3);

text(22, 4.05, ...
     'MEDITERRANEAN SEA / COASTAL TOURISM', ...
     'horizontalalignment', 'center');

%% ============================================================
% 7. PORT
% =============================================================

plot(3.0, 3.9, 'ks', 'markersize', 10, ...
     'markerfacecolor', 'k');

text(3.0, 4.15, ...
     'PORT', ...
     'horizontalalignment', 'center');

%% ============================================================
% 8. AIRPORT
% =============================================================

plot([39 43], [0.9 0.9], 'k-', 'linewidth', 5);

text(41, 0.65, ...
     'AIRPORT', ...
     'horizontalalignment', 'center');

%% ============================================================
% 9. BOUNDARY / AXES
% =============================================================

xlabel('North-South distance (km)');
ylabel('West-East distance (km)');

title('Gaza Strip - Conceptual Geometrical Master Plan');

axis equal;
xlim([-1 46]);
ylim([-0.5 5.0]);

grid on;
box on;

hold off;

%% ============================================================
% 10. EXPORT FIGURES
% =============================================================

print(1, 'Gaza_land_use_pie.png', '-dpng', '-r300');
print(2, 'Gaza_geometrical_masterplan.png', '-dpng', '-r300');

printf('\n');
printf('Figures exported:\n');
printf('  Gaza_land_use_pie.png\n');
printf('  Gaza_geometrical_masterplan.png\n');
printf('\n');

%clear;
%clc;
%close all;

% Gaza Strip
total_area = 365; % km^2

% Zones
zones = {
    'Data centers'
    'Housing + hotels'
    'Agriculture'
    'Industry + logistics'
    'Energy'
    'Transport'
    'Green / open space'
};

area = [
     7
    80
   100
    35
    30
    25
    88
];

percentage = 100 * area / total_area;

% ------------------------------------------------------------
% Figure
% ------------------------------------------------------------

figure;
clf;

pie(area);

title('Gaza Strip - Conceptual Land Allocation');

legend(zones, ...
       'location', 'eastoutside');

% ------------------------------------------------------------
% Print table
% ------------------------------------------------------------

printf('\n');
printf('==============================================\n');
printf(' GAZA STRIP - LAND ALLOCATION\n');
printf('==============================================\n');

printf('%-25s %12s %12s\n', ...
       'ZONE', 'km^2', '% AREA');

printf('----------------------------------------------\n');

for i = 1:length(zones)
    printf('%-25s %12.1f %11.2f%%\n', ...
           zones{i}, area(i), percentage(i));
end

printf('----------------------------------------------\n');

printf('%-25s %12.1f %11.2f%%\n', ...
       'TOTAL', sum(area), sum(percentage));

% ------------------------------------------------------------
% Save figure
% ------------------------------------------------------------

print('Gaza_land_use_pie.png', '-dpng', '-r300');
saveas(figure(4),'GazaStripeGeometry.png');
saveas(figure(5),'GazaStripeSurfaceDivision.png');
