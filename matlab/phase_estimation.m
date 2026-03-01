function phihat = phase_estimation(rtd, b_train_complex)
% phihat = phase_estimation(r, b_train)
%
% Phase estimator using the training sequence. The phase estimate is
% obtained by minimizing the norm of the difference between the known
% transmitted QPSK-modulated training sequence and the received training
% part. NB! There are other ways of estimating the phase, this is just
% one example.
%
% Input:
%   r       = received baseband signal
%   b_train = the training sequence bits
%
% Output:
%   phihat     = estimated phase

for k= 1:1:length(rtd)
    
   phihat= (1/length(rtd))*(sum(angle(rtd(k).*conj(b_train_complex(k)))));
end
