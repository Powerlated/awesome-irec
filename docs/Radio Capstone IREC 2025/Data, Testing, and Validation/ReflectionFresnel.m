clear;
freq = 433e6;
c = 3e8;
lambda= c/freq;
k = 2*pi/lambda;
kb = 1.38e-23;
T = 290;

% Height-Gain Curve, relative to free space.
HeightR = 0:0.1:12000; % m
HeightG = 2; % m
Distance = 1000; % m 

% Range = Distance:0.1:15000;
Range = sqrt(HeightR.^2 + Distance^2); % m
gamma = -1;
E_relative = abs(1 + gamma*exp(-1i*2*k*HeightR*HeightG/Distance)).^2;

% Friis Transmission Formula
Gt = 10^(-5/10);
Pt = 25e-3;
Gr = 10^(-5/10);
B = 10e3;
F = 10^(8/10);

Pr = Pt*Gt*Gr*lambda^2./(4*pi.*Range).^2;
Noise = kb*T*F*B;

Pr_dB = 10*log10(Pr); % + 10*log10(E_relative);
Noise_dB = 10*log10(Noise);

% Graph Height-Gain
plot(10*log10(E_relative), HeightR)
title("Height-gain Curve, D = " + Distance + "m, Freq = "...
    + freq/10^6 + " MHz")
xlabel("Power Recieved Relative to Free Space (dB)")
ylabel("Antenna Height")
xlim([-10 10])
ylim([0 1000])

figure;

% Graph Friis
plot(Range,Pr_dB)

title("Power Received (dBW) vs. Range (Meters)")
xlabel("Range (Meters)")
ylabel("Power Received (dBW)")
xlim( [Distance, max(Range)])
ylim( [min(Pr_dB) max(Pr_dB)])
grid on;

figure;

% Graph SNR
plot(Range, abs(Pr_dB - Noise_dB))
title("Signal-to-Noise Ratio vs. Range")
xlabel("Range (Meters)")
ylabel("SNR (dB)")
xlim( [Distance, max(Range)])
ylim([10 50])
grid on;

