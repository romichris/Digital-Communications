function bhat = detect(r)
% bhat = detect(r)
%
% Computes the received bits given a received sequence of (phase-corrected)
% QPSK symbols. Gray coding of the individual bits is assumed. Hence, the
% two bits for each symbol can be detected from the real and imaginary
% parts, respectively. The first of the two bits below is output first in
% the bhat-sequence.
%
% Assumed mapping:
%
%  10 x   |   x 00
%         |
%  -------+-------
%         |
%  11 x   |   x 01
%
% Input:
%   r  = sequence of complex-valued QPSK symbols
%
% Output:
%   bhat  = bits {0,1} corresponding to the QPSK symbols

bits = ones(1,2*length(r));
% line vector to hold bits
% there are twice as many bits as QPSK symbols 

for n = 1 : length(r)
% go through entire sequence
% first bit in symbol is the real component 
% second bit is the imaginary component 
% if any component = 0 decide in favour of logical 1

    if real(r(n))> 0
        bits(2*n-1) = 0;
    else
        bits(2*n-1) = 1;
    end
    
    if imag(r(n))> 0
        bits(2*n) = 0;
    else
        bits(2*n) = 1;
    end
end

bhat = bits; 




