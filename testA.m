% Example for “web reading” a CSV file, but by breaking up the address 
% into separate components so that you can make a loop that scans different 
% stations, not just one.

% Normally, we would just do this once on a particular data set: 
% e.g. Read the water gauge data at BC station 07EC003:  
% gauge_data = webread('https://dd.weather.gc.ca/hydrometric/csv/BC/daily/BC_07EC003_daily_hydrometric.csv') 

base_url = 'dd.weather.gc.ca/hydrometric/csv/' 
province = 'ON'; 
frequency = 'daily'; 
file_type = 'csv'; 
station_id = '02DD016';  % Station list is here: https://bit.ly/2qS3dJf 

% use the string concatenation function to combine the different strings 
my_url = strcat('https://', base_url, province, '/', frequency, '/', province, '_', station_id, '_', frequency, '_hydrometric.', file_type)

gauge_data = webread(my_url);                       % all the data
depth_data = gauge_data.WaterLevel_NiveauD_eau_m_;  % just the depth values
depth_data(find(isnan(depth_data)))=[]

% note the use of the three periods (...) above.   
% They tell Matlab that the command continues on the next line.

% examine the gauge data variable in matlab. The data 
% is arranged in columns, with variable names at the top  
% of each column.  The depth data can be called up using the "." that  
% represents data in a structure. That column is called 
% WaterLevel_NiveauD_eau_m_ 
% Here is an example of putting % that data into the plot function:

% calculate avg & standard deviation 
avg_y_scalar = mean(depth_data); 
avg_y_vector = avg_y_scalar * ones(1,length(depth_data));
std_y = std(depth_data);

% data + 1 std deviation (above) 
y_avg_plus = avg_y_vector + std_y;      
% data - 1 std deviation (below) 
y_avg_minus = avg_y_vector - std_y;

% create plot
figure(4)

% plot the data and average
x = 1:1:length(depth_data);
plot(x,depth_data,'b-',x,avg_y_vector);

patch([1:1:length(depth_data) length(depth_data):-1:1], [y_avg_plus y_avg_minus], 'b', 'facealpha',0.05,... % fill colour      
    'edgecolor','r', 'edgealpha',0.05) % edge colour 
% Legend, Title, axis labels. 
legend('original data', 'average values', 'standard deviation') 
title('Data (avg & std dev)') 
xlabel('Sample Number [no units]'); 
ylabel('Magnitude [units: Quanta]');


% plot(depth_data);  
% title("Water Level vs. sample num."); ylabel("[m]"); xlabel("Sample num.");