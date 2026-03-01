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

% sizepad=zeros(1,550);
% rmore= [r sizepad];
% for k=1:1:length(rmore)
%     bhat1=angle(rmore(k));
%     if bhat1>=0 && bhat1< pi/2
%         bhat(k)= 0;
%         bhat(k+1)=0;
%     elseif bhat1>=pi/2 && bhat1< pi
%         bhat(k)= 0;
%         bhat(k+1)=1;
%     elseif bhat1>=pi && bhat1 < (3*pi/2)
%         bhat(k)=1;
%         bhat(k+1)=1;
%     elseif bhat1 >= (3*pi/2) < 2*pi
%         bhat(k) = 1;
%         bhat(k+1) =0;
%     end
% end
% 
% bhat= lteSymbolDemodulate(r,'QPSK','Hard');

bhat1=[real(r)<0;imag(r)<0];%detector
bhat1=bhat1(:)';
bhat=bhat1;%0's and 1's
end

        

