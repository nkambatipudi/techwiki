
%% FIR vs IIR Filter Comparison

clear;
clc;
close all;

% 1. Define common filter specifications
Fs = 1000;          % Sampling frequency (Hz)
Fpass = 150;        % Passband edge (Hz)
Fstop = 300;        % Stopband edge (Hz)
Ap = 1;             % Maximum passband ripple (dB)
Ast = 60;           % Minimum stopband attenuation (dB)

% 2. Design FIR filter using equiripple method
firFilt = designfilt('lowpassfir', ...
    'PassbandFrequency', Fpass, ...
    'StopbandFrequency', Fstop, ...
    'PassbandRipple', Ap, ...
    'StopbandAttenuation', Ast, ...
    'SampleRate', Fs, ...
    'DesignMethod', 'equiripple');

% 3. Design IIR filter using elliptic method
iirFilt = designfilt('lowpassiir', ...
    'PassbandFrequency', Fpass, ...
    'StopbandFrequency', Fstop, ...
    'PassbandRipple', Ap, ...
    'StopbandAttenuation', Ast, ...
    'SampleRate', Fs, ...
    'DesignMethod', 'ellip');

% 4. Display filter orders
fprintf('FIR Filter Order: %d\n', filtord(firFilt));
fprintf('IIR Filter Order: %d\n', filtord(iirFilt));

% 5. Compare magnitude responses
[Hfir, f] = freqz(firFilt, 4096, Fs);
[Hiir, ~] = freqz(iirFilt, 4096, Fs);

figure;
plot(f, 20*log10(max(abs(Hfir), 1e-10)), 'b', ...
    'LineWidth', 1.5);
hold on;
plot(f, 20*log10(max(abs(Hiir), 1e-10)), 'r', ...
    'LineWidth', 1.5);

xlabel('Frequency (Hz)');
ylabel('Magnitude (dB)');
title('FIR vs IIR Lowpass Filter Magnitude Response');
legend('FIR Filter', 'IIR Filter');
grid on;
xlim([0 Fs/2]);

% 6. Compare group delays
[gdFIR, fGD] = grpdelay(firFilt, 4096, Fs);
[gdIIR, ~] = grpdelay(iirFilt, 4096, Fs);

figure;
plot(fGD, gdFIR, 'b', 'LineWidth', 1.5);
hold on;
plot(fGD, gdIIR, 'r', 'LineWidth', 1.5);

xlabel('Frequency (Hz)');
ylabel('Group Delay (Samples)');
title('FIR vs IIR Group Delay');
legend('FIR Filter', 'IIR Filter');
grid on;
xlim([0 Fs/2]);
