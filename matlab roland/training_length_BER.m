% BER performance as function of training sequence length 
% required form of simulation.m 
% function BER = simulation(number_training_bits)

error_rates = zeros(21,10); 

j= 1; 

for i = 20:10:110
   error_rates(:,j) = simulation(i);
   j = j + 1; 
end

semilogy((0:20),error_rates, 'LineWidth',3);
title('BER vs SNR for Varying Training Sequence Lengths');
xlabel('Eb/N0 (dB)');
ylabel('BER');
grid on; 
legend('20 bits','30 bits', '40 bits', '50 bits', '60 bits','70 bits', '80 bits', '90 bits','100 bits', '110 bits');