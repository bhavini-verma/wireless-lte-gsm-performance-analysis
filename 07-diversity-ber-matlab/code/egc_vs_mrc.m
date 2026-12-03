% Two-branch diversity over Rayleigh fading: equal-gain combining (EGC) vs maximal-ratio combining (MRC)
x = 1; % signal to transmit Eb = 1
TRIAL = 10000; %number of simulation runs per EbNo
for EbNo = 0:1:20 %dB
    linear_EbNo = 10^(EbNo/10);
    nvar = 1/(linear_EbNo);
    error1 = 0; %set error counter to 0
    error2 = 0; %set error counter to 0
    for trial = 1:TRIAL
        n1 = sqrt(nvar/2)*randn; %noise for the first
        n2 = sqrt(nvar/2)*randn; %noise for the second
        h1 = sqrt(0.5)*abs(randn + j*randn); %rayleigh amplitude 1
        h2 = sqrt(0.5)*abs(randn + j*randn); %rayleigh amplitude 2
        %Equal Gain combining
        y1 = x*h1+n1; % Signal 1
        y2 = x*h2+n2; % Signal 2
        y_EGC = 0.5*(y1+y2);
        %Maximal Ratio combining
        a1 = (abs(h1))^2;
        a2 = (abs(h2))^2;
        y_MRC = x*(a1*h1+a2*h2)+a1*n1+a2*n2;
        if y_EGC < 0
            error1 = error1 + 1;
        end
        if y_MRC < 0
            error2 = error2 + 1;
        end
    end
    BER1(EbNo+1) = error1/(TRIAL);
    BER2(EbNo+1) = error2/(TRIAL);
end
figure
EbNo = 0:1:20;
mu = 10.^(EbNo./10);
ber_theory = (1/2)*(1 - sqrt(mu ./ (mu + 1)));
semilogy(EbNo,BER1,'r',EbNo,BER2,'b--',EbNo,ber_theory,'b');
legend('EGC','MRC','Theoretical BER');
xlabel('EbNo(dB)')
ylabel('Bit Error Rate')
