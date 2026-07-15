t = 0:0.001:1;
f = 5;
x = sin(2*pi*f*t);

L = 8;
xmin = -1;
xmax = 1;
delta = (xmax - xmin)/L;

xq = xmin + delta * floor((x - xmin)/delta) + delta/2;

subplot(2,1,1)
plot(t,x)
title('Original Analog Sine Wave (5 Hz)')
xlabel('Time (s)')
ylabel('Amplitude (V)')
grid on

subplot(2,1,2)
plot(t,xq)
title('Quantized Sine Wave (8 Levels / 3 Bits)')
xlabel('Time (s)')
ylabel('Amplitude (V)')
grid on
