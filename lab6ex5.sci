clc;
clear;
clf;

// Tao truc tan so
w = linspace(-%pi, %pi, 1000);

// Pho tin hieu ngo ra Y(w)
Y = (1 + exp(-%i*w)) ./ (1 - 0.5*exp(-%i*w));

// Pho bien do va pho pha
mag_Y = abs(Y);
phase_Y = atan(imag(Y), real(Y));

// Ve pho bien do
subplot(2, 1, 1);
plot(w, mag_Y, 'b');
title('Amplitude Spectrum |Y(w)|');
xlabel('Frequency w (rad/sample)');
ylabel('|Y(w)|');
xgrid();

// Ve pho pha
subplot(2, 1, 2);
plot(w, phase_Y, 'r');
title('Phase Spectrum of Y(w)');
xlabel('Frequency w (rad/sample)');
ylabel('Phase (rad)');
xgrid();
