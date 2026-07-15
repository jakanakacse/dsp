Fs_high = 10000;
t = 0:1/Fs_high:1;

x = sin(2*pi*50*t) + 0.8 * sin(2*pi*2200*t);

decimation_factor = Fs_high / 1000;

x_aliased = x(1:decimation_factor:end);

cutoff = 400;
Wn = cutoff / (Fs_high/2);
b = fir1(60, Wn, 'low');
x_filtered = filter(b, 1, x);
x_clean = x_filtered(1:decimation_factor:end);

Fs_low = 1000;
n_fft = 1024;
f_axis = (0:n_fft/2-1) * (Fs_low / n_fft);

X_aliased_fft = abs(fft(x_aliased, n_fft));
X_clean_fft = abs(fft(x_clean, n_fft));

subplot(2,1,1)
plot(f_axis, X_aliased_fft(1:n_fft/2), 'r', 'LineWidth', 1.5)
title('Spectrum with Aliasing (No anti-aliasing filter - 2200 Hz folds to 200 Hz)')
xlabel('Frequency (Hz)')
ylabel('Magnitude')
grid on

subplot(2,1,2)
plot(f_axis, X_clean_fft(1:n_fft/2), 'b', 'LineWidth', 1.5)
title('Spectrum with Anti-Aliasing Filter Applied (2200 Hz component attenuated)')
xlabel('Frequency (Hz)')
ylabel('Magnitude')
grid on
