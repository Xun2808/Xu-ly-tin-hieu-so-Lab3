clc;
clear;
clf;


w = linspace(-%pi, %pi, 1000);


H = 1 ./ (1 + 0.1*exp(-%i*w) + 0.2*exp(-%i*2*w));


mag_H = abs(H);
phase_H = atan(imag(H), real(H));


subplot(2, 1, 1);
plot(w, mag_H, 'b');
title('Amplitude Spectrum |H(w)|');
xlabel('Frequency w (rad/sample)');
ylabel('|H(w)|');
xgrid();


subplot(2, 1, 2);
plot(w, phase_H, 'r');
title('Phase Spectrum of H(w)');
xlabel('Frequency w (rad/sample)');
ylabel('Phase (rad)');
xgrid();
