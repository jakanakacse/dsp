Fs = 1000;
cutoff = 200;
Wn = cutoff / (Fs/2);

order_fir = 40;
b_fir = fir1(order_fir, Wn, 'low');
a_fir = 1;

order_iir = 4;
[b_iir, a_iir] = butter(order_iir, Wn, 'low');

n_fft = 1024;
[h_fir, w] = freqz(b_fir, a_fir, n_fft, Fs);
[h_iir, ~] = freqz(b_iir, a_iir, n_fft, Fs);

subplot(2,1,1)
plot(w, 20*log10(abs(h_fir)), 'b-', 'LineWidth', 1.5)
hold on
plot(w, 20*log10(abs(h_iir)), 'r-', 'LineWidth', 1.5)
hold off
title('Magnitude Response Comparison')
xlabel('Frequency (Hz)')
ylabel('Magnitude (dB)')
legend('FIR (Order 40)', 'IIR (Order 4)')
grid on
ylim([-80 5])

subplot(2,1,2)
plot(w, unwrap(angle(h_fir))*180/pi, 'b-', 'LineWidth', 1.5)
hold on
plot(w, unwrap(angle(h_iir))*180/pi, 'r-', 'LineWidth', 1.5)
hold off
title('Phase Response Comparison (Unwrapped)')
xlabel('Frequency (Hz)')
ylabel('Phase (Degrees)')
legend('FIR (Order 40)', 'IIR (Order 4)')
grid on

disp('Filter Property Comparison:');
disp('---------------------------------------------------------');
disp('1. Phase Response:');
disp('   - FIR has a strictly linear phase (constant group delay).');
disp('   - IIR has a non-linear phase (causes phase distortion).');
disp('2. Stability:');
disp('   - FIR filters are always stable (poles are only at the origin).');
disp('   - IIR filters can become unstable if poles move outside the unit circle.');
disp('3. Order Complexity:');
disp('   - IIR filter achieves similar roll-off with a much lower order (order 4) compared to FIR (order 40).');
