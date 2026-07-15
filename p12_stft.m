t = 0:0.001:1;

x_stationary = sin(2*pi*10*t);

x_nonstationary = sin(2*pi*5*t) + (t>0.5).*sin(2*pi*20*t);

subplot(2,1,1)
spectrogram(x_stationary,64,50,64,1000,'yaxis')
title('Spectrogram of Stationary Signal (10 Hz)')

subplot(2,1,2)
spectrogram(x_nonstationary,64,50,64,1000,'yaxis')
title('Spectrogram of Non-stationary Signal (5 Hz -> 20 Hz)')
