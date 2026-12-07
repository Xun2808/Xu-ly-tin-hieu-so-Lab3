clc;
clear;
clf;

// Tao truc tan so
w = linspace(-%pi, %pi, 1000);

// Bien doi Fourier
X1 = 1 ./ (1 - 0.1 * exp(-%i * w));

// Pho bien do va pho pha
mag_X1 = abs(X1);
phase_X1 = atan(imag(X1), real(X1));

// Ve pho bien do
subplot(2, 1, 1);
plot(w, mag_X1, 'b');
title('Amplitude Spectrum of x1(n) = (0.1)^n u(n)');
xlabel('Frequency w (rad/sample)');
ylabel('|X1(w)|');
xgrid();

// Ve pho pha
subplot(2, 1, 2);
plot(w, phase_X1, 'r');
title('Phase Spectrum of x1(n) = (0.1)^n u(n)');
xlabel('Frequency w (rad/sample)');
ylabel('Phase (rad)');
xgrid();
