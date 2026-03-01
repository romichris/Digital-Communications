% Skeleton code for simulation chain

% History:
%   2000-06-28  written /Stefan Parkvall
%   2001-10-22  modified /George Jongren

clear

% Initialization
EbN0_db = 0:10;                     % Eb/N0 values to simulate (in dB)
nr_bits_per_symbol = 2;             % Corresponds to k in the report
nr_guard_bits = 10;                 % Size of guard sequence (in nr bits)
                                    % Guard bits are appended to transmitted bits so
                                    % that the transients in the beginning and end
                                    % of received sequence do not affect the samples
                                    % which contain the training and data symbols.
nr_data_bits = 1000;                % Size of each data sequence (in nr bits)
nr_training_bits = 100;             % Size of training sequence (in nr bits)
nr_blocks = 50;                     % The number of blocks to simulate
Q = 8;                              % Number of samples per symbol in baseband
channelpref=input('AWGN channel? reply y or n','s'); %selects the channel preference and generates the values
tau=2;
sigreceive=input('increased noise? y|n','s');

 
% Define the pulse-shape used in the transmitter. 
% Pick one of the pulse shapes below or experiemnt
% with a pulse of your own.
pulse_shape = ones(1, Q);
%pulse_shape = root_raised_cosine(Q);

% Matched filter impulse response. 
mf_pulse_shape = fliplr(pulse_shape);


% Loop over different values of Eb/No.
nr_errors = zeros(1, length(EbN0_db));   % Error counter
for snr_point = 1:length(EbN0_db)
  
  % Loop over several blocks to get sufficient statistics.
  for blk = 1:50

    %%%
    %%% Transmitter
    %%%
   
    
    
    %Gold training Sequence
    
%     goldseq = comm.GoldSequence('FirstPolynomial','x^5+x^2+1',...
%     'SecondPolynomial','x^5+x^4+x^3+x^2+1',...
%     'FirstInitialConditions',[0 0 0 0 1],...
%     'SecondInitialConditions',[0 0 0 0 1],...
%     'Index',4,'SamplesPerFrame',100);
%      x = goldseq()
%      b_train=x';
   



%      kasami training sequence
%      kasamiSequence = comm.KasamiSequence('Polynomial',[8 7 4 0], ...
%     'InitialConditions',[0 0 0 0 0 0 0 1],'SamplesPerFrame',100)
%      kasSeq = kasamiSequence();
%      kasSeq = 2*kasSeq - 1;
     
%      for i = 1:100
%          if kasSeq(i)==-1;
%              kasSeq(i)=0;
%          end
%      end
%      b_train=kasSeq';
    
    
    
    
    % Generate training sequence.
    b_train = training_sequence(nr_training_bits);
    
    
    % Generate random source data {0, 1}.
    b_data = random_data(nr_data_bits);

    % Generate guard sequence.
    b_guard = random_data(nr_guard_bits);
 
    % Multiplex training and data into one sequence.
    b = [b_guard b_train b_data b_guard];
    
    % Map bits into complex-valued QPSK symbols.
    d = qpsk(b); %base band representation
    b_train_complex=qpsk(b_train);

    % Upsample the signal, apply pulse shaping.
    %simulation of passband using oversampled continuos system
    tx = upfirdn(d, pulse_shape, Q, 1);

    %%%
    %%% AWGN Channel
    %%%
    
    % Compute variance of complex noise according to report.
    sigma_sqr = norm(pulse_shape)^2 / nr_bits_per_symbol / 10^(EbN0_db(snr_point)/10);

    % Create noise vector.
    n = sqrt(sigma_sqr/2)*(randn(size(tx))+1i*randn(size(tx)));
    
    %selecting the channel
    if channelpref=='n'
    %generating multipath components
    tx_multipath=multipath(tx,tau);
    rx=tx_multipath+n; %received signal of a two path ISI channel
    elseif channelpref=='y'
    % Received signal of a AWGN channel
    rx = tx + n; 
    end
    
    %increasing the noise floor and analysing the signal constellations
     rxn=tx+2*n;
     
    
    %%%
    %%% Receiver
    %%%
    if sigreceive =='y'
        mf=conv(mf_pulse_shape,rxn);
    else
    % Matched filtering.
    mf=conv(mf_pulse_shape,rx);
    end
    
    % Synchronization. The position and size of the search window
    % is here set arbitrarily. Note that you might need to change these
    % parameters. Use sensible values (hint: plot the correlation
    % function used for syncing)! 
    t_start=1+Q*nr_guard_bits/2;
    t_end=t_start+50;
    t_samp = sync(mf, b_train, Q, t_start, t_end);
%      t_samp=49;
    % Down sampling. t_samp is the first sample, the remaining samples are all
    % separated by a factor of Q. Only training+data samples are kept.
    r = mf(t_samp:Q:t_samp+Q*(nr_training_bits+nr_data_bits)/2-1);
    rtd=r(1:50);

    % Phase estimation and correction.
  
    phihat = phase_estimation(rtd, b_train_complex);
    r = r * exp(-1i*phihat);
        
    % Make decisions. Note that dhat will include training sequence bits
    % as well.
    bhat = detect(r);
    bhat_t=transpose(bhat);
    
    % Count errors. Note that only the data bits and not the training bits
    % are included in the comparison. The last data bits are missing as well
    % since the whole impulse response due to the last symbol is not
    % included in the simulation program above.
    temp=bhat(1+nr_training_bits:nr_training_bits+nr_data_bits)~= b_data;
    nr_errors(snr_point) = nr_errors(snr_point) + sum(temp);

    % Next block.
  end
 %signal constellations in the receiver for various EbN0 values
%  scatterplot(rx); 
%  title(sprintf('QPSK Scatter Plot at SNR %d db', snr_point));
%  xlabel('real');ylabel('imag');
%  grid on;
%  rxn=tx+2*n;
%  scatterplot(rxn);
%  title(sprintf('QPSK Scatter Plot With Increased Noise at SNR %d db', snr_point));
%  grid on;
%  xlabel('real');ylabel('imag');
%   Next Eb/No value.
end

% figure;
% Compute the BER. 
BER = nr_errors / nr_data_bits / nr_blocks;
semilogy(EbN0_db,BER,'or');
xlabel('Eb/N0');ylabel('BER');
title('BER Plot for different Eb/N0');
grid on;
hold on
% Theoretical BEr
theoryBer = 0.5*erfc(sqrt(10.^(EbN0_db/10)));
semilogy(EbN0_db,theoryBer);
grid on;
legend('Simulated', 'Theoretical');

% figure;
% BER simulated result vs theoritical result
% diff=abs(BER-theoryBer);
% plot(EbN0_db,diff./theoryBer);
% plot the power density spectrum of the tx

% figure;
% periodogram(tx);
% legend('rectangular pulse');
% 
% %eye diagram of the received signals
% eyediagram(r,2);

hold on
