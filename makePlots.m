% Chimdubem Duruji 
% "none"
% 022
% 02/25/25

%------------------------------------------------------
% AUTOGRADER INFO -- IGNORE BUT DO NOT REMOVE 
% test_cases: true
% feedback('all')
% 4d56ac82-3232-4493-bb2f-f76ce9e60751
%------------------------------------------------------


function [  ] = makePlots( filenameWind, filenameWave, filenameBuoy, ...
    windSpeedMin, windSpeedMax, waveHeightMax )

%   Function to complete Task 2. Creates a figure with multiple plots that 
%   summarizes the environmental conditions for a wind farm.  Saves figure as 
%   a .png file.
%
%   parameters: 
%          filenameWind: a string that names the file containing the 
%                        global-model-based average wind speed 
%                        (i.e. 'windSpeedTestCase.csv')
%          filenameWave: a string that names the file containing the 
%                        global-model-based average global wave heights 
%                        (i.e. 'waveHeightTestCase.csv')
%          filenameBuoy: a string that names the file containing the time 
%                        series of wave heights measured by the buoy          
%                        (i.e. 'buoyTestCase.csv')
%          windSpeedMin: for constraint 1 -- minimum wind speed (m/s)
%          windSpeedMax: for constraint 1 -- maximum wind speed (m/s)
%         waveHeightMax: for constraint 2 -- maximum wave height (m)
%
%   return values: none
%
%   notes:
%       Feel free to use different variable names than these if it makes 
%       your code more readable to you.  These are internal to your 
%       function, so it doesn't matter what you call them.

%% Load the data

% Get lat/lon data
lat = csvread('lat.csv');
lon = csvread('lon.csv');

% Read in the rest of the data you need...
avgWindSpeed = readmatrix(filenameWind);
avgWaveHeight = readmatrix(filenameWave);
buoyData = readmatrix(filenameBuoy);




%% Make Plots

% Make the plots...
%Plot1
subplot(3,2,1);
x = lon;
y = lat;
Z = avgWindSpeed;
[X,Y] = meshgrid(x,y);

%Styling the plot
contourf(X,Y,Z,"LineStyle","none");
xlabel('longitude (deg)');
ylabel('latitude (deg)');
colormap(parula);
colorbar
title("Average Wind Speed (m/s) Across Planet","FontWeight","bold");

%Plot 2
subplot(3,2,2);
x=lon;
y=lat;
Z = avgWaveHeight;
[X,Y] = meshgrid(x,y);

%Styling the plot
contourf(X,Y,Z, "LineStyle","none");
colormap(parula);
colorbar
title("Average Wave Height (m) Across Planet","FontWeight","bold");
xlabel('longitude (deg)');
ylabel('latitude (deg)');


%Plot 3
subplot(3,2,3);
c1 = avgWindSpeed>=windSpeedMin & avgWindSpeed<=windSpeedMax;
c2 = avgWaveHeight < waveHeightMax;
x = lon;
y = lat;

%Z meets both conditions
Z = c1&c2;
[X,Y] = meshgrid(x,y);

%Styling the plot
contourf(X,Y,Z, "LineStyle","none");

%Use hold to plot two plots on one graph
hold on

%Use ax so the colormap for previous plots doesn't change
ax = gca;
colormap(ax,flipud(gray));

%Scatter plot
scatter(x(buoyData(2,3)),y(buoyData(2,2)),200,"r","s","LineWidth",3);
hold off
title("Potential Wind Farm Locations", "FontWeight","bold");
xlabel('longitude (deg)');
ylabel('latitude (deg)');

%Plot 4
subplot(3,2,4);
x = buoyData(6:end,2);
histogram(x);

%Styling
title("Wave Heights at Buoy Location","FontWeight","bold");
xlabel('wave height (m)');
ylabel('number of occurrences');
grid on

%Plot 5
subplot(3,2,5:6);
c = buoyData(6:end,1);
a = buoyData(6:end,2);

%b makes a matrix contain only the Height at a particular location with the
%same height(size) as a
b = ones(height(a),1) .* avgWaveHeight(buoyData(2,2),buoyData(2,3));
plot(c, a, c, b);

%Styling
legend('Buoy-measured', 'Global average');
grid on
title("Wave Height Comparison: Global to Local","FontWeight","bold");
xlabel('time (hours)');
ylabel('wave height (m)')

%Saving the image as with a filename
print('environmentalSummary.png','-dpng');
end

