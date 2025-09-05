clear; clc;
% Give name of file to be graphed.
NameOfFile = "Table.csv";
% Choose Frequencies in MHz
CenterFreq = 433; % Center Frequency
distanceToSide = 100; % Frequency difference to each side.

LowFreq = (CenterFreq - distanceToSide)*1e6;
HighFreq = (CenterFreq + distanceToSide)*1e6;

data = readmatrix(NameOfFile);

% Read S11 and Frequency into arrays
S11 = data(:,2);
freq = data(:,1);

valueToFind = 3;
HalfPowerPoints = find(abs(abs(S11) - valueToFind) < 0.1);
FirstHalfPower = HalfPowerPoints(1);
SecondHalfPower = HalfPowerPoints(2);

plot(freq, S11, color = 'red', LineWidth = 1);

title("Reflection Coefficent (dB) vs. Frequency (Hz)")
xlabel("Frequency (Hz)")
ylabel("S11 (dB)")

xlim([LowFreq HighFreq])
ylim([-15 0])
yline(-3, LineWidth= 0.5, LineStyle="--")
xline(freq(FirstHalfPower), LineWidth=1.5, Color="blue",LabelHorizontalAlignment="center", LabelVerticalAlignment="middle", Label = "-3dB Bandwidth")
xline(freq(SecondHalfPower), LineWidth=1.5, Color="blue",LabelHorizontalAlignment="center", LabelVerticalAlignment="middle", Label = "-3dB Bandwidth")
grid on;