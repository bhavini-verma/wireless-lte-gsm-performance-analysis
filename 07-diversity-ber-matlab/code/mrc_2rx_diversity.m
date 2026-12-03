% BPSK over Rayleigh fading: 1 receive antenna vs 2-antenna maximal-ratio combining (MRC)
clc;
clear;
close all;

N = 1e6; % number of bits
Eb_NO_dB = 0:2:35; % Eb/No range in dB
EbNOLin = 10.^(Eb_NO_dB/10);

% Generate random bits
ip = randi([0 1],1,N);

% BPSK modulation
s = 2*ip - 1;

% Preallocate BER arrays
simBer_nRx1 = zeros(1,length(Eb_NO_dB));
simBer_nRx2 = zeros(1,length(Eb_NO_dB));

for ii = 1:length(Eb_NO_dB)

    %% -------- nRx = 1 --------
    h = (randn(1,N) + 1j*randn(1,N))/sqrt(2); % Rayleigh channel
    n = (randn(1,N) + 1j*randn(1,N))/sqrt(2); % Noise
    y = h.*s + 10^(-Eb_NO_dB(ii)/20).*n; % Received signal
    yHat = y ./ h; % Equalization
    ipHat = real(yHat) > 0; % Detection
    simBer_nRx1(ii) = sum(ip ~= ipHat)/N; % BER

    %% -------- nRx = 2 (MRC) --------
    h = (randn(2,N) + 1j*randn(2,N))/sqrt(2);
    n = (randn(2,N) + 1j*randn(2,N))/sqrt(2);
    sD = repmat(s,2,1); % Duplicate signal
    y = h.*sD + 10^(-Eb_NO_dB(ii)/20).*n;
    % Maximum Ratio Combining
    yComb = sum(conj(h).*y,1);
    hEff = sum(abs(h).^2,1);
    yHat = yComb ./ hEff;
    ipHat = real(yHat) > 0;
    simBer_nRx2(ii) = sum(ip ~= ipHat)/N;

end

%% -------- Theoretical BER --------
theoryBer_nRx1 = 0.5*(1 - sqrt(EbNOLin./(1+EbNOLin)));
theoryBer_nRx2 = 0.5*(1 - sqrt(EbNOLin./(1+EbNOLin)).*(1 + 1./(2*(1+EbNOLin))));

%% -------- Plot --------
figure;
semilogy(Eb_NO_dB,theoryBer_nRx1,'bo-','LineWidth',2);
hold on;
semilogy(Eb_NO_dB,simBer_nRx1,'mo-','LineWidth',2);
semilogy(Eb_NO_dB,theoryBer_nRx2,'rd-','LineWidth',2);
semilogy(Eb_NO_dB,simBer_nRx2,'ks-','LineWidth',2);
grid on;
xlabel('Eb/No (dB)');
ylabel('Bit Error Rate');
title('BER for BPSK in Rayleigh Fading with Diversity');
legend('nRx=1 (theory)','nRx=1 (sim)','nRx=2 (theory)','nRx=2 (sim)');
