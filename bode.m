f = [100, 1000, 5000, 10000, 20000, 50000, 100000, 200000, 500000, 1000000];

% Gain in dB (from image)
gain_dB = [40, 40, 38.68996902, 36.25826713, 32.25657713, 24.08239965, ...
           18.38516583, 12.36096193, 4.402161761, -1.618438152];

% Plot Bode magnitude plot
figure;
semilogx(f, gain_dB, 'o-', 'LineWidth', 2, 'MarkerSize', 6);
grid on;
xlabel('Frequency (Hz)');
ylabel('Gain (dB)');
title('Bode Diagram (Magnitude only)');
xlim([min(f), max(f)]);