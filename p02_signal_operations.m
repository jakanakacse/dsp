n = 0:3;
x = [1 2 3 4];

n_shift = n + 2;
x_shift = x;

n_rev = -n;
x_rev = fliplr(x);

x_scale = 2 * x;

subplot(4,1,1)
stem(n,x)
title('Original Signal x[n]')
xlabel('Time Index n')
ylabel('Amplitude')
grid on

subplot(4,1,2)
stem(n_shift,x_shift)
title('Time Shifted Signal x[n-2] (Delay)')
xlabel('Time Index n')
ylabel('Amplitude')
grid on

subplot(4,1,3)
stem(n_rev,x_rev)
title('Time Reversed Signal x[-n] (Folded)')
xlabel('Time Index n')
ylabel('Amplitude')
grid on

subplot(4,1,4)
stem(n,x_scale)
title('Amplitude Scaled Signal 2 \cdot x[n]')
xlabel('Time Index n')
ylabel('Amplitude')
grid on
