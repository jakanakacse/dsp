rng(42);
x = randn(1, 1000);
N = length(x);

m_manual = sum(x) / N;
v_manual = sum((x - m_manual).^2) / (N - 1);
s_manual = sqrt(v_manual);

skew_numerator = sum((x - m_manual).^3) / N;
skew_denominator = (sum((x - m_manual).^2) / N)^(1.5);
sk_manual = skew_numerator / skew_denominator;

kurt_numerator = sum((x - m_manual).^4) / N;
kurt_denominator = (sum((x - m_manual).^2) / N)^2;
k_manual = kurt_numerator / kurt_denominator;

m_built = mean(x);
v_built = var(x);
s_built = std(x);
sk_built = skewness(x);
k_built = kurtosis(x);

fprintf('Metric\t\t\tManual Formula\t\tMATLAB Built-in\n');
fprintf('------------------------------------------------------------\n');
fprintf('Mean:\t\t\t%.6f\t\t%.6f\n', m_manual, m_built);
fprintf('Variance:\t\t%.6f\t\t%.6f\n', v_manual, v_built);
fprintf('Std Deviation:\t\t%.6f\t\t%.6f\n', s_manual, s_built);
fprintf('Skewness:\t\t%.6f\t\t%.6f\n', sk_manual, sk_built);
fprintf('Kurtosis:\t\t%.6f\t\t%.6f\n', k_manual, k_built);

subplot(2,1,1)
plot(x, 'Color', [0.5 0.5 0.5])
hold on
plot([1 N], [m_built m_built], 'r-', 'LineWidth', 2)
hold off
title('Random Signal with Mean Line')
xlabel('Sample Index n')
ylabel('Amplitude')
legend('Signal x[n]', ['Mean = ' num2str(m_built, '%.4f')])
grid on

subplot(2,1,2)
histogram(x, 30, 'Normalization', 'pdf', 'FaceColor', [0.2 0.6 0.8])
title('Histogram of Signal (Gaussian Distribution)')
xlabel('Value')
ylabel('Probability Density')
grid on
