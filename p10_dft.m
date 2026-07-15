x = [1 2 3 4];
N = length(x);

X_fft = fft(x);

X_manual = zeros(1,N);

for k = 0:N-1
    for n = 0:N-1
        X_manual(k+1) = X_manual(k+1) + x(n+1)*exp(-1j*2*pi*k*n/N);
    end
end

subplot(2,1,1)
stem(0:N-1, abs(X_fft))
title('Magnitude Spectrum using MATLAB fft')
xlabel('Frequency Index k')
ylabel('Magnitude')
grid on

subplot(2,1,2)
stem(0:N-1, abs(X_manual))
title('Magnitude Spectrum using Manual DFT')
xlabel('Frequency Index k')
ylabel('Magnitude')
grid on
