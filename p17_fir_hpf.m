Fs = 1000;
t = 0:1/Fs:1;
dc_offset = 3.0;
ac_signal = sin(2*pi*8*t);
x = dc_offset + ac_signal;

order = 80;
cutoff = 2;
Wn = cutoff / (Fs/2);
b = fir1(order, Wn, 'high');

y = filter(b, 1, x);

delay = order / 2;
t_compensated = t(1:end-delay);
x_compensated = x(1:end-delay);
y_compensated = y(delay+1:end);

subplot(2,1,1)
plot(t, x, 'r', 'LineWidth', 1.5)
title('Original Signal with DC Offset (3.0 V + 8 Hz Sine)')
xlabel('Time (s)')
ylabel('Amplitude (V)')
grid on

subplot(2,1,2)
plot(t_compensated, y_compensated, 'b', 'LineWidth', 1.5)
title('Filtered Signal (FIR HPF - DC Removed, Delay Compensated)')
xlabel('Time (s)')
ylabel('Amplitude (V)')
grid on
