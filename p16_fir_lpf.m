Fs = 1000;
t = 0:1/Fs:1;
clean = sin(2*pi*5*t) + 0.5*sin(2*pi*15*t);
noise = 0.5*randn(size(t));
noisy = clean + noise;

order = 40;
cutoff = 20;
Wn = cutoff / (Fs/2);
b = fir1(order, Wn, 'low');

filtered = filter(b, 1, noisy);

subplot(3,1,1)
plot(t, clean, 'g', 'LineWidth', 1.5)
title('Original Clean Signal (5 Hz + 15 Hz)')
xlabel('Time (s)')
ylabel('Amplitude (V)')
grid on

subplot(3,1,2)
plot(t, noisy, 'r')
title('Noisy Signal (with White Gaussian Noise)')
xlabel('Time (s)')
ylabel('Amplitude (V)')
grid on

subplot(3,1,3)
plot(t, filtered, 'b', 'LineWidth', 1.5)
title('Filtered Signal (FIR LPF, Cutoff = 20 Hz)')
xlabel('Time (s)')
ylabel('Amplitude (V)')
grid on
