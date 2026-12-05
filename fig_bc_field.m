% FIG_BC_FIELD  Fig. 2 of the report: breakdown of Designs A, E and F.
% (a) Electric field across the base-collector junction at VBE = 0.70 V, VCB = 2 V.
% (b) Ionisation integral against VCB. BVCBO is where it reaches 1 and BVCEO is
%     where it reaches 1/(beta + 1), the same model and numbers as bv_table.m:
%     alpha = A E^7, A = 8 q 1e16 / (eps Ec16^8), Ec16 = 280 kV/cm (InGaAs) and
%     500 kV/cm (InP), taken between the two by the local composition u in the grade.
clear; close all;
P = hbt_params();
Ec16 = [2.8e5 5.0e5];                 % InGaAs, InP (V/cm)
beta = 50;
xcut = 10;                            % nm left out next to the n+ subcollector (Section IV)
VBE  = 0.70;
Vplot = 2;                            % VCB of panel (a)
Vs = [0:0.25:10, 10.5:0.5:20];
designs = {'A', 'E', 'F'};
names   = {'A (SHBT)', 'E (abrupt DHBT)', 'F (graded DHBT)'};
col = [0 0 0; 0 0.45 0.74; 0.85 0.33 0.10];

figure('Units', 'centimeters', 'Position', [2 2 8.8 12]);
ax1 = subplot(2, 1, 1); hold on; box on;
ax2 = subplot(2, 1, 2); hold on; box on;
for k = 1:3
    I = zeros(size(Vs));
    for n = 1:numel(Vs)
        S = hbt_bands(designs{k}, VBE, Vs(n), P);
        in = S.x >= 0 & S.x <= P.Wc - xcut & ~isnan(S.F);
        u = S.u(in);
        Ecr  = Ec16(1) + u*(Ec16(2) - Ec16(1));
        epsv = P.eps0*(P.GA.epsr + u*(P.IP.epsr - P.GA.epsr));
        A = 8*P.q*1e16./(epsv.*Ecr.^8);
        E = abs(S.F(in));
        I(n) = trapz(S.x(in)*1e-7, A.*E.^7);
        if Vs(n) == Vplot                 % panel (a)
            keep = S.x >= -20 & S.x <= P.Wc - xcut;
            plot(ax1, S.x(keep), abs(S.F(keep))/1e3, '-', 'Color', col(k,:), 'LineWidth', 1.2, 'Tag', 'curve');
        end
    end
    BVCBO = interp1(log(I), Vs, 0);
    BVCEO = interp1(log(I), Vs, log(1/(beta + 1)));
    fprintf('%-16s BVCBO = %5.1f V   BVCEO = %4.1f V\n', names{k}, BVCBO, BVCEO);
    plot(ax2, Vs, I, '-', 'Color', col(k,:), 'LineWidth', 1.2, 'Tag', 'curve');
    plot(ax2, BVCBO, 1, 'o', 'Color', col(k,:), 'MarkerSize', 4, 'Tag', 'mark');
    plot(ax2, BVCEO, 1/(beta + 1), 's', 'Color', col(k,:), 'MarkerSize', 4, 'Tag', 'mark');
    lab{k} = sprintf('%s: BV_{CEO} = %.1f V, BV_{CBO} = %.1f V', designs{k}, BVCEO, BVCBO);
end

axes(ax1);
plot([0 0], [0 250], ':', 'Color', [0.6 0.6 0.6], 'Tag', 'guide');
plot([P.wg P.wg], [0 250], ':', 'Color', [0.6 0.6 0.6], 'Tag', 'guide');
xlim([-20 P.Wc]); ylim([0 250]);
xlabel('Position from the base-collector junction (nm)');
ylabel('|E| (kV/cm)');
title(sprintf('(a) Field at V_{CB} = %g V', Vplot), 'FontWeight', 'normal', 'FontSize', 8);
set(gca, 'FontSize', 8);

axes(ax2);
set(gca, 'YScale', 'log');
plot([0 20], [1 1], 'k:', 'Tag', 'guide');
plot([0 20], [1 1]/(beta + 1), 'k:', 'Tag', 'guide');
text(0.3, 1.6, 'BV_{CBO}: integral = 1', 'FontSize', 6);
text(10.3, 1.6/(beta + 1), sprintf('BV_{CEO}: integral = 1/(\\beta+1), \\beta = %d', beta), 'FontSize', 6);
xlim([0 20]); ylim([1e-4 10]);
xlabel('V_{CB} (V)');
ylabel('Ionisation integral');
title('(b) Ionisation integral', 'FontWeight', 'normal', 'FontSize', 8);
set(gca, 'FontSize', 8);

% keep only the lines this script drew: anything else that reached these axes
% (for example from another open app or figure) is removed before printing
L = findobj(gcf, 'Type', 'line'); t = get(L, 'Tag'); if ~iscell(t), t = {t}; end
delete(L(~ismember(t, {'curve', 'mark', 'guide'})));
legend(flipud(findobj(ax1, 'Tag', 'curve')), names, 'Location', 'northeast', 'FontSize', 6);
legend(flipud(findobj(ax2, 'Tag', 'curve')), lab, 'Location', 'southeast', 'FontSize', 5);

set(gcf, 'PaperUnits', 'centimeters', 'PaperSize', [8.8 12], 'PaperPosition', [0 0 8.8 12]);
