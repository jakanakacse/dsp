Fs = 1000;
t = 0:1/Fs:1;

s1 = sin(2*pi*5*t);
s2 = square(2*pi*5*t);
s3 = randn(size(t));

signals = {s1, s2, s3};
names = {'Sine Wave', 'Square Wave', 'Gaussian Noise'};

for i = 1:3
    sig = signals{i};

    m = mean(sig);
    v = var(sig);

    zero_crossings = sum(diff(sig > 0) ~= 0);

    p2p = max(sig) - min(sig);

    if zero_crossings > 150
        classification = 'Gaussian Noise';
    elseif p2p > 1.8 && v > 0.8
        classification = 'Square Wave';
    else
        classification = 'Sine Wave';
    end

    fprintf('Signal %d: %s\n', i, names{i});
    fprintf('  - Mean: %.4f\n', m);
    fprintf('  - Variance: %.4f\n', v);
    fprintf('  - Zero-Crossings: %d\n', zero_crossings);
    fprintf('  - Peak-to-Peak: %.4f\n', p2p);
    fprintf('  => Classified as: %s (Actual: %s)\n\n', classification, names{i});
end

subplot(3,1,1)
plot(t, s1, 'b', 'LineWidth', 1.5)
title('Signal 1: Sine Wave')
xlabel('Time (s)')
ylabel('Amplitude (V)')
grid on

subplot(3,1,2)
plot(t, s2, 'r', 'LineWidth', 1.5)
title('Signal 2: Square Wave')
xlabel('Time (s)')
ylabel('Amplitude (V)')
grid on

subplot(3,1,3)
plot(t, s3, 'g')
title('Signal 3: Gaussian Noise')
xlabel('Time (s)')
ylabel('Amplitude (V)')
grid on
