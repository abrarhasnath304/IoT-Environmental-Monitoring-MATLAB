clc;
clear;
close all;

channelID = 3623498;
readKey = 'UAOIAMKOLN869DRF';

[data, timestamps] = thingSpeakRead(channelID, ...
    'Fields', [1 2], ...
    'NumPoints', 100, ...
    'ReadKey', readKey);

temperature = data(:,1);
humidity = data(:,2);

disp(data);
figure;

subplot(2,1,1);
plot(timestamps, temperature, 'r-o');
title('Temperature Monitoring');
xlabel('Time');
ylabel('Temperature (C)');
grid on;

subplot(2,1,2);
plot(timestamps, humidity, 'b-o');
title('Humidity Monitoring');
xlabel('Time');
ylabel('Humidity (%)');
grid on;
windowSize = 5;

filteredTemp = movmean(temperature, windowSize);

figure;

plot(timestamps, temperature, 'r');
hold on;

plot(timestamps, filteredTemp, 'b', ...
    'LineWidth', 2);

legend('Raw Signal', 'Filtered Signal');
title('Moving Average Filter');
xlabel('Time');
ylabel('Temperature (C)');
grid on;
fprintf('Average: %.2f C\n', mean(temperature));
fprintf('Maximum: %.2f C\n', max(temperature));
fprintf('Minimum: %.2f C\n', min(temperature));
fprintf('Standard Deviation: %.2f\n', ...
    std(temperature));
