Fs = 1000;
t = 0:1/Fs:1;
clean = sin(2*pi*5*t);

rng(42);
noise = 0.5 * randn(size(clean));
noisy = clean + noise;

[b, a] = butter(4, 15/(Fs/2), 'low');
filtered = filter(b, a, noisy);

power_clean = sum(clean.^2);
power_noise_in = sum((noisy - clean).^2);
power_noise_out = sum((filtered - clean).^2);

snr_in = 10 * log10(power_clean / power_noise_in);
snr_out = 10 * log10(power_clean / power_noise_out);

subplot(3,1,1)
plot(t, clean, 'g', 'LineWidth', 1.5)
title('Clean Original Signal')
xlabel('Time (s)')
ylabel('Amplitude (V)')
grid on

subplot(3,1,2)
plot(t, noisy, 'r')
title(sprintf('Noisy Signal (Input SNR = %.2f dB)', snr_in))
xlabel('Time (s)')
ylabel('Amplitude (V)')
grid on

subplot(3,1,3)
plot(t, filtered, 'b', 'LineWidth', 1.5)
title(sprintf('Filtered Signal (Output SNR = %.2f dB)', snr_out))
xlabel('Time (s)')
ylabel('Amplitude (V)')
grid on

fprintf('Input SNR: %.2f dB\n', snr_in);
fprintf('Output SNR: %.2f dB\n', snr_out);
fprintf('SNR Improvement: %.2f dB\n', snr_out - snr_in);
