t = 0:0.001:1;

x = sin(2*pi*5*t) + 0.5*sin(2*pi*15*t) + 0.8*sin(2*pi*30*t);

N = length(x);
X = fft(x);
X_mag = abs(X/N);

f = (0:N-1)*(1/(t(2)-t(1)))/N;

subplot(2,1,1)
plot(t,x)
title('Composite Signal (5 Hz, 15 Hz, and 30 Hz Sinusoids)')
xlabel('Time (s)')
ylabel('Amplitude (V)')
grid on

subplot(2,1,2)
plot(f,X_mag)
xlim([0 50])
title('Frequency Spectrum (Magnitude)')
xlabel('Frequency (Hz)')
ylabel('Magnitude')
grid on
