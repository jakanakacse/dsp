Fs = 1000;
order = 5;
cutoff = 100;
Wn = cutoff / (Fs/2);

[b, a] = butter(order, Wn, 'low');

[h, w] = freqz(b, a, 512, Fs);

subplot(2,1,1)
plot(w, 20*log10(abs(h)), 'LineWidth', 1.5)
hold on
y_lim = ylim;
plot([cutoff cutoff], y_lim, 'r--', 'LineWidth', 1.5)
hold off
title('Magnitude Response')
xlabel('Frequency (Hz)')
ylabel('Magnitude (dB)')
legend('Response', 'Cutoff (100 Hz)')
grid on

subplot(2,1,2)
plot(w, angle(h)*180/pi, 'LineWidth', 1.5)
hold on
y_lim = ylim;
plot([cutoff cutoff], y_lim, 'r--', 'LineWidth', 1.5)
hold off
title('Phase Response')
xlabel('Frequency (Hz)')
ylabel('Phase (Degrees)')
legend('Response', 'Cutoff (100 Hz)')
grid on
