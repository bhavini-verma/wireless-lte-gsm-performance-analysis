% Okumura model: frequency, Tx height, Rx height and area comparison (d = 5 km)
clc; clear; close all;
% Parameters
f = 150:50:1500;     % MHz
d = 5;               % km
hte = 100;           % Tx height (m)
hre = 3;             % Rx height (m)
% Free Space Loss
LFSL = 32.45 + 20*log10(f) + 20*log10(d);
% Gains
HBG = 20*log10(hte/200);
HMG = 10*log10(hre/3);
% Median Attenuation
AMU = 35 + 20*log10(f/100);
% Open area correction
Kopen = 20;
% Path Loss
L_open = LFSL + AMU - HBG - HMG - Kopen;
% Plot 1: Frequency vs Loss
figure
plot(f, L_open, 'LineWidth',2)
xlabel('Frequency (MHz)')
ylabel('Path Loss (dB)')
title('Okumura: Frequency vs Loss (Open Area)')
grid on
% -------- Tx Height vs Loss --------
hte2 = 30:10:300;
HBG2 = 20*log10(hte2/200);
LFSL2 = 32.45 + 20*log10(900) + 20*log10(d);
L_hte = LFSL2 + AMU(16) - HBG2 - HMG - Kopen;
figure
plot(hte2, L_hte, 'LineWidth',2)
xlabel('Transmitter Height (m)')
ylabel('Path Loss (dB)')
title('Okumura: Tx Height vs Loss')
grid on
% -------- Rx Height vs Loss --------
hre2 = 1:10;
HMG2 = 10*log10(hre2/3);
L_hre = LFSL2 + AMU(16) - HBG - HMG2 - Kopen;
figure
plot(hre2, L_hre, 'LineWidth',2)
xlabel('Receiver Height (m)')
ylabel('Path Loss (dB)')
title('Okumura: Rx Height vs Loss')
grid on
% -------- Area Comparison --------
Kquasi = 10;
Ksub = 5;
L_quasi = LFSL + AMU - HBG - HMG - Kquasi;
L_sub   = LFSL + AMU - HBG - HMG - Ksub;
figure
plot(f,L_open,'r',f,L_quasi,'b',f,L_sub,'k','LineWidth',2)
legend('Open','Quasi','Suburban')
xlabel('Frequency (MHz)')
ylabel('Path Loss (dB)')
title('Okumura Area Comparison')
grid on
