% BER for BPSK with Selection Diversity in Rayleigh Channel

clear
clc
close all

N = 1e6;            % number of bits
ip = rand(1,N) > 0.5; % random bits
s = 2*ip - 1;       % BPSK mapping

nRx = [1 2];     % number of receiver antennas
Eb_NO_dB = 0:35;     % Eb/N0 range

for jj = 1:length(nRx)

  for ii = 1:length(Eb_NO_dB)

      % Rayleigh channel
      h = 1/sqrt(2)*(randn(nRx(jj),N) + 1i*randn(nRx(jj),N));

      % Noise
      n = 1/sqrt(2)*(randn(nRx(jj),N) + 1i*randn(nRx(jj),N));

      % replicate signal
      sD = kron(ones(nRx(jj),1),s);

      % received signal
      y = h.*sD + 10^(-Eb_NO_dB(ii)/20)*n;

      % channel power
      hPower = abs(h).^2;

      % selection diversity
      [~,ind] = max(hPower,[],1);

      for k = 1:N
         ySel(k) = y(ind(k),k);
         hSel(k) = h(ind(k),k);
      end

      % equalization
      yHat = ySel ./ hSel;

      % decision
      ipHat = real(yHat) > 0;

      % errors
      nErr(jj,ii) = sum(ip ~= ipHat);

  end

end

simBer = nErr/N;

EbNOLin = 10.^(Eb_NO_dB/10);

% ---- Correct Theoretical BER ----
     theoryBer_nRx1 = 0.5*(1 - sqrt(EbNOLin./(1+EbNOLin)));

     theoryBer_nRx2 = (0.5*(1 - sqrt(EbNOLin./(1+EbNOLin)))).^2;

     % ---- Plot ----

      gure

     semilogy(Eb_NO_dB,theoryBer_nRx1,'b*-','LineWidth',2)
     hold on
     semilogy(Eb_NO_dB,simBer(1,:),'mo-','LineWidth',2)
     semilogy(Eb_NO_dB,theoryBer_nRx2,'rd-','LineWidth',2)
     semilogy(Eb_NO_dB,simBer(2,:),'ks-','LineWidth',2)

     grid on
     axis([0 35 1e-5 0.5])

     legend('nRx=1 (theory)','nRx=1 (sim)','nRx=2 (theory)','nRx=2 (sim)')
     xlabel('Eb/No (dB)')
     ylabel('Bit Error Rate')
     title('BER for BPSK modulation with Selection Diversity in Rayleigh Channel')
fi
