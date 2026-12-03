% Okumura model, 4 test cases at d = 10 km (frequency, Tx height, Rx height, environment)
clc;
clear;
close all;
%% Common Parameters
d = 10; % distance in km
%% ---------------- CASE 1 ----------------
% Frequency vs Path Loss (Sub-urban)
f = 150:200:1920; % MHz
hte = 200; % transmitter antenna height (m)
hre = 3; % receiver antenna height (m)
% Free space loss
LFSL = 32.45 + 20*log10(f) + 20*log10(d);
% Okumura antenna gain factors
HBG = 20*log10(hte/200);
HMG = 10*log10(hre/3);
% Approx suburban correction factor
Ksub = 10;
L1 = LFSL - HBG - HMG - Ksub;
figure;
plot(f, L1, 'LineWidth', 2);
grid on;
xlabel('Frequency (MHz)');
ylabel('Path Loss (dB)');
title('Case 1: Frequency vs Path Loss (Sub-urban)');
%% ---------------- CASE 2 ----------------
% Transmitter antenna height vs Path Loss
f2 = 900; % MHz
hte2 = 50:150:1000; % m
hre2 = 3;
LFSL2 = 32.45 + 20*log10(f2) + 20*log10(d);
HBG2 = 20*log10(hte2/200);
HMG2 = 10*log10(hre2/3);
L2 = LFSL2 - HBG2 - HMG2 - Ksub;
figure;
plot(hte2, L2, 'LineWidth', 2);
grid on;
xlabel('Transmitter Antenna Height (m)');
ylabel('Path Loss (dB)');
title('Case 2: Tx Antenna Height vs Path Loss');
%% ---------------- CASE 3 ----------------
% Receiver antenna height vs Path Loss
f3 = 900;
hte3 = 200;
hre3 = 1:10;
LFSL3 = 32.45 + 20*log10(f3) + 20*log10(d);
HBG3 = 20*log10(hte3/200);
HMG3 = 10*log10(hre3/3);
L3 = LFSL3 - HBG3 - HMG3 - Ksub;
figure;
plot(hre3, L3, 'LineWidth', 2);
grid on;
xlabel('Receiver Antenna Height (m)');
ylabel('Path Loss (dB)');
title('Case 3: Rx Antenna Height vs Path Loss');
%% ---------------- CASE 4 ----------------
% Frequency vs Path Loss for 3 environments
f4 = 150:200:1920;
LFSL4 = 32.45 + 20*log10(f4) + 20*log10(d);
HBG4 = 20*log10(hte/200);
HMG4 = 10*log10(hre/3);
Kur = 0; % Urban
Ksub = 10; % Suburban
Krural = 20; % Rural
Lurban = LFSL4 - HBG4 - HMG4 - Kur;
Lsub = LFSL4 - HBG4 - HMG4 - Ksub;
Lrural = LFSL4 - HBG4 - HMG4 - Krural;
figure;
plot(f4, Lurban, 'r', 'LineWidth', 2);
hold on;
plot(f4, Lsub, 'b', 'LineWidth', 2);
plot(f4, Lrural, 'g', 'LineWidth', 2);
grid on;
xlabel('Frequency (MHz)');
ylabel('Path Loss (dB)');
title('Case 4: Environment Comparison');
legend('Urban','Suburban','Rural');
