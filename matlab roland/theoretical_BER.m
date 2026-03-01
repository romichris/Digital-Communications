function TBER = theoretical_BER(EbN0)
  TBER = [];
  for k = 1:length(EbN0)
    ratio = 10^(EbN0(k) / 10);
    TBER(k) = qfunc(sqrt(2 * ratio));
  end
