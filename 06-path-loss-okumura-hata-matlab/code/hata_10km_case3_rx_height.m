% Hata: receiver height vs path loss, d = 10 km, f = 900 MHz
clc;
clear;
d = 10;
f = 900;
hte = 200;
hre = 1:1:7; % 7 readings
for i = 1:length(hre)
    a_hre = (1.1*log10(f) - 0.7)*hre(i) ...
            - (1.56*log10(f) - 0.8);
    PL(i) = 69.55 + 26.16*log10(f) ...
            - 13.82*log10(hte) ...
            - a_hre ...
            + (44.9 - 6.55*log10(hte))*log10(d);
end
plot(hre, PL, 'o-')
xlabel('Receiver Height (m)')
ylabel('Path Loss (dB)')
title('Receiver Height vs Path Loss')
grid on
