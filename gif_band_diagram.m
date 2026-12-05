% FIG_BAND_DIAGRAMS  Fig. F2 of the report: full band diagrams of Designs A, E and F
% at VBE = 0.70 V and VCB = 0.75 V (VCE of about 1.45 V, close to the 1.5 V used by Chau et al.).
clear; close all;
P = hbt_params();
VBE = 0.70; VCB = 0.75;
designs = {'A', 'E', 'F'};
titles  = {'(a) SHBT: n^- InGaAs collector', ...
    '(b) Abrupt DHBT: n^- InP collector', ...
    '(c) Graded DHBT: 150 nm InGaAsP grade + InP'};

% layer boundaries relative to the base/collector junction
th = cell2mat(P.layers(:,2)); xb = [0; cumsum(th)];
iBC = find(strcmp(P.layers(:,1), 'n- collector'));
xb = xb - xb(iBC);

figure('Units', 'centimeters', 'Position', [2 2 8.8 15]);
for k = 1:3
    S = hbt_bands(designs{k}, VBE, VCB, P);
    keep = S.x >= -180 & S.x <= 330;
    ax(k) = subplot(3, 1, k); hold on; box on;
    set(gca, 'Position', [0.16, 0.07 + (3 - k)*0.31, 0.79, 0.23]);   % room for the y label
    for b = 2:numel(xb)-1
        plot([xb(b) xb(b)], [-2.6 1.6], ':', 'Color', [0.6 0.6 0.6], 'Tag', 'guide');
    end
    plot(S.x(keep), S.Ec(keep), 'b-', 'LineWidth', 1.3, 'Tag', 'Ec');
    plot(S.x(keep), S.Ev(keep), 'r-', 'LineWidth', 1.3, 'Tag', 'Ev');
    % quasi-Fermi levels: break the lines at the junction, and draw EFp only where holes are counted
    EFn = S.EFn; EFn(find(S.x >= 0, 1)) = NaN;
    EFp = S.EFp; EFp(S.x >= 0) = NaN;
    plot(S.x(keep), EFn(keep), 'b--', 'LineWidth', 0.8, 'Tag', 'EFn');
    plot(S.x(keep), EFp(keep), 'r--', 'LineWidth', 0.8, 'Tag', 'EFp');
    xlim([-180 330]); ylim([-2.6 1.6]);
    ylabel('Energy (eV)');
    title(titles{k}, 'FontWeight', 'normal', 'FontSize', 8);
    set(gca, 'FontSize', 8);
    if k == 1
        text(-165, 1.35, 'E', 'FontSize', 7); text(-75, 1.35, 'B', 'FontSize', 7);
        text(130, 1.35, 'C', 'FontSize', 7);  text(305, 1.35, 'SC', 'FontSize', 7);
    end
end
xlabel('Position from the base-collector junction (nm)');
% keep only the lines this script drew: anything else that reached these axes
% (for example from another open app or figure) is removed before printing
L = findobj(gcf, 'Type', 'line'); t = get(L, 'Tag'); if ~iscell(t), t = {t}; end
delete(L(~ismember(t, {'Ec', 'Ev', 'EFn', 'EFp', 'guide'})));
hl = [findobj(ax(1), 'Tag', 'Ec'); findobj(ax(1), 'Tag', 'Ev'); ...
    findobj(ax(1), 'Tag', 'EFn'); findobj(ax(1), 'Tag', 'EFp')];
legend(hl, {'E_c', 'E_v', 'E_{Fn}', 'E_{Fp}'}, 'Location', 'southwest', 'FontSize', 6);
set(gcf, 'PaperUnits', 'centimeters', 'PaperSize', [8.8 15], 'PaperPosition', [0 0 8.8 15]);
