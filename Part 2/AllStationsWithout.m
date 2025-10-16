% Example for “web reading” a CSV file, but by breaking up the address 
% into separate components so that you can make a loop that scans different 
% stations, not just one.

% Normally, we would just do this once on a particular data set: 
% e.g. Read the water gauge data at BC station 07EC003:  
% gauge_data = webread('https://dd.weather.gc.ca/hydrometric/csv/BC/daily/BC_07EC003_daily_hydrometric.csv') 

 
base_url = 'dd.weather.gc.ca/hydrometric/csv/'; 
province = 'ON'; 
frequency = 'daily'; 
file_type = 'csv';
station_id = ["02HC030", "02HC028", "02HC025", "02HC024"];  % Station list is here: https://bit.ly/2qS3dJf
station_name = ["ETOBICOKE CREEK BELOW QUEEN ELIZABETH HIGHWAY", "LITTLE ROUGE CREEK NEAR LOCUST HILL", "HUMBER RIVER AT ELDER MILLS", "DON RIVER AT TODMORDEN"]
k = 1
for i = 1:4
    my_url = strcat('https://' , base_url, province, '/', frequency, '/', province, '_', station_id(i), '_', frequency, '_hydrometric.', file_type)
    gauge_data = webread(my_url);
    depth_data = gauge_data.WaterLevel_NiveauD_eau_m_;  % just the depth values
    depth_data(find(isnan(depth_data)))=[]
    while k < 5
        subplot(2,2,k)
        plot(depth_data);  
        title(strcat("Daily water level at ", station_name(k), " ", "ID: ", station_id(i))); ylabel("Water level [m]"); xlabel("Historical Daily Water Level [Day]");
        k = k + 1
        break
    end
end