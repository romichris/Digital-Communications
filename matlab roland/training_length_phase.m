% plots phase offset estimates for different length of training data 
% required form of simulation.m
% function phase_estimates = simulation(number_training_bits)

phase_estimates(:,1) = simulation(10);
phase_estimates(:,2) = simulation(20);
phase_estimates(:,3) = simulation(100);

plot (0:20,phase_estimates,'LineWidth',3);
title('Phase Offset Estimates for Varying Training Sequence Length');
legend('10 bits','20 bits','100 bits');
xlabel('Eb/N0 (dB)');
ylabel('Phase offset (rad)');
grid on; 
axis([0 20]);