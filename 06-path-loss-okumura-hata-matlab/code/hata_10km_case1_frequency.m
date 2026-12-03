% Hata (medium city): frequency vs path loss, d = 10 km, using MATLAB propagationModel
d = 10000; % 10 km in meters
hte = 200;
hre = 3;
pm = propagationModel('hata');
freq = 150e6:200e6:1350e6; % 7 readings
for i = 1:length(freq)
    pm.TransmitterFrequency = freq(i);
    pm.BaseStationHeight = hte;
    pm.MobileStationHeight = hre;
    PL(i) = pathloss(pm, freq(i), d);
end
plot(freq/1e6, PL)
xlabel('Frequency (MHz)')
ylabel('Path Loss (dB)')
title('Frequency vs Path Loss (Hata - Medium City)')
grid on
