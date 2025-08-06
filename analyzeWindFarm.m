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



function [ c1, c2, c3, c4, c5 ] = analyzeWindFarm(filenameWind, ...
    filenameWave, filenameBuoy, windSpeedMin, windSpeedMax, ...
    waveHeightMax, waveHeightRisk, deckHeight)
% Function to complete Task 1. Evaluates the 5 constraints on the location of a
% wind farm.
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
%         waveHeightMax: for constraints 2 & 3 -- maximum wave height (m)
%        waveHeightRisk: for constraint 3 -- maximum wave height risk (%)
%            deckHeight: for constraint 4 -- height of the deck that supports 
%                        the turbine base (m)
%
%   return values:
%                    c1: boolean values corresponding to whether the wind 
%                        farm location passes constraint #1
%                    c2: boolean values corresponding to whether the wind 
%                        farm location passes constraint #2
%                    c3: boolean values corresponding to whether the wind 
%                        farm location passes constraint #3
%                    c4: boolean values corresponding to whether the wind 
%                        farm location passes constraint #4
%                    c5: boolean values corresponding to whether the wind 
%                        farm location passes constraint #5

%% YOUR CODE HERE

%Read the values from the csv files into variables representing tables.
avgWindSpeed = readmatrix(filenameWind);
avgWaveHeight = readmatrix(filenameWave);
buoyData = readmatrix(filenameBuoy);


%Save the indices of the latitude and longitude into lat and long.
lat = buoyData(2,2);
long = buoyData(2,3);

%constraint1 has two conditions and uses values from the wind speed.
c1 = avgWindSpeed(lat,long)>=windSpeedMin & avgWindSpeed(lat,long)<=windSpeedMax;

%constraint2 compares the wave height at this location to the allowed
%maximum.
c2 = avgWaveHeight(lat,long) < waveHeightMax;



validHeights = buoyData(6:end,2);
heights = sum(validHeights<waveHeightMax,'all');
%In constraint3 the height risk should be in decimal form.
c3 = (heights./height(validHeights)) > (waveHeightRisk./100);

%Values for the Rogue Waves and constraint4
rogueWaves = 2.* buoyData(6:end,2);
c4 = all(rogueWaves < deckHeight);

%constraint5
c5 = (std(buoyData(6:end,2))) < (0.05.*avgWaveHeight(lat,long));



end

