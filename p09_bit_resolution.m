t = 0:0.001:1;
f = 5;
x = sin(2*pi*f*t);

xmin = -1;
xmax = 1;

L2 = 2^2;
d2 = (xmax - xmin)/L2;
xq2 = xmin + d2 * floor((x - xmin)/d2) + d2/2;

L4 = 2^4;
d4 = (xmax - xmin)/L4;
xq4 = xmin + d4 * floor((x - xmin)/d4) + d4/2;

L8 = 2^8;
d8 = (xmax - xmin)/L8;
xq8 = xmin + d8 * floor((x - xmin)/d8) + d8/2;

subplot(4,1,1)
plot(t,x)
title('Original Analog Sine Wave (5 Hz)')
xlabel('Time (s)')
ylabel('Amplitude (V)')
grid on

subplot(4,1,2)
plot(t,xq2)
title('Quantized using 2 Bits (4 Levels)')
xlabel('Time (s)')
ylabel('Amplitude (V)')
grid on

subplot(4,1,3)
plot(t,xq4)
title('Quantized using 4 Bits (16 Levels)')
xlabel('Time (s)')
ylabel('Amplitude (V)')
grid on

subplot(4,1,4)
plot(t,xq8)
title('Quantized using 8 Bits (256 Levels)')
xlabel('Time (s)')
ylabel('Amplitude (V)')
grid on
