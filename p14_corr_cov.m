t = 0:0.1:10;
x = sin(t);
y = cos(t);

[r_xx, lags_xx] = xcorr(x, 'biased');
[r_xy, lags_xy] = xcorr(x, y, 'biased');

c_xy = cov(x, y);

subplot(2,1,1)
plot(lags_xx, r_xx, 'LineWidth', 1.5)
title('Auto-correlation of x[n] = sin(t)')
xlabel('Lag')
ylabel('Autocorrelation Amplitude')
grid on

subplot(2,1,2)
plot(lags_xy, r_xy, 'LineWidth', 1.5)
title('Cross-correlation of x[n] and y[n]')
xlabel('Lag')
ylabel('Cross-correlation Amplitude')
grid on

disp('Covariance Matrix between x and y:');
disp(c_xy);
