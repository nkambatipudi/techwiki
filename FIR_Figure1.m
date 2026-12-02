% =========================================================================
% FIR Lowpass Filter Implementation using the Window Method
% =========================================================================

Fs = 1000;          % Sampling frequency (Hz)
Fc = 150;           % Cutoff frequency (Hz)
order = 50;         % Filter order (Number of taps = order + 1 = 51)
Wn = Fc / (Fs / 2);

% 3. Calculate Filter Coefficients (Taps) using the Hamming Window
b = fir1(order, Wn, 'low', hamming(order + 1));
fprintf('Number of filter taps: %d\n', length(b));

figure;
freqz(b, 1, 1024, Fs);
title(sprintf('FIR Lowpass Filter Response (Order = %d, Cutoff = %d Hz)', order, Fc));
grid on;

t = 0:1/Fs:1-1/Fs; 
clean_signal = sin(2*pi*50*t);
noise = 0.5 * sin(2*pi*300*t);
noisy_signal = clean_signal + noise;

filtered_signal = filter(b, 1, noisy_signal);

figure;
subplot(2,1,1);
plot(t, noisy_signal, 'r');
title('Noisy Input Signal (50 Hz Sine + 300 Hz Noise)');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;

subplot(2,1,2);
plot(t, filtered_signal, 'b', 'LineWidth', 1.5);
title('Filtered Output Signal (Lowpass Filtered at 150 Hz)');
xlabel('Time (s)');
ylabel('Amplitude');
grid on;