clc;
clear;
close all;

rng(1);

% Sampling interval: 5 minutes
t = (0:5:1435)/60;

% Generate environmental signals
temp = 28 + 6*sin(2*pi*(t-8)/24);
hum = 65 - 15*sin(2*pi*(t-8)/24);

% Add random measurement noise
temperature = temp + randn(size(t));
humidity = hum + 2*randn(size(t));

% Moving average filtering
filteredTemp = movmean(temperature,12);
filteredHum = movmean(humidity,12);

% Temperature analysis
subplot(2,1,1);

plot(t,temperature,'r');
hold on;
plot(t,filteredTemp,'b','LineWidth',2);
yline(35,'--k','Threshold');

title('24 Hour Temperature Analysis');
xlabel('Time (Hours)');
ylabel('Temperature (C)');
legend('Raw','Filtered','Threshold');
grid on;
xlim([0 24]);

% Humidity analysis
subplot(2,1,2);

plot(t,humidity,'r');
hold on;
plot(t,filteredHum,'b','LineWidth',2);
yline(75,'--k','Threshold');

title('24 Hour Humidity Analysis');
xlabel('Time (Hours)');
ylabel('Humidity (%)');
legend('Raw','Filtered','Threshold');
grid on;
xlim([0 24]);

% Statistical analysis
fprintf('Average Temperature: %.2f C\n',mean(temperature));
fprintf('Maximum Temperature: %.2f C\n',max(temperature));
fprintf('Minimum Temperature: %.2f C\n',min(temperature));

fprintf('Average Humidity: %.2f %%\n',mean(humidity));
fprintf('Maximum Humidity: %.2f %%\n',max(humidity));
fprintf('Minimum Humidity: %.2f %%\n',min(humidity));

% Alert detection
alert = temperature > 35 | humidity > 75;

fprintf('Total Alerts: %d\n',sum(alert));

% Save data to CSV
T = table(t',temperature',humidity', ...
    filteredTemp',filteredHum',alert', ...
    'VariableNames',{'Time','Temperature', ...
    'Humidity','FilteredTemp','FilteredHum','Alert'});

writetable(T,'Environmental_Data.csv');

disp('Data saved successfully');
