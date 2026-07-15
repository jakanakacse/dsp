rng(42);
N = 10000;
noise = randn(1, N);

subplot(2,1,1)
histogram(noise, 50, 'Normalization', 'pdf', 'FaceColor', [0.2 0.6 0.8])
hold on

x_vals = -4:0.1:4;
y_vals = (1/sqrt(2*pi)) * exp(-x_vals.^2 / 2);
plot(x_vals, y_vals, 'r-', 'LineWidth', 2)
hold off
title('Histogram of Noise vs. Theoretical Gaussian PDF')
xlabel('Value')
ylabel('Probability Density')
legend('Empirical PDF', 'Theoretical PDF')
grid on

subplot(2,1,2)
max_lag = 50;
[r, lags] = xcorr(noise, max_lag, 'biased');
stem(lags, r, 'filled', 'MarkerSize', 4)
title('Autocorrelation of White Gaussian Noise')
xlabel('Lag')
ylabel('Autocorrelation')
grid on

fprintf('Calculated Mean: %.4f (Theoretical Expectation: 0)\n', mean(noise));
fprintf('Calculated Variance: %.4f (Theoretical Expectation: 1)\n', var(noise));
