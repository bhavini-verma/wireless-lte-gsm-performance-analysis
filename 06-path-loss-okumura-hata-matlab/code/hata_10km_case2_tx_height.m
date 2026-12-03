% Hata: transmitter height vs path loss, d = 10 km, f = 900 MHz
clc;
clear;
d = 10;
f = 900;         % MHz
hre = 3;
hte = 30:30:210;   % 7 readings
for i = 1:length(hte)
    a_hre = (1.1*log10(f) - 0.7)*hre ...
            - (1.56*log10(f) - 0.8);
    PL(i) = 69.55 + 26.16*log10(f) ...
            - 13.82*log10(hte(i)) ...
            - a_hre ...
            + (44.9 - 6.55*log10(hte(i)))*log10(d);
end
plot(hte, PL, 'o-')
xlabel('Transmitter Height (m)')
ylabel('Path Loss (dB)')
title('Transmitter Height vs Path Loss')
grid on
