% KIRK_GRADE_CHECK  Section V-B: does the grade of Design F develop a barrier at high JC?
% The electrons carrying JC add a charge -JC/v to the collector. Here they are added
% as a fixed negative charge n = JC/(q v) spread over the collector (uniform velocity),
% by changing the net doping of the collector layer passed to hbt_bands.m.
P0 = hbt_params(); q = P0.q;
iC = find(strcmp(P0.layers(:,1), 'n- collector'));
Nd0 = P0.layers{iC,3};
fprintf('VCB  JC (A/cm2)  v (cm/s)  barrier (meV)  field at junction (kV/cm)\n');
for VCB = [0.75 2]
  for c = [0 1e5 2e5]
    for v = [2.5e7 1e7]
      if c == 0 && v == 1e7, continue; end
      P = P0; nJ = c/(q*v);
      P.layers{iC,3} = max(Nd0 - nJ, 0); P.layers{iC,4} = max(nJ - Nd0, 0);
      S = hbt_bands('F', 0.70, VCB, P);
      ib = find(S.x >= -20, 1); Ecs = S.Ec(ib:find(S.x >= P.wg + 50, 1));   % junction and grade (Appendix D)
      bump = max(Ecs - cummin(Ecs));
      fprintf('%4.2f  %8.1e  %8.1e  %8.1f  %8.0f\n', VCB, c, v, bump*1e3, abs(S.F(find(S.x >= 0, 1)))/1e3);
    end
  end
end
