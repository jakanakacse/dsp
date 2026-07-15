Fs = 1000;
t = 0:1/Fs:1;
clean = sin(2*pi*5*t);
x = clean + 0.6*sin(2*pi*150*t);

order = 4;
cutoff = 30;
Wn = cutoff / (Fs/2);
[b, a] = butter(order, Wn, 'low');

y = filter(b, a, x);

subplot(3,1,1)
plot(t, clean, 'g', 'LineWidth', 1.5)
title('Clean Signal (5 Hz)')
xlabel('Time (s)')
ylabel('Amplitude (V)')
grid on

subplot(3,1,2)
plot(t, x, 'r')
title('Noisy Signal (5 Hz + 150 Hz Noise)')
xlabel('Time (s)')
ylabel('Amplitude (V)')
grid on

subplot(3,1,3)
plot(t, y, 'b', 'LineWidth', 1.5)
title('Filtered Signal (4th-Order Butterworth LPF)')
xlabel('Time (s)')
ylabel('Amplitude (V)')
grid on
