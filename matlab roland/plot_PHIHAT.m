function plot_PHIHAT(EbN0, PHIHATS, PHI)
  %PHIERR = abs(PHI - PHIHAT);
  %PHIERR = PHIERR ./ PHI;

  s = size(PHIHATS);
  PHIMEAN = mean(PHIHATS);
  figure;
  hold on;
  plot([EbN0(1) EbN0(end)], [-PHI -PHI], 'k--', 'LineWidth', 1.5);
  plot(EbN0, PHIMEAN, 'k', 'LineWidth', 1.5)
  for i = 1:s(1)
    plot(EbN0, PHIHATS(i, :));
  end
  hold off;

  title('Phase estimator performance');
  xlabel('Eb/N0 (dB)');
  ylabel('Phase (rad)');
  legend('phase shift', 'mean estimate');
  grid on;
%%% MSE
  figure;
  sqerr = (PHIHATS - PHI) .^ 2;
  M = mean(sqerr);
  p = polyfit(EbN0, M, 2);
  x = linspace(EbN0(1), EbN0(end));
  y = polyval(p, x);
  hold on;
  plot(EbN0, M, 'LineWidth', 3);
  plot(x,y, 'k--', 'LineWidth', 2);
  hold off;

  title('MSE of mean phase estimate');
  legend('mse', 'trend');
  xlabel('Eb/N0 (dB)');
  ylabel('MSE');
  grid on;
