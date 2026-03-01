function plot_BER(EbN0_db,BER)
% Plot BER in log scale as function of SNR (dB)  the BER
TBER = theoretical_BER(EbN0_db);

figure;
semilogy(EbN0_db,BER)
hold on;
semilogy(EbN0_db,TBER)
hold off;
%axis([0 (length(EbN0_db)-1) 0.00001 1]);
title('BER vs SNR');
xlabel('Eb/N0 (dB)');
ylabel('BER')
legend('AWGN channel', 'theoretical BER');
grid on;

% Get the percentage difference of the simulation and the theoretical BER
deltaBER = abs(TBER - BER);
diffBER = deltaBER ./ TBER;

figure;
plot(EbN0_db,diffBER);
title('Deviation of simulation results as a function of SNR');
xlabel('Eb/N0 (db)');
ylabel('Deviation of simulation results (%)');
grid on;
