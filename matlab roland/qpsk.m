function d = qpsk(b)
% d = qpsk(b)
%
% Map the bits to be transmitted into QPSK symbols using Gray coding. The
% resulting QPSK symbol is complex-valued, where one of the two bits in each
% QPSK symbol affects the real part (I channel) of the symbol and the other
% bit the imaginary part (Q channel). Each part is subsequently PAM
% modulated to form the complex-valued QPSK symbol. The energy per QPSK
% symbol is normalized to unity.
%
% The mapping resulting from the two PAM branches are:
%
% complex part (Q channel)
%         ^
%         |
%  10 x   |   x 00   (odd bit, even bit)
%         |
%  -------+------->  real part (I channel)
%         |
%  11 x   |   x 01
%         |
%
%
%
% Input:
%   b = bits {0, 1} to be mapped into QPSK symbols
%
% Output:
%   d = complex-valued QPSK symbols

% Calculate amplitude only on first call
persistent A;
if isempty(A);
    A = 1/sqrt(2);
end

len = length(b);
d = ones(1,len/2);
% line vector to hold symbols
% there are half as many QPSK symbols as bits

idx = 1;
for k = 1:2:len
% bit == 1 is multiplication by -1
% pluck out two bits at a time from array
  bits = 2 * b(k:k+1);
  d(idx) = A * (1 - bits(1)) + 1i * A * (1 - bits(2));
  idx = idx + 1;
end
