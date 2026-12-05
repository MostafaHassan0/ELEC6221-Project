% FIG_KIRK_GRADE  Fig. 4 of the report: conduction band of Design F at VBE = 0.70 V and
% VCB = 0.75 V with the charge of the collector current added (Section V-B).
% As in kirk_grade_check.m, the electrons carrying JC are added as a fixed negative
% charge n = JC/(q v) spread over the collector, by changing its net doping.
% The dotted lines mark the junction (x = 0) and the end of the grade (x = wg = 150 nm).
clear; close all;
P0 = hbt_params(); q = P0.q;
iC = find(strcmp(P0.layers(:,1), 'n- collector'));
Nd0 = P0.layers{iC,3};
VBE = 0.70; VCB = 0.75;
cases = [0 2.5e7; 1e5 2.5e7; 1e5 1e7; 2e5 1e7];      % [JC (A/cm2), v (cm/s)]
labels = {'J_C = 0', ...
    'J_C = 10^5 A/cm^2, v = 2.5 \times 10^7 cm/s', ...
    'J_C = 10^5 A/cm^2, v = 10^7 cm/s', ...
    'J_C = 2 \times 10^5 A/cm^2, v = 10^7 cm/s (above J_K)'};
col = [0 0 0; 0 0.45 0.74; 0.47 0.67 0.19; 0.85 0.33 0.10];

figure('Units', 'centimeters', 'Position', [2 2 8.8 7]);
hold on; box on;
for k = 1:size(cases, 1)
    P = P0; nJ = cases(k,1)/(q*cases(k,2));
    P.layers{iC,3} = max(Nd0 - nJ, 0); P.layers{iC,4} = max(nJ - Nd0, 0);
    S = hbt_bands('F', VBE, VCB, P);
    Ecb = S.Ec(find(S.x >= -20, 1));                 % Ec in the neutral base
    keep = S.x >= -20 & S.x <= P.Wc;
    plot(S.x(keep), S.Ec(keep) - Ecb, '-', 'Color', col(k,:), 'LineWidth', 1.2, 'Tag', 'curve');
    % junction and grade (clear of the n+ subcollector)
    ib = find(S.x >= -20, 1); Ecs = S.Ec(ib:find(S.x >= P.wg + 50, 1));
    fprintf('JC = %7.1e  v = %7.1e  barrier = %5.0f meV\n', cases(k,1), cases(k,2), ...
        1e3*max(Ecs - cummin(Ecs)));
end
plot([0 0], [-1.4 1.6], ':', 'Color', [0.6 0.6 0.6], 'Tag', 'guide');
plot([P0.wg P0.wg], [-1.4 1.6], ':', 'Color', [0.6 0.6 0.6], 'Tag', 'guide');
xlim([-20 P0.Wc]); ylim([-1.4 1.6]);
xlabel('Position from the base-collector junction (nm)');
ylabel('E_c - E_{c,base} (eV)');
set(gca, 'FontSize', 8);
% keep only the lines this script drew: anything else that reached these axes
% (for example from another open app or figure) is removed before printing
L = findobj(gcf, 'Type', 'line'); t = get(L, 'Tag'); if ~iscell(t), t = {t}; end
delete(L(~ismember(t, {'curve', 'guide'})));
legend(flipud(findobj(gca, 'Tag', 'curve')), labels, 'Location', 'northeast', 'FontSize', 5.5);
set(gcf, 'PaperUnits', 'centimeters', 'PaperSize', [8.8 7], 'PaperPosition', [0 0 8.8 7]);
