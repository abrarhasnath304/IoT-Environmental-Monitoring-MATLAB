clc;
clear;
close all;

% Sampling frequency
Fs = 1000;

% Time vector
t = 0:1/Fs:1-1/Fs;

% Signal containing two frequencies
x = sin(2*pi*50*t) + sin(2*pi*120*t);

% FFT calculation
N = length(x);
Y = fft(x);

% Single-sided amplitude spectrum
f = (0:N/2)*Fs/N;
A = abs(Y/N);
A = A(1:N/2+1);
A(2:end-1) = 2*A(2:end-1);

% Time domain
subplot(2,1,1);
plot(t,x);
xlim([0 0.1]);
title('Time Domain Signal');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;

% Frequency domain
subplot(2,1,2);
plot(f,A);
title('Frequency Domain Signal');
xlabel('Frequency (Hz)');
ylabel('Amplitude');
grid on;
