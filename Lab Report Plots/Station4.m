% Breaking up the address into seperate components
base_url = 'dd.weather.gc.ca/hydrometric/csv/' 
province = 'ON'; 
frequency = 'daily'; 
file_type = 'csv'; 
station_id = '02HC024';  % Station list is here: https://bit.ly/2qS3dJf
station_name = ["DON RIVER AT TODMORDEN"]

% Using the string concatenation function to combine the different strings 
my_url = strcat('https://', base_url, province, '/', frequency, '/', province, '_', station_id, '_', frequency, '_hydrometric.', file_type)

% Using webread() to get the data found at the URL 
gauge_data = webread(my_url);
% Extracting the daily water depth
depth_data = gauge_data.WaterLevel_NiveauD_eau_m_;
% Removing bad data (NaN values) from the depth_data
depth_data(find(isnan(depth_data)))=[]

% Plotting the graph
plot(depth_data);
title(strcat("Daily water level at ", station_name, " | ", "ID: ", station_id)); ylabel("Water level [m]"); xlabel("Historical Daily Water Level [Day]");