t = 0:0.001:1;
f = 8;
x = sin(2*pi*f*t);

fs1 = 20;
n1 = 0:1/fs1:1;
x1 = sin(2*pi*f*n1);

fs2 = 12;
n2 = 0:1/fs2:1;
x2 = sin(2*pi*f*n2);

fs3 = 6;
n3 = 0:1/fs3:1;
x3 = sin(2*pi*f*n3);

subplot(4,1,1)
plot(t,x)
title('Continuous Analog Signal (8 Hz)')
xlabel('Time (s)')
ylabel('Amplitude (V)')
grid on

subplot(4,1,2)
stem(n1,x1)
title('Sampled at fs = 20 Hz (No Aliasing)')
xlabel('Time (s)')
ylabel('Amplitude (V)')
grid on

subplot(4,1,3)
stem(n2,x2)
title('Sampled at fs = 12 Hz (Aliased to 4 Hz)')
xlabel('Time (s)')
ylabel('Amplitude (V)')
grid on

subplot(4,1,4)
stem(n3,x3)
title('Sampled at fs = 6 Hz (Aliased to 2 Hz)')
xlabel('Time (s)')
ylabel('Amplitude (V)')
grid on
