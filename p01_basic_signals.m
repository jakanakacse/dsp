n = -10:10;
u = n >= 0;
d = n == 0;
r = n .* (n >= 0);
t = 0:0.01:1;
s = sin(2*pi*5*t);
c = cos(2*pi*5*t);

subplot(5,1,1)
stem(n,u)
title('Unit Step Signal u[n]')
xlabel('Time Index n')
ylabel('Amplitude')
grid on

subplot(5,1,2)
stem(n,d)
title('Unit Impulse Signal \delta[n]')
xlabel('Time Index n')
ylabel('Amplitude')
grid on

subplot(5,1,3)
stem(n,r)
title('Ramp Signal r[n]')
xlabel('Time Index n')
ylabel('Amplitude')
grid on

subplot(5,1,4)
plot(t,s)
title('Sine Wave (5 Hz)')
xlabel('Time (s)')
ylabel('Amplitude (V)')
grid on

subplot(5,1,5)
plot(t,c)
title('Cosine Wave (5 Hz)')
xlabel('Time (s)')
ylabel('Amplitude (V)')
grid on
