% BPSK with selection diversity over Rayleigh fading (vectorized antenna selection)
N = 1e6;                         % bits
ip = rand(1,N) > 0.5;           % 0/1
s = 2*ip - 1;                   % BPSK

nRx = [1 2];
EbN0dB = 0:35;

for k = 1:length(nRx)
    for i = 1:length(EbN0dB)

        h = (randn(nRx(k),N)+1j*randn(nRx(k),N))/sqrt(2);
        n = (randn(nRx(k),N)+1j*randn(nRx(k),N))/sqrt(2);

        y = h.*repmat(s,nRx(k),1) + 10^(-EbN0dB(i)/20)*n;

        [~, idx] = max(abs(h).^2,[],1);   % best antenna
        ind = sub2ind(size(h), idx, 1:N);

        yHat = y(ind)./h(ind);            % equalization
        ipHat = real(yHat) > 0;           % detection

        nErr(k,i) = sum(ip ~= ipHat);
    end
end

simBer = nErr/N;

EbN0 = 10.^(EbN0dB/10);
theory1 = 0.5*(1 - (1+1./EbN0).^(-0.5));
theory2 = 0.5*(1 - 2*(1+1./EbN0).^(-0.5) + (1+2./EbN0).^(-0.5));

% Plot
figure
semilogy(EbN0dB,theory1,'b',EbN0dB,simBer(1,:),'m', ...
         EbN0dB,theory2,'r',EbN0dB,simBer(2,:),'k','LineWidth',2)
grid on
legend('1Rx theory','1Rx sim','2Rx theory','2Rx sim')
xlabel('Eb/N0 (dB)'), ylabel('BER')
title('BPSK with Selection Diversity (Rayleigh)')
