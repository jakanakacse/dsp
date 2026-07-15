n = -3:3;
x = [1 2 0 3 5 1 4];

x_rev = fliplr(x);

xe = (x + x_rev)/2;
xo = (x - x_rev)/2;

x_reconstructed = xe + xo;

subplot(4,1,1)
stem(n,x)
title('Original Signal x[n]')
xlabel('Time Index n')
ylabel('Amplitude')
grid on

subplot(4,1,2)
stem(n,xe)
title('Even Component xe[n]')
xlabel('Time Index n')
ylabel('Amplitude')
grid on

subplot(4,1,3)
stem(n,xo)
title('Odd Component xo[n]')
xlabel('Time Index n')
ylabel('Amplitude')
grid on

subplot(4,1,4)
stem(n,x_reconstructed)
title('Reconstructed Signal x[n] = xe[n] + xo[n]')
xlabel('Time Index n')
ylabel('Amplitude')
grid on
