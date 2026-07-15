t = 0:0.001:1;
f = 5;
x = sin(2*pi*f*t);

fs_nyq = 10;
n1 = 0:1/fs_nyq:1;
x1 = sin(2*pi*f*n1);

fs_high = 50;
n2 = 0:1/fs_high:1;
x2 = sin(2*pi*f*n2);

fs_low = 6;
n3 = 0:1/fs_low:1;
x3 = sin(2*pi*f*n3);

subplot(4,1,1)
plot(t,x)
title('Continuous Analog Signal (5 Hz)')
xlabel('Time (s)')
ylabel('Amplitude (V)')
grid on

subplot(4,1,2)
stem(n1,x1)
title('Sampling at Nyquist Rate (fs = 10 Hz)')
xlabel('Time (s)')
ylabel('Amplitude (V)')
grid on

subplot(4,1,3)
stem(n2,x2)
title('Sampling Above Nyquist Rate (fs = 50 Hz)')
xlabel('Time (s)')
ylabel('Amplitude (V)')
grid on

subplot(4,1,4)
stem(n3,x3)
title('Sampling Below Nyquist Rate (fs = 6 Hz)')
xlabel('Time (s)')
ylabel('Amplitude (V)')
grid on
