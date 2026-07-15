t = 0:0.001:1;
f = 5;
x = sin(2*pi*f*t);

fs = 20;
n = 0:1/fs:1;
x_sampled = sin(2*pi*f*n);

x_reconstructed = interp1(n,x_sampled,t,'linear');

subplot(3,1,1)
plot(t,x)
title('Original Continuous Signal (5 Hz)')
xlabel('Time (s)')
ylabel('Amplitude (V)')
grid on

subplot(3,1,2)
stem(n,x_sampled)
title('Sampled Signal (fs = 20 Hz)')
xlabel('Time (s)')
ylabel('Amplitude (V)')
grid on

subplot(3,1,3)
plot(t,x_reconstructed)
title('Reconstructed Signal (Linear Interpolation)')
xlabel('Time (s)')
ylabel('Amplitude (V)')
grid on
