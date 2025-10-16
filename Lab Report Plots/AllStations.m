% Breaking up the address into seperate components 
base_url = 'dd.weather.gc.ca/hydrometric/csv/'; 
province = 'ON'; 
frequency = 'daily'; 
file_type = 'csv';
station_id = ["02HC030", "02HC028", "02HC025", "02HC024"];  % Station list is here: https://bit.ly/2qS3dJf
station_name = ["ETOBICOKE CREEK BELOW QUEEN ELIZABETH HIGHWAY", "LITTLE ROUGE CREEK NEAR LOCUST HILL", "HUMBER RIVER AT ELDER MILLS", "DON RIVER AT TODMORDEN"]

% k will be used to increment and subplot the graphs
k = 1

for i = 1:4
    % Using the string concatenation function to combine the different strings
    my_url = strcat('https://' , base_url, province, '/', frequency, '/', province, '_', station_id(i), '_', frequency, '_hydrometric.', file_type)
    
    % Using webread() to get the data found at the URL
    gauge_data = webread(my_url);
    % Extracting the daily water depth
    depth_data = gauge_data.WaterLevel_NiveauD_eau_m_;
    % Removing bad data (NaN values) from the depth_data
    depth_data(find(isnan(depth_data)))=[]
    
    % Calculating average & standard deviation 
    avg_y_scalar = mean(depth_data); 
    avg_y_vector = avg_y_scalar * ones(1,length(depth_data));
    std_y = std(depth_data);

    % Data + 1 std deviation (above) 
    y_avg_plus = avg_y_vector + std_y;      
    % Data - 1 std deviation (below) 
    y_avg_minus = avg_y_vector - std_y;

    % Creating plot
    figure(4)
    % Defining x-axis to plot the data and average
    x = 1:1:length(depth_data);
    
    while k < 5
        subplot(2,2,k)
        % plot the data and average plot(x,y,'b->',x,avg_y_vector);
        plot(x,depth_data,'b-',x,avg_y_vector);
        patch([1:1:length(depth_data) length(depth_data):-1:1], [y_avg_plus y_avg_minus], 'b', 'facealpha',0.05,... % fill colour      
        'edgecolor','r', 'edgealpha',0.05) % edge colour

        % Legend, Title, axis labels. 
        legend('original data', 'average values', 'standard deviation')
        title(strcat("Daily water level at ", station_name(k), " | ", "ID: ", station_id(i))); ylabel("Water level [m]"); xlabel("Historical Daily Water Level [Day]");
        
        % Incrementing k for the next graph to subplot
        k = k + 1
        
        break
    end
end