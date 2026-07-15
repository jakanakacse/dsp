Fs = 8000;
t = 0:1/Fs:2;

mock_speech = chirp(t, 200, 2, 1800, 'logarithmic') .* (1 + 0.5 * sin(2*pi*3*t));
mock_speech = mock_speech + 0.3 * randn(size(t));

filename = 'temp_speech.wav';
audiowrite(filename, mock_speech, Fs);

[x, Fs_loaded] = audioread(filename);

bp_order = 60;
Wn = [300, 3000] / (Fs_loaded/2);
b_bp = fir1(bp_order, Wn, 'bandpass');

filtered_speech = filter(b_bp, 1, x);

subplot(2,1,1)
spectrogram(x, 256, 128, 256, Fs_loaded, 'yaxis')
title('STFT Spectrogram of Original Mock Speech (with noise)')

subplot(2,1,2)
spectrogram(filtered_speech, 256, 128, 256, Fs_loaded, 'yaxis')
title('STFT Spectrogram of Bandpass Filtered Speech')

if exist(filename, 'file')
    delete(filename);
end
