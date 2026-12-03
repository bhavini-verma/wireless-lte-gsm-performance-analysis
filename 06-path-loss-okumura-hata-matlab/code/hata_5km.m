% Hata model: frequency, Tx height, Rx height and city-size comparison (d = 5 km)
clc; clear; close all;

% Parameters
f = 150:50:1500;     % MHz
d = 5;               % km
hte = 100;           % Tx height (m)
hre = 3;             % Rx height (m)

% Correction factor (small city)
CH = (0.8 + (1.1*log10(f)-0.7)*hre - 1.56*log10(f));

% Hata Urban Model
LU = 69.55 + 26.16*log10(f) - 13.82*log10(hte) - CH ...
     + (44.9 - 6.55*log10(hte))*log10(d);

% Plot 1: Frequency vs Loss
figure
plot(f, LU, 'LineWidth',2)
xlabel('Frequency (MHz)')
ylabel('Path Loss (dB)')
title('Hata Model: Frequency vs Loss')
grid on

% -------- Tx Height vs Loss --------
hte2 = 30:10:200;
CH2 = (0.8 + (1.1*log10(900)-0.7)*hre - 1.56*log10(900));

LU_hte = 69.55 + 26.16*log10(900) - 13.82*log10(hte2) - CH2 ...
        + (44.9 - 6.55*log10(hte2))*log10(d);

figure
plot(hte2, LU_hte, 'LineWidth',2)
xlabel('Transmitter Height (m)')
ylabel('Path Loss (dB)')
title('Hata: Tx Height vs Loss')
grid on

% -------- Rx Height vs Loss --------
hre2 = 1:10;
CH3 = (0.8 + (1.1*log10(900)-0.7)*hre2 - 1.56*log10(900));

LU_hre = 69.55 + 26.16*log10(900) - 13.82*log10(hte) - CH3 ...
        + (44.9 - 6.55*log10(hte))*log10(d);

figure
plot(hre2, LU_hre, 'LineWidth',2)
xlabel('Receiver Height (m)')
ylabel('Path Loss (dB)')
title('Hata: Rx Height vs Loss')
grid on

% -------- Small, Medium, Large City --------
freq = [150 200 450 900 1500];

for i = 1:length(freq)
    f = freq(i);

    a_small(i) = (0.8 + (1.1*log10(f)-0.7)*3 - 1.56*log10(f));
    PL_small(i) = 69.55 + 26.16*log10(f) - 13.82*log10(100) ...
                 - a_small(i) + (44.9 - 6.55*log10(100))*log10(d);

    a_large = 3.2*(log10(11.75*3))^2 - 4.97;
    PL_large(i) = 69.55 + 26.16*log10(f) - 13.82*log10(100) ...
                 - a_large + (44.9 - 6.55*log10(100))*log10(d);

    a_medium = a_small(i);
    PL_medium(i) = PL_small(i);
end

figure
plot(freq,PL_small,'r',freq,PL_medium,'b',freq,PL_large,'k','LineWidth',2)
legend('Small City','Medium City','Large City')
xlabel('Frequency (MHz)')
ylabel('Path Loss (dB)')
title('Hata Model Comparison')
grid on
