function t_samp = sync(mf, b_train, Q, t_start, t_end)
% t_samp = sync(mf, b_train, Q, t_start, t_end)
%
% Determines when to sample the matched filter outputs. The synchronization
% algorithm is based on cross-correlating a replica of the (known)
% transmitted training sequence with the output from the matched filter
% (before sampling). Different starting points in the matched filter output
% are tried and the shift yielding the largest value of the absolute value
% of the cross-correlation is chosen as the sampling instant for the first
% symbol.
%
% Input:
%   mf            = matched filter output, complex baseband, I+jQ
%   b_train       = the training sequence bits
%   Q             = number of samples per symbol
%   t_start       = start of search window
%   t_end         = end of search window
%
% Output:
%   t_samp = sampling instant for first symbol

% n=t_start:1:t_end;
% for i-1:length(n)
% for T= t_start:1:t_end
% shifted_b_train= circshift(b_train,T);
% seq= normxcorr2(shifted_b_train,abs(mf));
% end
% for t_samp=t_start:1:t_end
%    for k=1:1:50
%      [seqcorr,lags]=xcorr(conj(mf_c((k*Q)+t_samp)),b_train_complex(k),length(b_train_complex),'none');
%    end
%  sampcorr(t_samp)= max(seqcorr);
% end
% maxcorr= max(sampcorr);
% for i=1:1:91
%    if sampcorr(i)== maxcorr
%         opt=i;
%     end
% end
% t_samp=opt;
% 
% end

localTraining = qpsk(b_train);
% local copy of training bits in QPSK format

crossCor = zeros(1,(t_end - t_start+1));
% empty vector with appropriate length 
% There are 51 elements in the vector if it starts at 41 and ends at 91

for t = t_start :1: t_end
    for k = 0 :1: (length(localTraining)-1)
   crossCor(t-t_start+1) = crossCor(t-t_start+1) + (conj(mf(k*Q+t))*localTraining(k+1));
    end
end
crossCor = abs(crossCor); 
% direct implementation of formula on page 19
% note that (k+1) in the localTraining data vector since Matlab indexes
% from 1
% 
% stem(crossCor);
% plot the cross-correlations

[M, I] = max(crossCor); 
% get the maximum value M of the crosscors and the index I at which it occurs

t_samp = I + t_start-1; 
% sum of index and start time is the sampling time 
% remove 1 because of Matlab indexing


