t = 0:0.001:1;
f = 5;
x = sin(2*pi*f*t);

L = 8;
xmin = -1;
xmax = 1;
delta = (xmax - xmin)/L;

xq = xmin + delta * floor((x - xmin)/delta) + delta/2;

e = x - xq;

MSE = mean(e.^2);

subplot(3,1,1)
plot(t,x)
title('Original Analog Sine Wave (5 Hz)')
xlabel('Time (s)')
ylabel('Amplitude (V)')
grid on

subplot(3,1,2)
plot(t,xq)
title('Quantized Sine Wave (8 Levels)')
xlabel('Time (s)')
ylabel('Amplitude (V)')
grid on

subplot(3,1,3)
plot(t,e)
title(['Quantization Error e(t) (MSE = ' num2str(MSE) ')'])
xlabel('Time (s)')
ylabel('Error (V)')
grid on
